{{/*
Gateway API templates. A Gateway owns the address, the listeners and the
certificate; an HTTPRoute carries one application's routes and attaches to a
Gateway through `parentRefs`.

  ingress.gateway.create: true   this release creates the Gateway
  ingress.gateway.create: false  routes attach to a Gateway owned elsewhere,
                                 named in `ingress.gateway.parentRefs`

Attachment is claimed by the route and only has to be permitted by the
Gateway's `allowedRoutes`, so nothing has to be delegated from the other side.

Every route carries its full path prefix and sets `hostnames` from
`ingress.domain`, so it renders the same on either kind of Gateway. Matching
ranks by path-prefix length rather than document order, so a longer prefix wins
across separate HTTPRoute objects.
*/}}

{{/*
Name of the Gateway this release attaches to, and creates when it owns it.
*/}}
{{- define "gateway.name" -}}
{{- $gateway := (dig "gateway" (dict) (.Values.ingress | default dict)) -}}
{{- $gateway.name | default (printf "%s-gateway" (include "retrieval-agent-manager.fullname" .)) -}}
{{- end -}}

{{/*
Namespace of that Gateway. Defaults to the release namespace.
*/}}
{{- define "gateway.namespace" -}}
{{- $gateway := (dig "gateway" (dict) (.Values.ingress | default dict)) -}}
{{- $gateway.namespace | default .Release.Namespace -}}
{{- end -}}

{{/*
The GatewayClass for a Gateway this release creates:
`ingress.gateway.className` first, then `ingress.className`. There is no
default beyond that, because a GatewayClass name is cluster-specific and an
unmatched one produces a Gateway that no controller reconciles.
*/}}
{{- define "gateway.className" -}}
{{- $gateway := (dig "gateway" (dict) (.Values.ingress | default dict)) -}}
{{- $className := $gateway.className | default .Values.ingress.className -}}
{{- required "ingress.gateway.className (or ingress.className) is required when the ingress class type is gateway and ingress.gateway.create is true: it names the GatewayClass that reconciles the Gateway this release creates, and no default can be guessed for a cluster" $className -}}
{{- end -}}

{{/*
Whether this release creates the Gateway object itself. Separate from
`enableRootIngress`: a Gateway holds listeners and an address but no routes, so
owning the object and serving the hostname are independent. Defaults to false.
*/}}
{{- define "gateway.create" -}}
{{- $gateway := (dig "gateway" (dict) (.Values.ingress | default dict)) -}}
{{- if $gateway.create -}}
true
{{- end -}}
{{- end -}}

{{/*
Whether this release answers at `/` on the hostname. Driven by
`enableRootIngress`, with the same meaning it has for nginx and Contour, and
independent of who created the Gateway.
*/}}
{{- define "gateway.ownsHostname" -}}
{{- if (or (not (hasKey .Values.ingress "enableRootIngress")) (eq .Values.ingress.enableRootIngress true)) -}}
true
{{- end -}}
{{- end -}}

{{/*
Name of the listener carrying plain HTTP, when one is known. Known only for a
Gateway this release renders; otherwise `ingress.gateway.httpListenerName` has
to supply it, and until it does the HTTP-to-HTTPS redirect is not published.
A redirect route that cannot be pinned to the HTTP listener attaches to every
listener, including the HTTPS one, and redirects HTTPS to itself.
*/}}
{{- define "gateway.httpListenerName" -}}
{{- $gateway := (dig "gateway" (dict) (.Values.ingress | default dict)) -}}
{{- if $gateway.httpListenerName -}}
{{- $gateway.httpListenerName -}}
{{- else if and (include "gateway.create" .) (not $gateway.listeners) -}}
http
{{- end -}}
{{- end -}}

