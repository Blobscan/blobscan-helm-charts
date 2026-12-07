{{/*
Expand the name of the chart.
*/}}
{{- define "blobscan-indexer.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "blobscan-indexer.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "blobscan-indexer.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "blobscan-indexer.labels" -}}
helm.sh/chart: {{ include "blobscan-indexer.chart" . }}
{{ include "blobscan-indexer.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "blobscan-indexer.selectorLabels" -}}
app.kubernetes.io/name: {{ include "blobscan-indexer.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "blobscan-indexer.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "blobscan-indexer.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
secretEnv with the shared node endpoints applied. global.rpc.beacon and
global.rpc.execution (set once in the blobscan umbrella chart) override
BEACON_NODE_ENDPOINT and EXECUTION_NODE_ENDPOINT when not empty; otherwise
secretEnv is used as is. Returned as YAML: `include ... | fromYaml`.
*/}}
{{- define "blobscan-indexer.secretEnv" -}}
{{- $env := deepCopy (default dict .Values.secretEnv) }}
{{- $rpc := dig "rpc" dict (default dict .Values.global) }}
{{- with $rpc.beacon }}{{ $_ := set $env "BEACON_NODE_ENDPOINT" . }}{{ end }}
{{- with $rpc.execution }}{{ $_ := set $env "EXECUTION_NODE_ENDPOINT" . }}{{ end }}
{{- toYaml $env }}
{{- end }}
