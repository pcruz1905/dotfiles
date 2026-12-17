# Mesh

A self-hosted Tailscale network: [headscale](https://github.com/juanfont/headscale) on a
home server, and a free Cloudflare WARP exit node so every device can go out through
Cloudflare from the Tailscale app.

```
phone  ─┐
        ├── headscale mesh ──▶ home server ──▶ WARP ──▶ internet
laptop ─┘                      (exit node)
```

Replace `mesh.example.com` with your domain and `me` with your headscale user (and, in
the SSH rule, your user on the server). No keys or addresses are stored here.

## headscale

1. Point `mesh.example.com` at your public IP, **DNS only**. headscale does not work
   behind the Cloudflare proxy or a Cloudflare Tunnel.
2. Forward TCP 443 on the router to the server, and give the server a fixed LAN IP.
3. Copy `headscale/` to the server. Add `config.yaml` next to it, taken from headscale's
   `config-example.yaml` for the version in the compose file, with these changes:

   ```yaml
   server_url: https://mesh.example.com
   listen_addr: 0.0.0.0:8080
   policy:
     mode: file
     path: /etc/headscale/policy.hujson
   dns:
     base_domain: mesh.internal
     override_local_dns: false
   ```

4. Start it and create your user:

   ```sh
   docker compose --profile public up -d
   docker compose exec headscale headscale users create me
   ```

## Adding a device

- **Laptop:** `tailscale login --login-server https://mesh.example.com`
- **iPhone:** Tailscale app, Log in, menu, *Use custom coordination server*.

Either one gives you an auth id. Approve it on the server:

```sh
docker compose exec headscale headscale auth register --auth-id <id> --user me
```

A server joins with a tagged key instead:
`headscale preauthkeys create --tags tag:server --expiration 10m`.

## WARP exit node

In `exitnode/`, create a WARP WireGuard profile with [wgcf](https://github.com/ViRb3/wgcf)
(`wgcf register`, `wgcf generate`), then write `warp.env` (mode 600):

```ini
VPN_SERVICE_PROVIDER=custom
VPN_TYPE=wireguard
WIREGUARD_PRIVATE_KEY=<PrivateKey from wgcf-profile.conf>
WIREGUARD_PUBLIC_KEY=<PublicKey from wgcf-profile.conf>
WIREGUARD_ADDRESSES=<IPv4 Address from wgcf-profile.conf>
WIREGUARD_ENDPOINT_IP=162.159.192.1
WIREGUARD_ENDPOINT_PORT=2408
WIREGUARD_MTU=1280
BLOCK_MALICIOUS=on
```

Join it with a tagged key, which also approves it as an exit node (see `policy.hujson`):

```sh
echo "TS_AUTHKEY=$(headscale preauthkeys create --tags tag:exit --expiration 10m)" > ts.env
docker compose up -d
: > ts.env
```

(`headscale` here is the one inside the headscale container.)

## Using it

- **iPhone:** Tailscale, Exit Node, `cloudflare`, Allow Local Network Access.
- **Linux on:** `tailscale set --exit-node=cloudflare --exit-node-allow-lan-access`
- **Linux off:** `tailscale set --exit-node=`
- **Check:** <https://www.cloudflare.com/cdn-cgi/trace> says `warp=on`.

Do not put the server itself behind the exit node: replies to the forwarded port would
leave through WARP and the mesh would stop accepting connections.

## SSH on the server

`sshd/` goes in `/etc/ssh/sshd_config.d/`: keys only, no root login, and post-quantum key
exchange only. Confirm that key login works and that your client supports ML-KEM or
sntrup761 **before** applying them, and keep a session open while you reload sshd.

## If you put AdGuard Home behind this

Set `ratelimit: 0`. Every device reaches it from the exit node's single address, and the
default of 20 requests a second drops most of their lookups.