{{/*
Name of the listener carrying HTTPS, when one is known. Keeps the bare-host
redirect off the plain-HTTP listener, so it cannot answer before the HTTPS
redirect has sent the client on.
*/}}
{{- define "gateway.httpsListenerName" -}}
{{- $gateway := (dig "gateway" (dict) (.Values.ingress | default dict)) -}}
{{- $tlsEnabled := and ((include "testValuesPath" (list .Values "ingress" "tls" "enabled")) | eq "true" | default false) (.Values.ingress.tls.enabled | default false) -}}
{{- if $gateway.httpsListenerName -}}
{{- $gateway.httpsListenerName -}}
{{- else if and (include "gateway.create" .) (not $gateway.listeners) $tlsEnabled -}}
https
{{- end -}}
{{- end -}}

{{/*
`parentRefs` for every HTTPRoute this release publishes.

`ingress.gateway.parentRefs` is written through verbatim when set, covering
several Gateways or a parent that is not a Gateway.

Otherwise one reference is built from `ingress.gateway.name`/`namespace`, plus
`sectionName` when a specific listener is wanted. The namespace is always
emitted, because an omitted namespace resolves in the route's namespace and
silently matches nothing.

`group` and `kind` are the API server's own defaults, spelled out so that a
server-side apply diff, which merges locally without CRD defaulting, does not
report drift forever. A verbatim `parentRefs` keeps its own values; an explicit
`null` counts as unset.

Usage: {{ include "gateway.parentRefs" . }}
*/}}
{{- define "gateway.parentRefs" -}}
{{- $ctx := . -}}
{{- $gateway := (dig "gateway" (dict) ($ctx.Values.ingress | default dict)) -}}
{{- with $gateway.parentRefs }}
{{- $refs := list }}
{{- range . }}
{{- $ref := deepCopy . }}
{{- if kindIs "invalid" $ref.group }}{{- $_ := set $ref "group" "gateway.networking.k8s.io" }}{{- end }}
{{- if kindIs "invalid" $ref.kind }}{{- $_ := set $ref "kind" "Gateway" }}{{- end }}
{{- $refs = append $refs $ref }}
{{- end }}
{{- toYaml $refs }}
{{- else }}
- group: gateway.networking.k8s.io
  kind: Gateway
  name: {{ include "gateway.name" $ctx }}
  namespace: {{ include "gateway.namespace" $ctx }}
  {{- with $gateway.sectionName }}
  sectionName: {{ . }}
  {{- end }}
{{- end }}
{{- end -}}

{{/*
`hostnames` for the HTTPRoutes. Omitted when `ingress.domain` is unset, which
makes the route match every hostname the Gateway serves, and is only safe on a
Gateway dedicated to this release.
*/}}
{{- define "gateway.hostnames" -}}
{{- with .Values.ingress.domain }}
hostnames:
  - {{ . | quote }}
{{- end }}
{{- end -}}

{{/*
The Gateway, rendered only when this release owns the FQDN.

Listeners, unless `ingress.gateway.listeners` overrides them wholesale:

  TLS off  one HTTP listener on 80.
  TLS on   an HTTPS listener on 443 holding the certificate, plus an HTTP
           listener on 80 that exists only to be redirected from. Without it,
           plain-HTTP clients get a refused connection instead of a redirect.

`allowedRoutes` stays at the API default of same-namespace.

Usage: {{ include "gateway.resource" . }}
*/}}
{{- define "gateway.resource" -}}
{{- $ctx := . -}}
{{- $gateway := (dig "gateway" (dict) ($ctx.Values.ingress | default dict)) -}}
{{- $tlsEnabled := and ((include "testValuesPath" (list $ctx.Values "ingress" "tls" "enabled")) | eq "true" | default false) ($ctx.Values.ingress.tls.enabled | default false) -}}
{{- $domain := required "ingress.domain is required when the ingress class type is gateway and ingress.gateway.create is true: the Gateway listener owns the hostname" $ctx.Values.ingress.domain -}}
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata:
  name: {{ include "gateway.name" $ctx }}
  labels:
    {{- include "retrieval-agent-manager.labels" $ctx | nindent 4 }}
  {{- with $gateway.annotations }}
  annotations:
    {{- toYaml . | nindent 4 }}
  {{- end }}
