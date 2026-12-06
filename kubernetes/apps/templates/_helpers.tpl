{{/* Common Application metadata. Call with (dict "root" $ "name" $name "app" $app) */}}
{{- define "apps.metadata" -}}
metadata:
  name: {{ .name }}
  namespace: {{ .root.Values.argocdNamespace }}
  labels:
    app.kubernetes.io/part-of: school
    school.io/env: {{ .root.Values.env }}
  annotations:
    argocd.argoproj.io/sync-wave: {{ .app.wave | quote }}
  {{- if .app.cascadeDelete }}
  finalizers:
    - resources-finalizer.argocd.argoproj.io
  {{- end }}
{{- end -}}

{{/* Sync policy. Call with (dict "root" $ "app" $app "options" (list ...)) */}}
{{- define "apps.syncPolicy" -}}
syncPolicy:
  {{- if .root.Values.autoSync }}
  automated:
    prune: {{ if eq (toString .app.prune) "false" }}false{{ else }}true{{ end }}
    selfHeal: true
  {{- end }}
  retry:
    limit: 5
    backoff:
      duration: 10s
      factor: 2
      maxDuration: 3m
  syncOptions:
    {{- range .options }}
    - {{ . }}
    {{- end }}
{{- end -}}
