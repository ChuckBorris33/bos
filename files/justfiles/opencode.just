[group('Setup')]
setup-opencode:
    #!/usr/bin/env bash
    set -euo pipefail
    echo "Setting up Opencode web interface service..."
    sudo setup-opencode

[group('Setup')]
setup-opencode-proxy:
    #!/usr/bin/env bash
    set -euo pipefail
    echo "Setting up Caddy reverse proxy + dnsmasq for Opencode..."
    echo ""
    echo "Starting Caddy (reverse proxy -> localhost:3333)..."
    sudo systemctl enable --now caddy.service || true
    echo "Starting dnsmasq (local DNS for opencode.local)..."
    sudo systemctl enable --now dnsmasq.service || true
    echo "Restarting systemd-resolved to use dnsmasq..."
    sudo systemctl restart systemd-resolved.service || true
    echo ""
    echo "Verify DNS:"
    echo "  resolvectl query opencode.local"
    echo ""
    echo "Open the web UI:"
    echo "  http://opencode.local"
    echo "  http://127.0.0.1:3333 (direct)"
    echo ""
    echo "Caddy config:   /etc/caddy/Caddyfile"
    echo "dnsmasq config: /etc/dnsmasq.d/opencode.conf"
    echo "After changes:  systemctl reload caddy.service"
