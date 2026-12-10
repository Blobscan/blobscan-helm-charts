# blobscan-ipld

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square)

Automatic IPLD DAG generator for Ethereum EIP-4844 blob data

**Homepage:** <https://blobscan.com>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| PabloCastellano | pablo@anche.no |  |

## Source Code

* <https://github.com/blobscan/blobscan-ipld>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity configuration for pods |
| annotations | object | `{}` | Annotations for the Deployment |
| args | list | `["serve"]` | Subcommand and flags passed to the image entrypoint (`blobscan-ipld`). `serve` is the push API: blobscan-api POSTs blobs to /blob. `run` walks epochs from a beacon node instead; `["serve", "-pull"]` does both. Ignored when customCommand is set |
| config | object | See `values.yaml` | Non-secret configuration injected as plain env vars. Only keys with a non-empty value are rendered, so unset keys fall back to the binary's built-in defaults. |
| config.BACKFILL_EPOCH_WORKERS | string | `""` | Parallel epoch builders during backfill |
| config.BEACON_429_BACKOFF | string | `""` | Initial backoff on HTTP 429 errors |
| config.BEACON_RATE_BURST | string | `""` | Token bucket burst size |
| config.BEACON_RATE_LIMIT | string | `""` | Max requests/second to beacon RPC |
| config.BLOBSCAN_API_URL | string | `""` | Blobscan REST API base URL for reporting CID references (optional) |
| config.CAR_DIR | string | `"/car"` | Directory for per-epoch CAR v2 files |
| config.DATA_DIR | string | `"/data"` | Root directory for state file and generated data |
| config.GENERATOR_API_LISTEN | string | `""` | Address for the HTTP API (e.g. ":8080"). `serve` listens on :8080 when empty; `run` serves no HTTP unless set |
| config.GENERATOR_SKIP_EXISTING_EPOCHS | string | `""` | Resume from last processed epoch instead of GENERATOR_START_EPOCH |
| config.GENERATOR_START_EPOCH | string | `""` | First epoch to process (defaults to network Dencun fork epoch when unset) |
| config.IPFS_API_ADDR | string | `""` | IPFS HTTP RPC address — multiaddr or host:port (e.g. "ipfs:5001") |
| config.IPFS_PIN_ON_ADD | string | `""` | Recursively pin each epoch CID after upload |
| config.IPFS_SKIP_UPLOAD | string | `""` | Compute CIDs only; skip all IPFS interaction |
| config.NETWORK_NAME | string | `"mainnet"` | Ethereum network name (mainnet, sepolia, gnosis, hoodi) |
| containerSecurityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for containers (Pod Security Standards "restricted" compliant by default). readOnlyRootFilesystem is left off because the generator writes CAR archives / state to disk. |
| customArgs | list | `[]` | Custom args appended after the entrypoint |
| customCommand | list | `[]` | Command replacement. Only change this if you need to override the entrypoint |
| database | object | `{"clusterName":"","create":false,"databaseReclaimPolicy":"retain","name":"ipld_mainnet","owner":"blobscan"}` | CNPG Database resource for provisioning the ipld database declaratively. |
| database.clusterName | string | `""` | Name of the CNPG Cluster the database belongs to |
| database.create | bool | `false` | If true, a postgresql.cnpg.io/v1 Database CRD is created |
| database.databaseReclaimPolicy | string | `"retain"` | Reclaim policy when the Database resource is deleted (delete | retain) |
| database.name | string | `"ipld_mainnet"` | Database name to create |
| database.owner | string | `"blobscan"` | Owner role of the database (must already exist in the cluster) |
| externalConfigMaps | list | `[]` | External ConfigMaps to mount as environment variables |
| externalSecrets | list | `[]` | External Secrets to mount as environment variables |
| extraContainers | list | `[]` | Additional containers |
| extraEnv | list | `[]` | Additional env variables |
| extraPodPorts | list | `[]` | Extra Pod ports |
| extraPorts | list | `[]` | Additional ports. Useful when using extraContainers |
| extraVolumeMounts | list | `[]` | Additional volume mounts |
| extraVolumes | list | `[]` | Additional volumes |
| fullnameOverride | string | `""` | Overrides the chart's computed fullname |
| httpPort | int | `8080` | HTTP port exposed by the push API / metrics |
| image.pullPolicy | string | `"IfNotPresent"` | blobscan-ipld container pull policy |
| image.repository | string | `"blossomlabs/blobscan-ipld"` | blobscan-ipld container image repository |
| image.tag | string | `"latest"` | blobscan-ipld container image tag |
| imagePullSecrets | list | `[]` | Image pull secrets for Docker images |
| initContainers | list | `[]` | Additional init containers |
| livenessProbe | object | `{}` | Liveness/readiness probes. Disabled by default: `/readyz` fails until IPFS is reachable, and `run` mode serves no HTTP unless GENERATOR_API_LISTEN is set, so a probe could crash-loop a pod that is otherwise fine. With `serve` (the default, listening on :8080), enable the probes below. The IPLD node exposes:   /healthz — liveness: 200 while the HTTP server is up (no dependency checks)   /readyz  — readiness: 200 when the kubo node is reachable, 503 otherwise Example (uncomment to enable): livenessProbe:   httpGet:     path: /healthz     port: http   initialDelaySeconds: 10   periodSeconds: 15   timeoutSeconds: 3   failureThreshold: 3 readinessProbe:   httpGet:     path: /readyz     port: http   initialDelaySeconds: 5   periodSeconds: 10   timeoutSeconds: 5   failureThreshold: 3 |
| nameOverride | string | `""` | Overrides the chart's name |
| networkPolicy | object | `{"enabled":false,"ingress":{"from":[],"ports":[]}}` | NetworkPolicy restricting ingress to this component's pods. Disabled by default; enable per-environment. Requires a policy-enforcing CNI (e.g. Cilium on DOKS). |
| networkPolicy.enabled | bool | `false` | Create the NetworkPolicy. Denies all ingress unless `ingress.from` is set |
| networkPolicy.ingress.from | list | `[]` | Sources allowed to reach the pods (NetworkPolicyPeer list), typically the ingress controller and monitoring namespaces. Empty: deny all ingress |
| networkPolicy.ingress.ports | list | `[]` | Pod ports the sources above may reach. Empty: `httpPort` |
| nodeSelector | object | `{}` | Node selector for pods |
| persistence | object | `{"accessMode":"ReadWriteOnce","enabled":false,"size":"20Gi","storageClass":""}` | Persistence for /data (state file) and /car (CAR archives). |
| persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the PVC |
| persistence.enabled | bool | `false` | If true, a PVC is created and mounted; otherwise an emptyDir is used |
| persistence.size | string | `"20Gi"` | Size of the data volume |
| persistence.storageClass | string | `""` | Storage class for the PVC |
| podAnnotations | object | `{}` | Pod annotations |
| podLabels | object | `{}` | Pod labels |
| priorityClassName | string | `nil` | Pod priority class |
| readinessProbe | object | `{}` |  |
| replicas | int | `1` | Number of blobscan-ipld replicas |
| resources | object | `{}` | Resource requests and limits |
| secretEnv | object | `{"BEACON_RPC":"","BLOBSCAN_API_KEY":"","EXECUTION_RPC":"","POSTGRES_DSN":"","SENTRY_DSN":""}` | Secret env variables injected via a created secret. POSTGRES_DSN is the PostgreSQL connection string; leave others empty to omit. |
| secretEnv.BEACON_RPC | string | `""` | Beacon node REST API base URL |
| secretEnv.BLOBSCAN_API_KEY | string | `""` | Blobscan API key (value of IPFS_STORAGE_API_KEY in blobscan; optional) |
| secretEnv.EXECUTION_RPC | string | `""` | Execution-layer JSON-RPC URL (optional; enables tx_hash/block enrichment) |
| secretEnv.POSTGRES_DSN | string | `""` | PostgreSQL connection string (postgres://user:pass@host:5432/db?sslmode=...) |
| secretEnv.SENTRY_DSN | string | `""` | Sentry DSN for error tracking (optional) |
| securityContext | object | See `values.yaml` | The security context for pods |
| service.type | string | `"ClusterIP"` | Service type |
| serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| serviceAccount.create | bool | `false` | Specifies whether a service account should be created |
| serviceAccount.name | string | `""` | The name of the service account to use |
| serviceMonitor.annotations | object | `{}` | Additional ServiceMonitor annotations |
| serviceMonitor.enabled | bool | `false` | If true, a ServiceMonitor CRD is created for a prometheus operator |
| serviceMonitor.interval | string | `"15s"` | ServiceMonitor scrape interval |
| serviceMonitor.labels | object | `{}` | Additional ServiceMonitor labels |
| serviceMonitor.namespace | string | `nil` | Alternative namespace for ServiceMonitor |
| serviceMonitor.path | string | `"/metrics"` | Path to scrape |
| serviceMonitor.relabelings | list | `[]` | ServiceMonitor relabelings |
| serviceMonitor.scheme | string | `"http"` | ServiceMonitor scheme |
| serviceMonitor.scrapeTimeout | string | `"30s"` | ServiceMonitor scrape timeout |
| serviceMonitor.tlsConfig | object | `{}` | ServiceMonitor TLS configuration |
| terminationGracePeriodSeconds | int | `30` | How long to wait until the pod is forcefully terminated |
| tolerations | list | `[]` | Tolerations for pods |
| topologySpreadConstraints | list | `[]` | Topology Spread Constraints for pods |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.5.0](https://github.com/norwoodj/helm-docs/releases/v1.5.0)