spec:
  gatewayClassName: {{ include "gateway.className" $ctx }}
  {{- with $gateway.infrastructure }}
  infrastructure:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  listeners:
    {{- with $gateway.listeners }}
    {{- toYaml . | nindent 4 }}
    {{- else }}
    - name: http
      protocol: HTTP
      port: {{ $gateway.httpPort | default 80 }}
      hostname: {{ $domain | quote }}
    {{- if $tlsEnabled }}
    - name: https
      protocol: HTTPS
      port: {{ $gateway.httpsPort | default 443 }}
      hostname: {{ $domain | quote }}
      tls:
        mode: Terminate
        certificateRefs:
          - kind: Secret
            name: {{ $ctx.Values.ingress.tls.secretName | default "ingress-tls" }}
    {{- end }}
    {{- end }}
{{- end -}}

{{/*
Whether to publish the HTTP-to-HTTPS redirect route. Only when this release
owns the Gateway and TLS is on; otherwise the redirect belongs to whoever owns
the listeners. `ingress.gateway.httpsRedirect` turns it off for a Gateway whose
HTTP listener is wanted for something else.

Usage: {{ if include "gateway.httpsRedirect.enabled" . }}
*/}}
{{- define "gateway.httpsRedirect.enabled" -}}
{{- $ctx := . -}}
{{- $gateway := (dig "gateway" (dict) ($ctx.Values.ingress | default dict)) -}}
{{- $tlsEnabled := and ((include "testValuesPath" (list $ctx.Values "ingress" "tls" "enabled")) | eq "true" | default false) ($ctx.Values.ingress.tls.enabled | default false) -}}
{{- $wanted := (or (not (hasKey $gateway "httpsRedirect")) (eq $gateway.httpsRedirect true)) -}}
{{- /* Requires a known HTTP listener to pin to. */ -}}
{{- if and (include "gateway.ownsHostname" $ctx) $tlsEnabled $wanted (include "gateway.httpListenerName" $ctx) -}}
true
{{- end -}}
{{- end -}}

{{/*
Routes that belong to the hostname rather than to any component, published only
when this release owns the Gateway:

  * the HTTP-to-HTTPS redirect, attached to the `http` listener by sectionName
    so it cannot also capture HTTPS traffic;
  * the bare-host redirect, sending `/` to the UI.

The bare-host redirect attaches to the HTTPS listener when there is one, so it
does not undo the redirect above by answering plain HTTP itself.

Usage: {{ include "gateway.httproute.root" . }}
*/}}
{{- define "gateway.httproute.root" -}}
{{- $ctx := . -}}
{{- $gateway := (dig "gateway" (dict) ($ctx.Values.ingress | default dict)) -}}
{{- $fullName := include "retrieval-agent-manager.fullname" $ctx -}}
{{- $uiPaths := (dig "ui" "paths" (list "/SASRetrievalAgentManager") ($ctx.Values.ingress | default dict)) -}}
{{- $httpsListener := include "gateway.httpsListenerName" $ctx -}}
{{- if include "gateway.httpsRedirect.enabled" $ctx }}
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: {{ $fullName }}-https-redirect
  labels:
    {{- include "retrieval-agent-manager.labels" $ctx | nindent 4 }}
spec:
  parentRefs:
    - group: gateway.networking.k8s.io
      kind: Gateway
      name: {{ include "gateway.name" $ctx }}
      namespace: {{ include "gateway.namespace" $ctx }}
      sectionName: {{ include "gateway.httpListenerName" $ctx }}
  {{- include "gateway.hostnames" $ctx | nindent 2 }}
  rules:
    - matches:
        - path:
            type: PathPrefix
            value: /
      filters:
        - type: RequestRedirect
          requestRedirect:
            scheme: https
            statusCode: 301
{{ end }}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: {{ $fullName }}-root
  labels:
    {{- include "retrieval-agent-manager.labels" $ctx | nindent 4 }}
