{{/*
Expand the name of the chart.
*/}}
{{- define "blobscan.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "blobscan.fullname" -}}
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
{{- define "blobscan.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "blobscan.labels" -}}
helm.sh/chart: {{ include "blobscan.chart" . }}
{{ include "blobscan.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}


{{- define "bullmq.labels" -}}
helm.sh/chart: {{ include "blobscan.chart" . }}
{{ include "bullmq.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Chunkstorm labels
*/}}
{{- define "chunkstorm.labels" -}}
helm.sh/chart: {{ include "blobscan.chart" . }}
{{ include "chunkstorm.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}


{{/*
Selector labels
*/}}
{{- define "blobscan.selectorLabels" -}}
app.kubernetes.io/name: {{ include "blobscan.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "bullmq.selectorLabels" -}}
app.kubernetes.io/name: bullmq-exporter
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "chunkstorm.selectorLabels" -}}
app.kubernetes.io/name: chunkstorm
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "blobscan.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "blobscan.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "blobscan.httpPort" -}}
{{ .Values.httpPort | default "3001" }}
{{- end }}

{{/*
secretEnv with the shared endpoints applied. global.rpc.ethPriceSyncer (set once
in the blobscan umbrella chart) overrides ETH_PRICE_SYNCER_CHAIN_JSON_RPC_URL
when not empty; otherwise secretEnv is used as is. Returned as YAML:
`include ... | fromYaml`.
*/}}
{{- define "blobscan-api.secretEnv" -}}
{{- $env := deepCopy (default dict .Values.secretEnv) }}
{{- $rpc := dig "rpc" dict (default dict .Values.global) }}
{{- with $rpc.ethPriceSyncer }}{{ $_ := set $env "ETH_PRICE_SYNCER_CHAIN_JSON_RPC_URL" . }}{{ end }}
{{- toYaml $env }}
{{- end }}
