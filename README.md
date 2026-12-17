# The Moires (Fates)

- Clotho (spins the thread of life)
- Lachesis (measures it)
- Atropos (cuts it)

# About
Argo CD GitOps IaC for the `moires` homelab k3s cluster. The NixOS hosts and k3s itself are defined in [simisimis/s](https://github.com/simisimis/s); this repo covers only what runs on the cluster.

Argo CD ApplicationSets discover every directory under `infrastructure/` and `applications/` and render it with Helmfile. Secrets and site-specific values come from Vault, and Renovate keeps chart and image versions current.

- `infrastructure/`: Cilium, Gateway API, cert-manager, cloudflared, AdGuard, OpenEBS, Argo CD, and the monitoring stack (Prometheus, OpenTelemetry, VictoriaMetrics, Grafana)
- `applications/`: home automation (Home Assistant, ESPHome, Zigbee2MQTT, Mosquitto), media server (Jellyfin), Vaultwarden, YouTrack

