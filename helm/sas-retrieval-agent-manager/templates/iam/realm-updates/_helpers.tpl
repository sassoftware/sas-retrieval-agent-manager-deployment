{{/* Keycloak ingress URL */}}
{{- define "keycloak.internalBaseURL" -}}
{{- if .Values.ingress.enabled | default false -}}
http://{{ include "keycloak.fullname" . }}:{{ .Values.iam.keycloak.service.port }}{{ first .Values.ingress.keycloak.paths | trimSuffix "/" -}}
{{- end -}}
{{- end -}}

{{/*
The app client's redirectUris, as a JSON array body.

`${KEYCLOAK_FQDN}` is left unexpanded for the script's shell to resolve.

Usage: redirectUris: [{{ include "realmUpdates.redirectUris" . }}]
*/}}
{{- define "realmUpdates.redirectUris" -}}
{{- $extra := (dig "realmUpdates" "extraRedirectUris" (list) (.Values.iam.keycloak | default dict)) -}}
{{- $entries := list "\"https://${KEYCLOAK_FQDN}/*\"" -}}
{{- range $extra -}}
{{- $entries = append $entries (printf "%q" .) -}}
{{- end -}}
{{- join ", " $entries -}}
{{- end -}}

{{/*
The app client's webOrigins, as a JSON array body. See above.
*/}}
{{- define "realmUpdates.webOrigins" -}}
{{- $extra := (dig "realmUpdates" "extraWebOrigins" (list) (.Values.iam.keycloak | default dict)) -}}
{{- $entries := list "\"https://${KEYCLOAK_FQDN}\"" -}}
{{- range $extra -}}
{{- $entries = append $entries (printf "%q" .) -}}
{{- end -}}
{{- join ", " $entries -}}
{{- end -}}
