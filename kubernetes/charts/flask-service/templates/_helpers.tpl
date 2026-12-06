{{- define "flask-service.name" -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "flask-service.selectorLabels" -}}
app.kubernetes.io/name: {{ include "flask-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "flask-service.labels" -}}
{{ include "flask-service.selectorLabels" . }}
app.kubernetes.io/component: backend
app.kubernetes.io/part-of: school
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- with .Values.appVersion }}
app.kubernetes.io/version: {{ . | quote }}
{{- end }}
{{- end -}}
