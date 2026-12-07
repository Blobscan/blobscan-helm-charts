
# blobscan-web

![Version: 0.6.4](https://img.shields.io/badge/Version-0.6.4-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square)

Blobscan Web UI

**Homepage:** <https://blobscan.com>

## Architecture

The Blobscan Web UI is a Next.js application that provides a browser interface for exploring Ethereum blob data. It connects to the Blobscan API backend and requires access to PostgreSQL and Redis.

## Installing the Chart

```bash
helm repo add blobscan https://blobscan.github.io/blobscan-helm-charts
helm repo update
helm install blobscan-web blobscan/blobscan-web
```

### With custom values

```bash
helm install blobscan-web blobscan/blobscan-web -f my-values.yaml
```

## Upgrading

```bash
helm upgrade blobscan-web blobscan/blobscan-web
```

## Uninstalling

```bash
helm uninstall blobscan-web
```

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| PabloCastellano | pablo@anche.no |  |

## Source Code

* <https://github.com/blobscan/blobscan/>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity configuration for pods |
| annotations | object | `{}` | Annotations for the Deployment |
| args | list | `[]` | Command arguments |
| config | object | See `values.yaml` | Environment variables. Keys the template knows (the ones below) are rendered explicitly; any other key is passed through as an env var unchanged, unless extraEnv or secretEnv sets the same name. https://github.com/Blobscan/blobscan/blob/main/.env.example |
| config.BEE_ENDPOINT | string | `"http://bee-0:1633"` | Swarm Bee node endpoint URL for decentralized storage interaction |
| config.BLOBSCAN_API_BASE_URL | string | `"http://blobscan-api:3001"` | Base URL for the Blobscan API service |
| config.BLOBSCAN_API_PORT | int | `3001` | Port on which the Blobscan API service listens |
| config.GOOGLE_STORAGE_BUCKET_NAME | string | `""` | Google Cloud Storage bucket name for blob data storage |
| config.GOOGLE_STORAGE_ENABLED | string | `"false"` | Enable Google Cloud Storage for blob data |
| config.GOOGLE_STORAGE_PROJECT_ID | string | `""` | Google Cloud project ID for blob data storage |
| config.LOG_LEVEL | string | `"info"` | Application logging level (debug, info, warn, error) |
| config.METRICS_ENABLED | string | `"true"` | Enable metrics collection and reporting |
| config.NETWORK_NAME | string | `"mainnet"` | Ethereum network name (mainnet, holesky, sepolia, gnosis) |
| config.OTEL_EXPORTER_OTLP_ENDPOINT | string | `"http://localhost:4318"` | Endpoint URL for OpenTelemetry data export |
| config.OTEL_EXPORTER_OTLP_PROTOCOL | string | `"http/protobuf"` | Protocol used for OpenTelemetry data export |
| config.POSTGRES_STORAGE_ENABLED | string | `"true"` | Enable PostgreSQL storage for blob data |
| config.SWARM_STORAGE_ENABLED | string | `"false"` | Enable Swarm decentralized storage for blob data |
| config.TRACES_ENABLED | string | `"false"` | Enable distributed tracing |
| config.TRUSTED_PROXY_COUNT | string | `""` | Number of trusted reverse-proxy hops in front of the app (e.g. ingress-nginx), used to pick the real client IP from X-Forwarded-For for rate limiting; 0 disables (uses the socket peer) |
| containerSecurityContext | object | See `values.yaml` | The security context for containers (Pod Security Standards "restricted" compliant by default). readOnlyRootFilesystem is left off because some components write to the filesystem; enable it per-deployment if supported. |
| customArgs | list | `["web"]` | Custom args for the blobscan-web container |
| customCommand | list | `[]` | Command replacement for the blobscan-web container |
| externalConfigMaps | list | `[]` | External ConfigMaps to mount as environment variables Example: ["blobscan-web-config"] |
| externalSecrets | list | `[]` | External Secrets to mount as environment variables Example: ["blobscan-web-secrets"] |
| extraContainers | list | `[]` | Additional containers |
| extraEnv | list | `[]` | Additional env variables |
| extraPodPorts | list | `[]` | Extra Pod ports |
| extraPorts | list | `[]` | Additional ports. Useful when using extraContainers |
| extraVolumeMounts | list | `[]` | Additional volume mounts |
| extraVolumes | list | `[]` | Additional volumes |
| fullnameOverride | string | `""` | Overrides the chart's computed fullname |
| httpPort | int | `3000` | Ports |
| image.pullPolicy | string | `"IfNotPresent"` | blobscan-web container pull policy |
| image.repository | string | `"blossomlabs/blobscan-web"` | blobscan-web container image repository |
| image.tag | string | `"latest"` | blobscan-web container image tag |
| imagePullSecrets | list | `[]` | Image pull secrets for Docker images |
| ingress.annotations | object | `{}` | Annotations for Ingress |
| ingress.enabled | bool | `false` | Ingress resource for the HTTP API |
| ingress.hosts[0].host | string | `"chart-example.local"` |  |
| ingress.hosts[0].paths | list | `[]` |  |
| ingress.tls | list | `[]` | Ingress TLS |
| initContainers | list | `[]` | Additional init containers |
| livenessProbe | object | See `values.yaml` | Liveness probe |
| nameOverride | string | `""` | Overrides the chart's name |
| networkPolicy | object | `{"enabled":false,"ingress":{"from":[],"ports":[]}}` | NetworkPolicy restricting ingress to this component's pods. Disabled by default; enable per-environment. Requires a policy-enforcing CNI (e.g. Cilium on DOKS). |
| networkPolicy.enabled | bool | `false` | Create the NetworkPolicy. Denies all ingress unless `ingress.from` is set |
| networkPolicy.ingress.from | list | `[]` | Sources allowed to reach the pods (NetworkPolicyPeer list), typically the ingress controller and monitoring namespaces. Empty: deny all ingress |
| networkPolicy.ingress.ports | list | `[]` | Pod ports the sources above may reach. Empty: `httpPort` |
| nodeSelector | object | `{}` | Node selector for pods |
| podAnnotations | object | `{}` | Pod annotations |
| podDisruptionBudget | object | `{}` | Define the PodDisruptionBudget spec If not set then a PodDisruptionBudget will not be created |
| podLabels | object | `{}` | Pod labels |
| priorityClassName | string | `nil` | Pod priority class |
| readinessProbe | object | See `values.yaml` | Readiness probe |
| replicas | int | `1` | Number of replicas |
| resources | object | `{}` | Resource requests and limits |
| secretEnv | object | `{"DATABASE_URL":"postgresql://postgres:postgres@blobscan-blobscandb:5432/blobscan?pgbouncer=true&sslmode=require","DIRECT_URL":"postgresql://postgres:postgres@blobscan-blobscandb:5432/blobscan?sslmode=require","FEEDBACK_WEBHOOK_URL":"","GOOGLE_SERVICE_KEY":"","OTLP_AUTH_PASSWORD":"","OTLP_AUTH_USERNAME":"","REDIS_URI":"redis://redis-master:6379/0","SECRET_KEY":"supersecret"}` | Secret env variables injected via a created secret |
| secretEnv.DATABASE_URL | string | `"postgresql://postgres:postgres@blobscan-blobscandb:5432/blobscan?pgbouncer=true&sslmode=require"` | PostgreSQL connection string for the main database connection |
| secretEnv.DIRECT_URL | string | `"postgresql://postgres:postgres@blobscan-blobscandb:5432/blobscan?sslmode=require"` | Direct PostgreSQL connection string, used for Prisma direct database access |
| secretEnv.FEEDBACK_WEBHOOK_URL | string | `""` | Discord webhook for feedback form |
| secretEnv.GOOGLE_SERVICE_KEY | string | `""` | Google Cloud service account key for authentication (JSON format) |
| secretEnv.OTLP_AUTH_PASSWORD | string | `""` | Password for OpenTelemetry authentication |
| secretEnv.OTLP_AUTH_USERNAME | string | `""` | Username for OpenTelemetry authentication |
| secretEnv.REDIS_URI | string | `"redis://redis-master:6379/0"` | Redis connection URI for caching and queue management |
| secretEnv.SECRET_KEY | string | `"supersecret"` | Secret key used for session management and encryption |
| securityContext | object | See `values.yaml` | The security context for pods |
| service.type | string | `"ClusterIP"` | Service type |
| serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| serviceAccount.create | bool | `false` | Specifies whether a service account should be created |
| serviceAccount.name | string | `""` | The name of the service account to use. If not set and create is true, a name is generated using the fullname template |
| serviceMonitor.annotations | object | `{}` | Additional ServiceMonitor annotations |
| serviceMonitor.enabled | bool | `false` | If true, a ServiceMonitor CRD is created for a prometheus operator https://github.com/coreos/prometheus-operator |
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