spec:
  parentRefs:
    - group: gateway.networking.k8s.io
      kind: Gateway
      name: {{ include "gateway.name" $ctx }}
      namespace: {{ include "gateway.namespace" $ctx }}
      {{- /* Pinned to HTTPS only when that listener is known and the HTTP one
             is being redirected away; otherwise it must stay on every listener
             or the bare hostname answers on none of them. */}}
      {{- if and $httpsListener (include "gateway.httpsRedirect.enabled" $ctx) }}
      sectionName: {{ $httpsListener }}
      {{- end }}
  {{- include "gateway.hostnames" $ctx | nindent 2 }}
  rules:
    {{- with $gateway.extraRules }}
    {{- toYaml . | nindent 4 }}
    {{- end }}
    - matches:
        - path:
            type: Exact
            value: /
      filters:
        - type: RequestRedirect
          requestRedirect:
            path:
              type: ReplaceFullPath
              replaceFullPath: {{ index $uiPaths 0 | quote }}
            statusCode: 302
{{- end -}}

{{/*
One component's HTTPRoute.

Config parameters (same contract as "nginx.ingress" and "contour.httpproxy"):
  - name: the route name (required)
  - serviceName: backing Service name (optional, defaults to name)
  - labels: name of the labels template to include (required)
  - servicePort: Service port number (required)
  - pathsKey: key under .Values.ingress holding `paths` (required)
  - annotationsPath: key under .Values.ingress holding `annotations` (optional)
  - monitoringPort: alternate port for "/monitoring" paths (optional)
  - rewritePrefix: ReplacePrefixMatch target for a sub-path mount
  - applyTimeout: apply ingress.gateway.timeouts to these rules

Each path becomes its own rule rather than several matches on one rule, because
a rule carries the backend and the filters: `monitoringPort` sends one path to
a different port, which a shared rule cannot express.

Usage: {{ include "gateway.httproute" (dict "ctx" . "config" $config) }}
*/}}
{{- define "gateway.httproute" -}}
{{- $ctx := .ctx -}}
{{- $config := .config -}}
{{- $fullName := $config.name | lower -}}
{{- $serviceName := ($config.serviceName | default $config.name) | lower -}}
{{- $svcPort := $config.servicePort -}}
{{- $pathsKey := $config.pathsKey -}}
{{- $annotationsPath := $config.annotationsPath | default $pathsKey -}}
{{- $gateway := (dig "gateway" (dict) ($ctx.Values.ingress | default dict)) -}}
{{- $componentIngress := index $ctx.Values.ingress $pathsKey -}}
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: {{ $fullName }}
  labels:
    {{- include $config.labels $ctx | nindent 4 }}
  {{- $component := index $ctx.Values.ingress $annotationsPath }}
  {{- if and $component (hasKey $component "annotations") }}
  {{- with $component.annotations }}
  annotations:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  {{- end }}
spec:
  parentRefs:
    {{- include "gateway.parentRefs" $ctx | nindent 4 }}
  {{- include "gateway.hostnames" $ctx | nindent 2 }}
  rules:
    {{- range $componentIngress.paths }}
    - matches:
        - path:
            type: PathPrefix
            value: {{ . | quote }}
      {{- if $config.rewritePrefix }}
      filters:
        - type: URLRewrite
          urlRewrite:
            path:
              type: ReplacePrefixMatch
              replacePrefixMatch: {{ $config.rewritePrefix | quote }}
      {{- end }}
      {{- if $config.applyTimeout }}
      {{- with $gateway.timeouts }}
      timeouts:
        {{- toYaml . | nindent 8 }}
      {{- end }}
      {{- end }}
      {{- /*
        `group`, `kind` and `weight` are the API server's own defaults, spelled
        out so that a server-side apply diff, which merges locally without CRD
        defaulting, does not report drift against a live object that has them.
      */}}
      backendRefs:
        - group: ""
          kind: Service
          name: {{ $serviceName }}
          {{- if and $config.monitoringPort (contains "/monitoring" .) }}
          port: {{ $config.monitoringPort }}
          {{- else }}
          port: {{ $svcPort }}
          {{- end }}
          weight: 1
    {{- end }}
{{- end -}}
