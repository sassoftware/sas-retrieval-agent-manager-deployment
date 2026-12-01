---
layout: default
title: Traces
parent: Monitoring
nav_order: 2
---

# Traces in SAS Retrieval Agent Manager

The SAS Retrieval Agent Manager system collects and processes distributed traces using [Vector](https://vector.dev/), a high-performance observability data pipeline. Vector receives OpenTelemetry traces from applications and routes them to multiple observability backends for analysis and visualization.

> **Note:** Please have `enable_genai_traces: 'True'` in your SAS Retrieval Agent Manager values file. The location of this value depends on the version deployed.

## Architecture Overview

```text
SAS Retrieval Agent Manager API → Vector (OTLP) → Phoenix / Langfuse
```

Vector runs as a DaemonSet in the cluster, collecting:

- **Traces**: Distributed tracing data from AI agent operations, LangChain executions, and tool calls

## Configuration

### Vector Pipeline Components

The trace pipeline has two components:

1. **Sources**: OTLP data collection from applications
2. **Sinks**: Delivery to observability platforms (Phoenix, Langfuse)

### Traces Pipeline

Vector 0.63 accepts traces over gRPC and HTTP and forwards them in OTLP format without a remap
transform. Select only `traces` for OTLP decoding to keep logs and metrics in Vector's native format:

```yaml
sources:
  # Collects traces, logs, and metrics from SAS Retrieval Agent Manager
  # Accessible through otel.logs, otel.metrics, and otel.traces
  otel:
    type: opentelemetry
    decoding:
      codec: otlp
      signal_types: [traces]
    grpc:
      address: 0.0.0.0:4317
    http:
      address: 0.0.0.0:4318

sinks:
  # Requires Phoenix deployment in cluster
  phoenix:
    inputs:
      - otel.traces
    protocol:
      compression: none
      encoding:
        codec: otlp
      type: http
      uri: http://phoenix-svc.phoenix.svc.cluster.local:6006/v1/traces
    type: opentelemetry

  # Requires account and API key creation in Langfuse
  # Requires a public Langfuse account
  langfuse:
    inputs:
      - otel.traces
    protocol:
      compression: none
      encoding:
        codec: otlp
      type: http
      uri: https://us.cloud.langfuse.com/api/public/otel/v1/traces
      request:
        headers:
          Accept: "*/*"
          Authorization: "Basic <b64_encoded_pk:sk>"
    type: opentelemetry
```

> **Note:** See a full [Vector example values file here](https://github.com/sassoftware/sas-retrieval-agent-manager-deployment/blob/main/examples/dependencies/optional/monitoring/vector.yaml) and full [Phoenix example values file here](https://github.com/sassoftware/sas-retrieval-agent-manager-deployment/blob/main/examples/dependencies/optional/monitoring/phoenix.yaml)

## Installation

To install Vector, edit the [example Vector values file](https://github.com/sassoftware/sas-retrieval-agent-manager-deployment/blob/main/examples/dependencies/optional/monitoring/vector.yaml) to your desired settings and run the following commands:

```sh
helm install vector vector/vector \
    -n vector -f .\values.yaml \
    --create-namespace --version 0.46.0
```

To install Phoenix, edit the [example Phoenix values file](https://github.com/sassoftware/sas-retrieval-agent-manager-deployment/blob/main/examples/dependencies/optional/monitoring/phoenix.yaml) to your desired settings and run the following commands:

```sh
helm install phoenix oci://registry-1.docker.io/arizephoenix/phoenix-helm \
    -f .\values.yaml --version 4.0.7 \
    -n phoenix --create-namespace
```

## Observability Backends

### Phoenix

[Phoenix](https://github.com/Arize-ai/phoenix) is an open-source observability platform for LLM applications.

**Requirements:**

- Phoenix must be deployed in the cluster

- Default endpoint: `http://phoenix-svc.phoenix.svc.cluster.local:6006`

**Features:**

- Real-time trace visualization

- LLM performance metrics

- Token usage tracking

- Latency analysis

### Langfuse

[Langfuse](https://langfuse.com/) is a hosted observability and analytics platform for LLM applications.

**Requirements:**

- Langfuse account

- API key pair (public key and secret key)

- Base64-encoded credentials in format: `base64(public_key:secret_key)`

**Features:**

- Trace persistence and historical analysis

- Cost tracking and budgeting

- Team collaboration

- Advanced filtering and search

## Testing

### Verify Vector is Running

```bash
# Check Vector pods
kubectl get pods -n vector

# View Vector logs
kubectl logs -n vector -l app.kubernetes.io/name=vector --tail=100

# Check for trace processing
kubectl logs -n vector -l app.kubernetes.io/name=vector | grep "otel.traces"
```

### Verify Traces in Phoenix

```bash
# Port-forward Phoenix UI
kubectl port-forward -n phoenix svc/phoenix-svc 6006:6006

# Open in browser
open http://localhost:6006
```

## Troubleshooting

### Common Issues

#### 1. OTLP Format Errors

**Error**: Traces not appearing in Phoenix/Langfuse

**Solution**: Verify the sinks read directly from `otel.traces`, use the `otlp` codec, and point to
the backend's trace ingestion endpoint. Check Vector logs for encoding or delivery errors:

```bash
kubectl logs -n vector -l app.kubernetes.io/name=vector
```

#### 2. Phoenix Connection Failures

**Error**: `Service call failed` or connection timeouts

Check Phoenix is accessible:

```bash
kubectl get svc -n phoenix phoenix-svc
kubectl get pods -n phoenix

# Test connectivity from Vector pod
kubectl exec -n vector <vector-pod> -- curl http://phoenix-svc.phoenix.svc.cluster.local:6006/healthz
```

#### 3. Langfuse Authentication Issues

**Error**: 401 Unauthorized

Verify credentials are properly encoded:

```bash
# Test your credentials
echo -n "pk-lf-xxx:sk-lf-xxx" | base64

# Verify the header in Vector config matches
kubectl get configmap -n vector vector-config -o yaml | grep Authorization
```

## Related Documentation

- [Vector Documentation](https://vector.dev/docs/)
- [OpenTelemetry Specification](https://opentelemetry.io/docs/)
- [Phoenix Documentation](https://docs.arize.com/phoenix/)
- [Langfuse Documentation](https://langfuse.com/docs)
- [VRL Language Reference](https://vector.dev/docs/reference/vrl/)