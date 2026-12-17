# moires
Workloads for `moires` homelab cluster 

## Configuration
The cluster domain is not stored in this repo. Helmfile reads it from Vault at render time:

```
vault kv patch kv/moires/cluster domain=example.com
```
