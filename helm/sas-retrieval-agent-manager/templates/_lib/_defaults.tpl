{{/*
_defaults.tpl - Set default values based on platform
*/}}

{{/*
Get the ingress class type based on platform.
Priority:
  1. If platform is openshift: "route"
  2. .Values.ingress.classType if set
  3. Infer from .Values.ingress.className if it matches a known type (contour, route, nginx, gateway)
  4. Default: "contour"
Returns: nginx, contour, gateway, or route

"gateway" is never inferred from `className`, because GatewayClass names are
unconstrained. Set `classType: gateway` explicitly; `className` then only
supplies the GatewayClass.
*/}}
{{- define "retrieval-agent-manager.ingressClassType" -}}
{{- if and (eq .Values.platform "openshift") (not .Values.ingress.classType) -}}
route
{{- else if .Values.ingress.classType -}}
{{- .Values.ingress.classType -}}
{{- else if and .Values.ingress.className (eq .Values.ingress.className "nginx") -}}
nginx
{{- else if and .Values.ingress.className (eq .Values.ingress.className "route") -}}
route
{{- else if and .Values.ingress.className (eq .Values.ingress.className "gateway") -}}
gateway
{{- else -}}
contour
{{- end -}}
{{- end -}}

{{/*
Get the ingress class name for the Kubernetes resource.
If .Values.ingress.className is set, use it.
Otherwise, default based on classType:
  - nginx: "nginx"
  - contour: "contour"
  - route: (not used, OpenShift Routes don't have ingressClassName)
*/}}
{{- define "retrieval-agent-manager.ingressClassName" -}}
{{- if .Values.ingress.className -}}
{{- .Values.ingress.className -}}
{{- else -}}
{{- include "retrieval-agent-manager.ingressClassType" . -}}
{{- end -}}
{{- end -}}

{{/*
Get the storage class name based on platform.
Default based on .Values.platform:
  - azure: "azurefile-sas"
  - aws: "efs-sc"
  - kubernetes, openshift: "nfs-client"
*/}}
{{- define "retrieval-agent-manager.defaultStorageClassName" -}}
{{- if eq .Values.platform "azure" -}}
azurefile-sas
{{- else if eq .Values.platform "aws" -}}
efs-sc
{{- else -}}
nfs-client
{{- end -}}
{{- end -}}

{{/*
Determine whether to create the storage class based on platform.
If .Values.storage.createStorageClass is set, use it.
Otherwise, default based on .Values.platform:
  - azure: true
  - aws, kubernetes, openshift: false
*/}}
{{- define "retrieval-agent-manager.createStorageClass" -}}
{{- if not (kindIs "invalid" .Values.storage.customStorageClass.create) -}}
{{- .Values.storage.customStorageClass.create -}}
{{- else -}}
{{- if eq .Values.platform "azure" -}}
true
{{- else -}}
false
{{- end -}}
{{- end -}}
{{- end -}}
