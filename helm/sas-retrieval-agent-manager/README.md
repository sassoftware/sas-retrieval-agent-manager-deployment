# sas-retrieval-agent-manager

![Version: 2026.12.0](https://img.shields.io/badge/Version-2026.12.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 2026.12.0](https://img.shields.io/badge/AppVersion-2026.12.0-informational?style=flat-square)

A comprehensive Helm chart for deploying SAS Retrieval Agent Manager (RAM) platform. Provides AI-powered document retrieval, processing, and management capabilities with integrated authentication, file management, and vector search functionality.

**Homepage:** <https://www.sas.com/en_us/software/viya.html>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| SAS Institute | <support@sas.com> | <https://www.sas.com> |

## Source Code

* <https://github.com/sassoftware/sas-retrieval-agent-manager-deployment>

## Requirements

Kubernetes: `>=1.24.0-0`

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| api | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"autoscaling":{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80,"targetMemoryUtilizationPercentage":80},"childScheduling":{"agentDevServer":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"agentProdServer":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"automation":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"embeddingModel":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"eval":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"mcpToolServer":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"source":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"vectorizationHub":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}},"config":{"azure_settings":{"azure_identity":{"client_id":"","enabled":false,"scope":"https://cognitiveservices.azure.com/.default","token_keyword":"AZURE_IDENTITY"},"openAI":{"default_api_version":"2024-10-21"}},"base_path":"/SASRetrievalAgentManager/api","enable_dev_mode":"False","enable_genai_traces":"False","hide_destination_secrets":"False","hide_llm_secrets":"False","license":"","license_secret":null,"log_level":"INFO","num_workers":4,"sslVerify":"True"},"latest_version":"v1","livenessProbe":{"failureThreshold":15,"initialDelaySeconds":30,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":1001,"runAsGroup":1001,"runAsNonRoot":true,"runAsUser":1001,"seccompProfile":{"type":"RuntimeDefault"}},"readinessProbe":{"failureThreshold":5,"initialDelaySeconds":30,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1},"replicaCount":2,"resources":{"limits":{"cpu":2,"memory":"5Gi"},"requests":{"cpu":"250m","memory":"2Gi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"privileged":false,"readOnlyRootFilesystem":true,"runAsGroup":1001,"runAsNonRoot":true,"runAsUser":1001,"seccompProfile":{"type":"RuntimeDefault"}},"service":{"internalPort":8765,"port":80,"type":"ClusterIP"},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-api"},"spawn":{"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-api-spawn"}},"tolerations":[],"volumeMounts":[],"volumes":[]}` | SAS Retrieval Agent Manager API: Main backend service |
| api.affinity | object | `{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}}` | Map of node/pod affinities |
| api.autoscaling | object | `{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80,"targetMemoryUtilizationPercentage":80}` | Horizontal Pod Autoscaler configuration |
| api.autoscaling.enabled | bool | `false` | Enable horizontal pod autoscaling |
| api.autoscaling.maxReplicas | int | `100` | Maximum number of replicas |
| api.autoscaling.minReplicas | int | `1` | Minimum number of replicas |
| api.autoscaling.targetCPUUtilizationPercentage | int | `80` | Target CPU utilization percentage for scaling |
| api.autoscaling.targetMemoryUtilizationPercentage | int | `80` | Target memory utilization percentage for scaling (optional) |
| api.childScheduling | object | `{"agentDevServer":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"agentProdServer":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"automation":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"embeddingModel":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"eval":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"mcpToolServer":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"source":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]},"vectorizationHub":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}}` | Configuration for scheduling child entities spawned by the API. |
| api.childScheduling.agentDevServer | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the Agent Development Server |
| api.childScheduling.agentProdServer | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the Agent Production Server |
| api.childScheduling.automation | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the automation pods |
| api.childScheduling.embeddingModel | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the embedding model pods |
| api.childScheduling.eval | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the Evaluation pods |
| api.childScheduling.mcpToolServer | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the MCP Tool Server pods |
| api.childScheduling.source | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the Custom and Git source pods |
| api.childScheduling.vectorizationHub | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"tolerations":[]}` | Scheduling configuration for the Vectorization Hub pods |
| api.config.azure_settings | object | `{"azure_identity":{"client_id":"","enabled":false,"scope":"https://cognitiveservices.azure.com/.default","token_keyword":"AZURE_IDENTITY"},"openAI":{"default_api_version":"2024-10-21"}}` | Azure integration settings for API and identity management |
| api.config.azure_settings.azure_identity | object | `{"client_id":"","enabled":false,"scope":"https://cognitiveservices.azure.com/.default","token_keyword":"AZURE_IDENTITY"}` | Azure integration settings for identity management |
| api.config.azure_settings.azure_identity.client_id | string | `""` | Azure AD client ID for authentication (leave blank to disable) |
| api.config.azure_settings.azure_identity.enabled | bool | `false` | Enable Azure AD identity integration (true/false) |
| api.config.azure_settings.azure_identity.scope | string | `"https://cognitiveservices.azure.com/.default"` | OAuth2 scope for Azure Cognitive Services authentication |
| api.config.azure_settings.azure_identity.token_keyword | string | `"AZURE_IDENTITY"` | Keyword used to identify Azure identity tokens in requests |
| api.config.azure_settings.openAI.default_api_version | string | `"2024-10-21"` | Default API version for Azure OpenAI service (format: YYYY-MM-DD) |
| api.config.base_path | string | `"/SASRetrievalAgentManager/api"` | Base path for API endpoints |
| api.config.enable_dev_mode | string | `"False"` | Enable development mode features |
| api.config.enable_genai_traces | string | `"False"` | Whether to send traces to the observability platform via vector |
| api.config.hide_destination_secrets | string | `"False"` | Whether to hide the destination secrets in the UI |
| api.config.hide_llm_secrets | string | `"False"` | Whether to hide the LLM api key in the UI |
| api.config.license | string | `""` | License content (if not using secret) |
| api.config.license_secret | string | `nil` | Name of the license secret |
| api.config.log_level | string | `"INFO"` | Log level for the API |
| api.config.num_workers | int | `4` | Number of worker processes |
| api.config.sslVerify | string | `"True"` | SSL verification setting |
| api.latest_version | string | `"v1"` | Latest API version |
| api.livenessProbe | object | `{"failureThreshold":15,"initialDelaySeconds":30,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}` | Liveness probe configuration for API |
| api.livenessProbe.failureThreshold | int | `15` | Number of consecutive failures required to mark container as not ready |
| api.livenessProbe.initialDelaySeconds | int | `30` | Initial delay before starting probes |
| api.livenessProbe.periodSeconds | int | `10` | How often to perform the probe |
| api.livenessProbe.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| api.livenessProbe.timeoutSeconds | int | `1` | Timeout for the probe |
| api.nodeSelector | object | `{}` | Node labels for pod assignment |
| api.podAnnotations | object | `{}` | Annotations to add to the pods |
| api.podLabels | object | `{}` | Labels to add to the pods |
| api.podSecurityContext | object | `{"fsGroup":1001,"runAsGroup":1001,"runAsNonRoot":true,"runAsUser":1001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the pods |
| api.podSecurityContext.fsGroup | int | `1001` | Group ID for file system ownership |
| api.podSecurityContext.runAsGroup | int | `1001` | Group ID to run the entrypoint of the container process |
| api.podSecurityContext.runAsNonRoot | bool | `true` | Indicates that the container must be run as a non-root user |
| api.podSecurityContext.runAsUser | int | `1001` | User ID to run the entrypoint of the container process |
| api.podSecurityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the pod |
| api.readinessProbe | object | `{"failureThreshold":5,"initialDelaySeconds":30,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}` | Readiness probe configuration for API |
| api.readinessProbe.failureThreshold | int | `5` | Number of consecutive failures required to mark container as not ready |
| api.readinessProbe.initialDelaySeconds | int | `30` | Initial delay before starting probes |
| api.readinessProbe.periodSeconds | int | `10` | How often to perform the probe |
| api.readinessProbe.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| api.readinessProbe.timeoutSeconds | int | `1` | Timeout for the probe |
| api.replicaCount | int | `2` | Number of replicas to run. Chart is not designed to scale horizontally, use at your own risk |
| api.resources | object | `{"limits":{"cpu":2,"memory":"5Gi"},"requests":{"cpu":"250m","memory":"2Gi"}}` | The resources to allocate for the API container |
| api.resources.limits | object | `{"cpu":2,"memory":"5Gi"}` | Resource limits for the container |
| api.resources.limits.cpu | int | `2` | CPU limit |
| api.resources.limits.memory | string | `"5Gi"` | Memory limit |
| api.resources.requests | object | `{"cpu":"250m","memory":"2Gi"}` | Resource requests for the container |
| api.resources.requests.cpu | string | `"250m"` | CPU request |
| api.resources.requests.memory | string | `"2Gi"` | Memory request |
| api.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"privileged":false,"readOnlyRootFilesystem":true,"runAsGroup":1001,"runAsNonRoot":true,"runAsUser":1001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the application container |
| api.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| api.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the container |
| api.securityContext.privileged | bool | `false` | Run as non-privileged container |
| api.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| api.securityContext.runAsGroup | int | `1001` | Group ID to run the entrypoint of the container process |
| api.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user |
| api.securityContext.runAsUser | int | `1001` | User ID to run the entrypoint of the container process |
| api.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the container |
| api.service | object | `{"internalPort":8765,"port":80,"type":"ClusterIP"}` | Kubernetes Service configuration |
| api.service.internalPort | int | `8765` | Internal service port (bypasses OAuth2 proxy for service-to-service calls) |
| api.service.port | int | `80` | Kubernetes Service port (routes through OAuth2 proxy for ingress/external traffic) |
| api.service.type | string | `"ClusterIP"` | Kubernetes Service type |
| api.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-api"}` | Service account configuration for API |
| api.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| api.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| api.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| api.serviceAccount.name | string | `"retrieval-agent-manager-api"` | The name of the service account to use. Set explicitly so the name stays stable for anything that references it out of band, such as the OpenShift SCC RoleBinding. With `create: false` this must name a ServiceAccount that already exists. |
| api.spawn | object | `{"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-api-spawn"}}` | Settings for the services being spawned by the API. These include the embedding model service and the vector store service. |
| api.spawn.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-api-spawn"}` | Service account configuration for API |
| api.spawn.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| api.spawn.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| api.spawn.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| api.spawn.serviceAccount.name | string | `"retrieval-agent-manager-api-spawn"` | The name of the service account to use. |
| api.tolerations | list | `[]` | Tolerations for pod assignment |
| api.volumeMounts | list | `[]` | Additional volumeMounts on the output Deployment definition |
| api.volumes | list | `[]` | Additional volumes on the output Deployment definition |
| db | object | `{"init":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"config":{"application":{"adminRole":"sas_ram_admin_role","createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManager","schema":"retagentmgr","userRole":"sas_ram_user_role"},"database":{"host":"","initializeDb":"true","port":"5432","sslmode":"require"},"keycloak":{"createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManagerIAM","schema":"keycloak"},"migration":{"createUser":true},"monitoring":{"adminRole":"sas_ram_admin_role","createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManagerMonitoring","schema":"monitoring","userRole":"sas_ram_user_role"},"postgrest":{"db":"SASRetrievalAgentManagerMonitoring","schema":"monitoring"},"timescale":{"enabled":false},"vectorStore":{"createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManagerVector","enabled":true,"schema":"vectorstore"},"weaviate":{"enabled":false}},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"resources":{"limits":{"cpu":"200m","memory":"256Mi"},"requests":{"cpu":"100m","memory":"128Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-db-init"},"tolerations":[]},"migration":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"config":{"embModelHydration":{"enabled":false,"models":[]},"llmHydration":{"enabled":false,"endpoint":"","key":"","models":[]}},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"resources":{"limits":{"cpu":"200m","memory":"256Mi"},"requests":{"cpu":"100m","memory":"128Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-db-migration"},"tolerations":[]},"rest":{"adminService":{"port":3001,"type":"ClusterIP"},"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"autoscaling":{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80},"config":{"jwt-role-claim-key":".resource_access.\"sas-ram-app\".roles[0]","log-level":"info","openapi-mode":"follow-privileges","openapi-security-active":true},"livenessProbe":{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1},"livenessProbeMonitoring":{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1},"monitoring":{"adminService":{"port":3003},"service":{"internalPort":3102,"port":3002}},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"readinessProbe":{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1},"readinessProbeMonitoring":{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1},"replicaCount":2,"resources":{"limits":{"cpu":1,"memory":"500Mi"},"requests":{"cpu":"50m","memory":"64Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"service":{"internalPort":3100,"port":3000,"type":"ClusterIP"},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-postgrest"},"tolerations":[],"volumeMounts":[],"volumes":[]},"upgrade":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"resources":{"limits":{"cpu":"200m","memory":"256Mi"},"requests":{"cpu":"100m","memory":"128Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-upgrade-cleanup"},"tolerations":[]}}` | SAS Retrieval Agent Manager DB: Database services |
| db.init.affinity | object | `{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}}` | Map of node/pod affinities |
| db.init.config.application | object | `{"adminRole":"sas_ram_admin_role","createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManager","schema":"retagentmgr","userRole":"sas_ram_user_role"}` | Application database configuration |
| db.init.config.application.adminRole | string | `"sas_ram_admin_role"` | Admin role name for application |
| db.init.config.application.createDB | bool | `true` | Whether to create application database |
| db.init.config.application.createSchema | bool | `true` | Whether to create application schema |
| db.init.config.application.createUser | bool | `true` | Whether to create application user |
| db.init.config.application.db | string | `"SASRetrievalAgentManager"` | Application database name |
| db.init.config.application.schema | string | `"retagentmgr"` | Application schema name |
| db.init.config.application.userRole | string | `"sas_ram_user_role"` | User role name for application |
| db.init.config.database | object | `{"host":"","initializeDb":"true","port":"5432","sslmode":"require"}` | Database connection and initialization configuration |
| db.init.config.database.host | string | `""` | Database host |
| db.init.config.database.initializeDb | string | `"true"` | Whether to initialize the database |
| db.init.config.database.port | string | `"5432"` | Database port |
| db.init.config.database.sslmode | string | `"require"` | SSL mode for database connection |
| db.init.config.keycloak | object | `{"createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManagerIAM","schema":"keycloak"}` | keycloak database and user configuration I believe these keycloak values should be here in the values file as it centralizes user management and we can point to the db.init.config key with customers and let them have at it |
| db.init.config.keycloak.createDB | bool | `true` | Whether to create Keycloak database |
| db.init.config.keycloak.createSchema | bool | `true` | Whether to create Keycloak schema |
| db.init.config.keycloak.createUser | bool | `true` | Whether to create Keycloak user |
| db.init.config.keycloak.db | string | `"SASRetrievalAgentManagerIAM"` | Keycloak database name |
| db.init.config.keycloak.schema | string | `"keycloak"` | Keycloak schema name |
| db.init.config.migration | object | `{"createUser":true}` | Database migration configuration Controls database schema migration operations using Goose migration tool |
| db.init.config.migration.createUser | bool | `true` | Whether to create migration user |
| db.init.config.monitoring | object | `{"adminRole":"sas_ram_admin_role","createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManagerMonitoring","schema":"monitoring","userRole":"sas_ram_user_role"}` | Monitoring database configuration |
| db.init.config.monitoring.adminRole | string | `"sas_ram_admin_role"` | Admin role name for application |
| db.init.config.monitoring.createDB | bool | `true` | Whether to create application database |
| db.init.config.monitoring.createSchema | bool | `true` | Whether to create application schema |
| db.init.config.monitoring.createUser | bool | `true` | Whether to create application user |
| db.init.config.monitoring.userRole | string | `"sas_ram_user_role"` | User role name for application |
| db.init.config.postgrest | object | `{"db":"SASRetrievalAgentManagerMonitoring","schema":"monitoring"}` | PostgREST API configuration Controls REST API generation from PostgreSQL database |
| db.init.config.postgrest.db | string | `"SASRetrievalAgentManagerMonitoring"` | the database for storing logs/metrics |
| db.init.config.postgrest.schema | string | `"monitoring"` | the schema for storing logs/metrics |
| db.init.config.timescale | object | `{"enabled":false}` | TimescaleDB configuration |
| db.init.config.timescale.enabled | bool | `false` | Whether timescale is enabled |
| db.init.config.vectorStore | object | `{"createDB":true,"createSchema":true,"createUser":true,"db":"SASRetrievalAgentManagerVector","enabled":true,"schema":"vectorstore"}` | Vector store configuration Controls vector database setup for AI/ML embeddings and similarity search |
| db.init.config.vectorStore.createDB | bool | `true` | Whether to create vector store database |
| db.init.config.vectorStore.createSchema | bool | `true` | Whether to create vector store schema |
| db.init.config.vectorStore.createUser | bool | `true` | Whether to create vector store user |
| db.init.config.vectorStore.db | string | `"SASRetrievalAgentManagerVector"` | Vector store database name |
| db.init.config.vectorStore.enabled | bool | `true` | Whether vector store is enabled |
| db.init.config.vectorStore.schema | string | `"vectorstore"` | Vector store schema name |
| db.init.config.weaviate | object | `{"enabled":false}` | weaviate settings |
| db.init.config.weaviate.enabled | bool | `false` | Enable hydration for local Weaviate installation |
| db.init.nodeSelector | object | `{}` | Node labels for pod assignment |
| db.init.podAnnotations | object | `{}` | Annotations to add to the pods |
| db.init.podLabels | object | `{}` | Labels to add to the pods |
| db.init.podSecurityContext | object | `{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the pods |
| db.init.podSecurityContext.fsGroup | int | `10001` | Group ID for file system ownership |
| db.init.podSecurityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| db.init.podSecurityContext.runAsNonRoot | bool | `true` | Indicates that the container must be run as a non-root user |
| db.init.podSecurityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| db.init.podSecurityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the pod |
| db.init.resources | object | `{"limits":{"cpu":"200m","memory":"256Mi"},"requests":{"cpu":"100m","memory":"128Mi"}}` | The resources to allocate for the database initialization container |
| db.init.resources.limits | object | `{"cpu":"200m","memory":"256Mi"}` | Resource limits for the container |
| db.init.resources.limits.cpu | string | `"200m"` | CPU limit |
| db.init.resources.limits.memory | string | `"256Mi"` | Memory limit |
| db.init.resources.requests | object | `{"cpu":"100m","memory":"128Mi"}` | Resource requests for the container |
| db.init.resources.requests.cpu | string | `"100m"` | CPU request |
| db.init.resources.requests.memory | string | `"128Mi"` | Memory request |
| db.init.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the application container |
| db.init.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| db.init.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the container |
| db.init.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| db.init.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user |
| db.init.securityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| db.init.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the container |
| db.init.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-db-init"}` | Service account configuration for database initialization |
| db.init.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| db.init.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| db.init.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| db.init.serviceAccount.name | string | `"retrieval-agent-manager-db-init"` | The name of the service account to use. |
| db.init.tolerations | list | `[]` | Tolerations for pod assignment |
| db.migration.affinity | object | `{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}}` | Map of node/pod affinities |
| db.migration.config.embModelHydration | object | `{"enabled":false,"models":[]}` | Embedding model hydration configuration |
| db.migration.config.embModelHydration.enabled | bool | `false` | Whether to automatically hydrate embedding model data |
| db.migration.config.embModelHydration.models | list | `[]` | List of model names to hydrate Examples:   - "ibm-granite/granite-embedding-30m-english"   - "prdev/mini-gte"   - "sentence-transformers/all-MiniLM-L6-v2"   - "nomic-ai/nomic-embed-text-v2-moe"   - "ibm-granite/granite-embedding-107m-multilingual"   - "sentence-transformers/distiluse-base-multilingual-cased-v2" |
| db.migration.config.llmHydration | object | `{"enabled":false,"endpoint":"","key":"","models":[]}` | LLM hydration configuration |
| db.migration.config.llmHydration.enabled | bool | `false` | Whether to automatically hydrate LLM data |
| db.migration.config.llmHydration.endpoint | string | `""` | Endpoint for LLM provider Example: |
| db.migration.config.llmHydration.key | string | `""` | B64 Encoded API key for LLM provider |
| db.migration.config.llmHydration.models | list | `[]` | List of models to hydrate Examples:     - name: "gpt-4.1"       context_limit: 1047576     - name: "gpt-4.1-mini"       context_limit: 1047576     - name: "gpt-4.1-nano"       context_limit: 1047576 |
| db.migration.nodeSelector | object | `{}` | Node labels for pod assignment |
| db.migration.podAnnotations | object | `{}` | Annotations to add to the pods |
| db.migration.podLabels | object | `{}` | Labels to add to the pods |
| db.migration.podSecurityContext | object | `{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the pods |
| db.migration.podSecurityContext.fsGroup | int | `10001` | Group ID for file system ownership |
| db.migration.podSecurityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| db.migration.podSecurityContext.runAsNonRoot | bool | `true` | Indicates that the container must be run as a non-root user |
| db.migration.podSecurityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| db.migration.podSecurityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the pod |
| db.migration.resources | object | `{"limits":{"cpu":"200m","memory":"256Mi"},"requests":{"cpu":"100m","memory":"128Mi"}}` | The resources to allocate for the database migration container |
| db.migration.resources.limits | object | `{"cpu":"200m","memory":"256Mi"}` | Resource limits for the container |
| db.migration.resources.limits.cpu | string | `"200m"` | CPU limit |
| db.migration.resources.limits.memory | string | `"256Mi"` | Memory limit |
| db.migration.resources.requests | object | `{"cpu":"100m","memory":"128Mi"}` | Resource requests for the container |
| db.migration.resources.requests.cpu | string | `"100m"` | CPU request |
| db.migration.resources.requests.memory | string | `"128Mi"` | Memory request |
| db.migration.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the application container |
| db.migration.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| db.migration.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the container |
| db.migration.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| db.migration.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user |
| db.migration.securityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| db.migration.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the container |
| db.migration.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-db-migration"}` | Service account configuration for database migration |
| db.migration.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| db.migration.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| db.migration.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| db.migration.serviceAccount.name | string | `"retrieval-agent-manager-db-migration"` | The name of the service account to use. |
| db.migration.tolerations | list | `[]` | Tolerations for pod assignment |
| db.rest.adminService | object | `{"port":3001,"type":"ClusterIP"}` | Admin service configuration for PostgREST management |
| db.rest.adminService.port | int | `3001` | Kubernetes Service port for PostgREST admin interface |
| db.rest.adminService.type | string | `"ClusterIP"` | Kubernetes Service type for PostgREST admin interface |
| db.rest.affinity | object | `{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}}` | Map of node/pod affinities |
| db.rest.autoscaling | object | `{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80}` | Horizontal Pod Autoscaler configuration |
| db.rest.autoscaling.enabled | bool | `false` | Enable horizontal pod autoscaling |
| db.rest.autoscaling.maxReplicas | int | `100` | Maximum number of replicas |
| db.rest.autoscaling.minReplicas | int | `1` | Minimum number of replicas |
| db.rest.autoscaling.targetCPUUtilizationPercentage | int | `80` | Target CPU utilization percentage for scaling |
| db.rest.config.jwt-role-claim-key | string | `".resource_access.\"sas-ram-app\".roles[0]"` | JWT role claim key configuration (uses value from keycloak.clientId) |
| db.rest.config.log-level | string | `"info"` | Log level for PostgREST (info, warn, etc.) |
| db.rest.config.openapi-mode | string | `"follow-privileges"` | OpenAPI mode configuration |
| db.rest.config.openapi-security-active | bool | `true` | Whether OpenAPI security is active |
| db.rest.livenessProbe | object | `{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}` | Liveness probe configuration for PostgREST |
| db.rest.livenessProbe.failureThreshold | int | `3` | Number of consecutive failures required to mark container as not ready |
| db.rest.livenessProbe.periodSeconds | int | `10` | How often to perform the probe |
| db.rest.livenessProbe.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| db.rest.livenessProbe.timeoutSeconds | int | `1` | Timeout for the probe |
| db.rest.livenessProbeMonitoring | object | `{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}` | Liveness probe configuration for PostgREST |
| db.rest.livenessProbeMonitoring.failureThreshold | int | `3` | Number of consecutive failures required to mark container as not ready |
| db.rest.livenessProbeMonitoring.periodSeconds | int | `10` | How often to perform the probe |
| db.rest.livenessProbeMonitoring.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| db.rest.livenessProbeMonitoring.timeoutSeconds | int | `1` | Timeout for the probe |
| db.rest.monitoring.adminService | object | `{"port":3003}` | Port for PostgREST monitoring admin server |
| db.rest.monitoring.adminService.port | int | `3003` | Kubernetes Service port for PostgREST admin interface on the monitoring db |
| db.rest.monitoring.service | object | `{"internalPort":3102,"port":3002}` | Port for PostgREST monitoring server |
| db.rest.monitoring.service.internalPort | int | `3102` | Internal monitoring service port (bypasses OAuth2 proxy for service-to-service calls) |
| db.rest.monitoring.service.port | int | `3002` | Kubernetes Service port for PostgREST interface on the monitoring db (routes through OAuth2 proxy) |
| db.rest.nodeSelector | object | `{}` | Node labels for pod assignment |
| db.rest.podAnnotations | object | `{}` | Annotations to add to the pods |
| db.rest.podLabels | object | `{}` | Labels to add to the pods |
| db.rest.podSecurityContext | object | `{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the pods |
| db.rest.podSecurityContext.fsGroup | int | `10001` | Group ID for file system ownership |
| db.rest.podSecurityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| db.rest.podSecurityContext.runAsNonRoot | bool | `true` | Indicates that the container must be run as a non-root user |
| db.rest.podSecurityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| db.rest.podSecurityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the pod |
| db.rest.readinessProbe | object | `{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}` | Readiness probe configuration for PostgREST |
| db.rest.readinessProbe.failureThreshold | int | `3` | Number of consecutive failures required to mark container as not ready |
| db.rest.readinessProbe.periodSeconds | int | `10` | How often to perform the probe |
| db.rest.readinessProbe.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| db.rest.readinessProbe.timeoutSeconds | int | `1` | Timeout for the probe |
| db.rest.readinessProbeMonitoring | object | `{"failureThreshold":3,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}` | Readiness probe configuration for PostgREST |
| db.rest.readinessProbeMonitoring.failureThreshold | int | `3` | Number of consecutive failures required to mark container as not ready |
| db.rest.readinessProbeMonitoring.periodSeconds | int | `10` | How often to perform the probe |
| db.rest.readinessProbeMonitoring.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| db.rest.readinessProbeMonitoring.timeoutSeconds | int | `1` | Timeout for the probe |
| db.rest.replicaCount | int | `2` | Number of replicas to run. Chart is not designed to scale horizontally, use at your own risk |
| db.rest.resources | object | `{"limits":{"cpu":1,"memory":"500Mi"},"requests":{"cpu":"50m","memory":"64Mi"}}` | The resources to allocate for the PostgREST container |
| db.rest.resources.limits | object | `{"cpu":1,"memory":"500Mi"}` | Resource limits for the container |
| db.rest.resources.limits.cpu | int | `1` | CPU limit |
| db.rest.resources.limits.memory | string | `"500Mi"` | Memory limit |
| db.rest.resources.requests | object | `{"cpu":"50m","memory":"64Mi"}` | Resource requests for the container |
| db.rest.resources.requests.cpu | string | `"50m"` | CPU request |
| db.rest.resources.requests.memory | string | `"64Mi"` | Memory request |
| db.rest.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the application container |
| db.rest.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| db.rest.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the container |
| db.rest.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| db.rest.securityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| db.rest.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user |
| db.rest.securityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| db.rest.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the container |
| db.rest.service | object | `{"internalPort":3100,"port":3000,"type":"ClusterIP"}` | Kubernetes Service configuration |
| db.rest.service.internalPort | int | `3100` | Internal service port (bypasses OAuth2 proxy for service-to-service calls) |
| db.rest.service.port | int | `3000` | Kubernetes Service port (routes through OAuth2 proxy for ingress/external traffic) |
| db.rest.service.type | string | `"ClusterIP"` | Kubernetes Service type |
| db.rest.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-postgrest"}` | Service account configuration |
| db.rest.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| db.rest.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| db.rest.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| db.rest.serviceAccount.name | string | `"retrieval-agent-manager-postgrest"` | The name of the service account to use. |
| db.rest.tolerations | list | `[]` | Tolerations for pod assignment |
| db.rest.volumeMounts | list | `[]` | Additional volumeMounts on the output Deployment definition |
| db.rest.volumes | list | `[]` | Additional volumes on the output Deployment definition |
| db.upgrade | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"resources":{"limits":{"cpu":"200m","memory":"256Mi"},"requests":{"cpu":"100m","memory":"128Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-upgrade-cleanup"},"tolerations":[]}` | Settings for the Helm pre-upgrade hook jobs: upgrade validation and job cleanup. These run before the rest of the release is upgraded, which constrains how they can be secured on OpenShift. See the podSecurityContext note below. |
| db.upgrade.affinity | object | `{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}}` | Map of node/pod affinities |
| db.upgrade.nodeSelector | object | `{}` | Node labels for pod assignment |
| db.upgrade.podAnnotations | object | `{}` | Annotations to add to the pods |
| db.upgrade.podLabels | object | `{}` | Labels to add to the pods |
| db.upgrade.podSecurityContext | object | `{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the pods. On `platform: openshift` the chart drops `runAsUser`, `runAsGroup`, `runAsNonRoot` AND `fsGroup` from these two jobs, letting the cluster assign them instead. Unlike the rest of the chart these are Helm pre-upgrade hooks, and the chart's SecurityContextConstraints is an ordinary resource rather than a hook, so while the hooks run the cluster still has the previous release's copy of it. They must therefore be admissible under the SCC the namespace already grants, normally `restricted-v2`, which rejects a hardcoded fsGroup. Neither job mounts a volume that needs an fsGroup chown, so nothing is lost. |
| db.upgrade.podSecurityContext.fsGroup | int | `10001` | Group ID for file system ownership. Ignored on OpenShift. |
| db.upgrade.podSecurityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process. Ignored on OpenShift. |
| db.upgrade.podSecurityContext.runAsNonRoot | bool | `true` | Indicates that the container must be run as a non-root user. Ignored on OpenShift. |
| db.upgrade.podSecurityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process. Ignored on OpenShift. |
| db.upgrade.podSecurityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the pod |
| db.upgrade.resources | object | `{"limits":{"cpu":"200m","memory":"256Mi"},"requests":{"cpu":"100m","memory":"128Mi"}}` | The resources to allocate for the database migration container |
| db.upgrade.resources.limits | object | `{"cpu":"200m","memory":"256Mi"}` | Resource limits for the container |
| db.upgrade.resources.limits.cpu | string | `"200m"` | CPU limit |
| db.upgrade.resources.limits.memory | string | `"256Mi"` | Memory limit |
| db.upgrade.resources.requests | object | `{"cpu":"100m","memory":"128Mi"}` | Resource requests for the container |
| db.upgrade.resources.requests.cpu | string | `"100m"` | CPU request |
| db.upgrade.resources.requests.memory | string | `"128Mi"` | Memory request |
| db.upgrade.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the application container. `readOnlyRootFilesystem` applies to the cleanup job, which runs kubectl; the chart mounts an emptyDir at /tmp and sets HOME there so the kubectl discovery cache has somewhere to write. |
| db.upgrade.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| db.upgrade.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the container |
| db.upgrade.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| db.upgrade.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user. Ignored on OpenShift. |
| db.upgrade.securityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process. Ignored on OpenShift. |
| db.upgrade.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the container |
| db.upgrade.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-upgrade-cleanup"}` | Service account configuration for the pre-upgrade cleanup job. The upgrade validation job needs no Kubernetes API access and deliberately runs under the namespace `default` account, so it is unaffected by these settings. |
| db.upgrade.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| db.upgrade.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| db.upgrade.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| db.upgrade.serviceAccount.name | string | `"retrieval-agent-manager-upgrade-cleanup"` | The name of the service account to use. |
| db.upgrade.tolerations | list | `[]` | Tolerations for pod assignment |
| extraObjects | list | `[]` | Extra Kubernetes objects to deploy alongside the main chart Allows deployment of additional secrets, configmaps, or custom resources |
| iam | object | `{"keycloak":{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"autoscaling":{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80},"buildResources":{"limits":{"cpu":"4","memory":"768Mi"},"requests":{"cpu":"50m","memory":"256Mi"}},"config":{"adminRole":"sas-iot-admin","clientId":"sas-ram-app","clientSecret":"","cookieSecret":"","proxy":"edge","realm":"sas-iot","secret_path":"/mnt/config/keycloak","serviceaccountsEnabled":false,"strictHostname":true,"theme":"sasblue","userRole":"sas-iot-user"},"livenessProbe":{"failureThreshold":5,"initialDelaySeconds":0,"periodSeconds":30,"timeoutSeconds":5},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"readinessProbe":{"failureThreshold":3,"initialDelaySeconds":0,"periodSeconds":10,"timeoutSeconds":5},"realmUpdates":{"extraRedirectUris":[],"extraWebOrigins":[],"reconcileClientUrls":true},"replicaCount":2,"resources":{"limits":{"cpu":"2","memory":"768Mi"},"requests":{"cpu":"50m","memory":"256Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"privileged":false,"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"service":{"port":8080,"type":"ClusterIP"},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-keycloak"},"startupProbe":{"failureThreshold":60,"initialDelaySeconds":10,"periodSeconds":5,"timeoutSeconds":5},"tolerations":[],"useHttpProbes":false,"volumeMounts":[],"volumes":[]},"oauthProxy":{"cookie":{"name":"retagentmgr_oauth2_proxy","path":"/"},"extraJwtIssuers":[],"resources":{"limits":{"cpu":"50m","memory":"32Mi"},"requests":{"cpu":"25m","memory":"16Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"oauth2-proxy"},"volumeMounts":[],"volumes":[]}}` | SAS Retrieval Agent Manager IAM: Authentication services |
| iam.keycloak.affinity | object | `{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}}` | Map of node/pod affinities |
| iam.keycloak.autoscaling | object | `{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80}` | Horizontal Pod Autoscaler configuration |
| iam.keycloak.autoscaling.enabled | bool | `false` | Enable horizontal pod autoscaling |
| iam.keycloak.autoscaling.maxReplicas | int | `100` | Maximum number of replicas |
| iam.keycloak.autoscaling.minReplicas | int | `1` | Minimum number of replicas |
| iam.keycloak.autoscaling.targetCPUUtilizationPercentage | int | `80` | Target CPU utilization percentage for scaling |
| iam.keycloak.buildResources | object | `{"limits":{"cpu":"4","memory":"768Mi"},"requests":{"cpu":"50m","memory":"256Mi"}}` | The resources to allocate for the keycloak-build init container. The build runs `kc.sh build`, a short burst of highly parallel work, so a low CPU limit stretches it out: measured 33s at 500m against 7s at 4 CPUs. The request stays small because the burst is brief, so the pod's scheduled footprint does not change. |
| iam.keycloak.buildResources.limits | object | `{"cpu":"4","memory":"768Mi"}` | Resource limits for the container |
| iam.keycloak.buildResources.limits.cpu | string | `"4"` | CPU limit |
| iam.keycloak.buildResources.limits.memory | string | `"768Mi"` | Memory limit |
| iam.keycloak.buildResources.requests | object | `{"cpu":"50m","memory":"256Mi"}` | Resource requests for the container |
| iam.keycloak.buildResources.requests.cpu | string | `"50m"` | CPU request |
| iam.keycloak.buildResources.requests.memory | string | `"256Mi"` | Memory request |
| iam.keycloak.config.adminRole | string | `"sas-iot-admin"` | Admin role name in Keycloak |
| iam.keycloak.config.clientId | string | `"sas-ram-app"` | OAuth2 client ID for the application |
| iam.keycloak.config.clientSecret | string | `""` | OAuth2 client secret for the application. This value must not be empty when secret validation is active. |
| iam.keycloak.config.cookieSecret | string | `""` | OAuth2 Proxy cookie encryption secret. Use 16, 24, or 32 bytes, or URL-safe Base64 for one of these byte lengths. This value must not be empty when secret validation is active. |
| iam.keycloak.config.proxy | string | `"edge"` | Proxy mode configuration (edge, reencrypt, or passthrough) |
| iam.keycloak.config.realm | string | `"sas-iot"` | Keycloak realm name for the application |
| iam.keycloak.config.secret_path | string | `"/mnt/config/keycloak"` | Path to Keycloak configuration secret mount |
| iam.keycloak.config.serviceaccountsEnabled | bool | `false` | Whether service accounts are enabled in Keycloak |
| iam.keycloak.config.strictHostname | bool | `true` | Whether to enforce strict hostname checking |
| iam.keycloak.config.theme | string | `"sasblue"` | Keycloak theme to use |
| iam.keycloak.config.userRole | string | `"sas-iot-user"` | User role name in Keycloak |
| iam.keycloak.livenessProbe | object | `{"failureThreshold":5,"initialDelaySeconds":0,"periodSeconds":30,"timeoutSeconds":5}` | Liveness probe configuration for Keycloak |
| iam.keycloak.livenessProbe.failureThreshold | int | `5` | Number of consecutive failures required to mark container as not ready |
| iam.keycloak.livenessProbe.initialDelaySeconds | int | `0` | Initial delay before starting probes. Kubernetes holds the liveness probe until the startup probe succeeds, so this delay only adds time after Keycloak is already up. |
| iam.keycloak.livenessProbe.periodSeconds | int | `30` | How often to perform the probe |
| iam.keycloak.livenessProbe.timeoutSeconds | int | `5` | Probe timeout. Keep above 1 second: a CPU throttled container can take longer than a second to answer, and repeated liveness timeouts restart the container. |
| iam.keycloak.nodeSelector | object | `{}` | Node labels for pod assignment |
| iam.keycloak.podAnnotations | object | `{}` | Annotations to add to the pods |
| iam.keycloak.podLabels | object | `{}` | Labels to add to the pods |
| iam.keycloak.podSecurityContext | object | `{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the pods |
| iam.keycloak.podSecurityContext.fsGroup | int | `10001` | Group ID for file system ownership |
| iam.keycloak.podSecurityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| iam.keycloak.podSecurityContext.runAsNonRoot | bool | `true` | Indicates that the container must be run as a non-root user |
| iam.keycloak.podSecurityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| iam.keycloak.podSecurityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the pod |
| iam.keycloak.readinessProbe | object | `{"failureThreshold":3,"initialDelaySeconds":0,"periodSeconds":10,"timeoutSeconds":5}` | Readiness probe configuration for Keycloak |
| iam.keycloak.readinessProbe.failureThreshold | int | `3` | Number of consecutive failures required to mark container as not ready |
| iam.keycloak.readinessProbe.initialDelaySeconds | int | `0` | Initial delay before starting probes. Kubernetes holds the readiness probe until the startup probe succeeds, so this delay only keeps traffic away from a pod that is already serving. |
| iam.keycloak.readinessProbe.periodSeconds | int | `10` | How often to perform the probe |
| iam.keycloak.readinessProbe.timeoutSeconds | int | `5` | Probe timeout. Keep above 1 second: a CPU throttled container can take longer than a second to answer, and a timeout counts as a probe failure. |
| iam.keycloak.realmUpdates | object | `{"extraRedirectUris":[],"extraWebOrigins":[],"reconcileClientUrls":true}` | Settings for the realm-update job, which runs after every install and upgrade. |
| iam.keycloak.realmUpdates.extraRedirectUris | list | `[]` | Additional redirect URIs for the application client, kept alongside the one derived from `ingress.domain`. Reconciliation replaces the list rather than appending to it, so entries added in the admin console are removed on the next upgrade. Example:   - https://legacy.example.com/* |
| iam.keycloak.realmUpdates.extraWebOrigins | list | `[]` | Additional web origins for the application client, kept alongside the one derived from `ingress.domain`. Same replacement semantics as `extraRedirectUris`. |
| iam.keycloak.realmUpdates.reconcileClientUrls | bool | `true` | Rewrite the Keycloak clients' rootUrl, redirectUris and webOrigins from `ingress.domain` on every upgrade. The realm import sets those fields only when the realm is created, so without this a changed `ingress.domain` leaves the clients on the old hostname and logins fail. Turn it off to manage the clients by hand. |
| iam.keycloak.replicaCount | int | `2` | Number of replicas to run. Chart is not designed to scale horizontally, use at your own risk |
| iam.keycloak.resources | object | `{"limits":{"cpu":"2","memory":"768Mi"},"requests":{"cpu":"50m","memory":"256Mi"}}` | The resources to allocate for the Keycloak container |
| iam.keycloak.resources.limits | object | `{"cpu":"2","memory":"768Mi"}` | Resource limits for the container |
| iam.keycloak.resources.limits.cpu | string | `"2"` | CPU limit |
| iam.keycloak.resources.limits.memory | string | `"768Mi"` | Memory limit |
| iam.keycloak.resources.requests | object | `{"cpu":"50m","memory":"256Mi"}` | Resource requests for the container |
| iam.keycloak.resources.requests.cpu | string | `"50m"` | CPU request |
| iam.keycloak.resources.requests.memory | string | `"256Mi"` | Memory request |
| iam.keycloak.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"privileged":false,"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the application container |
| iam.keycloak.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| iam.keycloak.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the container |
| iam.keycloak.securityContext.privileged | bool | `false` | Whether the container runs in privileged mode |
| iam.keycloak.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| iam.keycloak.securityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| iam.keycloak.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user |
| iam.keycloak.securityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| iam.keycloak.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the container |
| iam.keycloak.service | object | `{"port":8080,"type":"ClusterIP"}` | Kubernetes Service configuration |
| iam.keycloak.service.port | int | `8080` | Kubernetes Service port |
| iam.keycloak.service.type | string | `"ClusterIP"` | Kubernetes Service type |
| iam.keycloak.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-keycloak"}` | Service account configuration for Keycloak The realm-update job runs under "<this name>-realm-update", which is derived from this value rather than configured separately. |
| iam.keycloak.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| iam.keycloak.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| iam.keycloak.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| iam.keycloak.serviceAccount.name | string | `"retrieval-agent-manager-keycloak"` | The name of the service account to use. |
| iam.keycloak.startupProbe | object | `{"failureThreshold":60,"initialDelaySeconds":10,"periodSeconds":5,"timeoutSeconds":5}` | Startup probe configuration for Keycloak. The startup probe gates the liveness and readiness probes, so it alone decides how long Keycloak may take to boot. failureThreshold multiplied by periodSeconds is the total time allowed. |
| iam.keycloak.startupProbe.failureThreshold | int | `60` | Number of consecutive failures required to mark container as not ready. With periodSeconds 5 this allows 300 seconds for startup. |
| iam.keycloak.startupProbe.initialDelaySeconds | int | `10` | Initial delay before starting probes. Keycloak needs about 20 seconds, so a long delay here only adds dead time before the service accepts traffic. |
| iam.keycloak.startupProbe.periodSeconds | int | `5` | How often to perform the probe |
| iam.keycloak.startupProbe.timeoutSeconds | int | `5` | Probe timeout. Keep above 1 second: a CPU throttled container can take longer than a second to answer, and a timeout counts as a probe failure. |
| iam.keycloak.tolerations | list | `[]` | Tolerations for pod assignment |
| iam.keycloak.useHttpProbes | bool | `false` | Use HTTP for Keycloak health probes and the management interface on port 9000. The default probes use HTTPS. |
| iam.keycloak.volumeMounts | list | `[]` | Additional volumeMounts on the output Deployment definition |
| iam.keycloak.volumes | list | `[]` | Additional volumes on the output Deployment definition |
| iam.oauthProxy | object | `{"cookie":{"name":"retagentmgr_oauth2_proxy","path":"/"},"extraJwtIssuers":[],"resources":{"limits":{"cpu":"50m","memory":"32Mi"},"requests":{"cpu":"25m","memory":"16Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"oauth2-proxy"},"volumeMounts":[],"volumes":[]}` | OAuth2 Proxy configuration for authentication |
| iam.oauthProxy.cookie | object | `{"name":"retagentmgr_oauth2_proxy","path":"/"}` | OAuth2 Proxy session cookie. Give each release on one domain a different cookie name and path. Releases with the same cookie name and path replace the sessions of each other. A change to these values restarts the OAuth2 Proxy containers. Users must sign in again. |
| iam.oauthProxy.cookie.name | string | `"retagentmgr_oauth2_proxy"` | Name of the session cookie (OAuth2 Proxy `cookie_name`) |
| iam.oauthProxy.cookie.path | string | `"/"` | Path of the session cookie (OAuth2 Proxy `cookie_path`). Use a path that contains the UI, API, and PostgREST paths of the release. |
| iam.oauthProxy.extraJwtIssuers | list | `[]` | Additional trusted JWT issuers for bearer-token auth (OAuth2 Proxy's `extra_jwt_issuers`) |
| iam.oauthProxy.resources | object | `{"limits":{"cpu":"50m","memory":"32Mi"},"requests":{"cpu":"25m","memory":"16Mi"}}` | The resources to allocate for the OAuth2 Proxy container |
| iam.oauthProxy.resources.limits | object | `{"cpu":"50m","memory":"32Mi"}` | Resource limits for the OAuth2 Proxy container |
| iam.oauthProxy.resources.limits.cpu | string | `"50m"` | CPU limit |
| iam.oauthProxy.resources.limits.memory | string | `"32Mi"` | Memory limit |
| iam.oauthProxy.resources.requests | object | `{"cpu":"25m","memory":"16Mi"}` | Resource requests for the OAuth2 Proxy container |
| iam.oauthProxy.resources.requests.cpu | string | `"25m"` | CPU request |
| iam.oauthProxy.resources.requests.memory | string | `"16Mi"` | Memory request |
| iam.oauthProxy.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the OAuth2 Proxy application container |
| iam.oauthProxy.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| iam.oauthProxy.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the OAuth2 Proxy container |
| iam.oauthProxy.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| iam.oauthProxy.securityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| iam.oauthProxy.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user |
| iam.oauthProxy.securityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| iam.oauthProxy.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the OAuth2 Proxy container |
| iam.oauthProxy.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"oauth2-proxy"}` | OAuth2 Proxy service account configuration |
| iam.oauthProxy.serviceAccount.annotations | object | `{}` | Annotations to add to the OAuth2 Proxy service account |
| iam.oauthProxy.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials for OAuth2 Proxy |
| iam.oauthProxy.serviceAccount.create | bool | `true` | Specifies whether a service account should be created for OAuth2 Proxy |
| iam.oauthProxy.serviceAccount.name | string | `"oauth2-proxy"` | The name of the service account to use for OAuth2 Proxy |
| iam.oauthProxy.volumeMounts | list | `[]` | Additional volumeMounts on the OAuth2 Proxy Deployment definition |
| iam.oauthProxy.volumes | list | `[]` | Additional volumes on the OAuth2 Proxy Deployment definition |
| images.agent | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-agent"},"tag":"1.22.4-20261209.1796841721167"}` | Container image configuration for RAM agents |
| images.agent.pullPolicy | string | `"IfNotPresent"` | Image pull policy for agent container |
| images.agent.repo.base | string | `"cr.sas.com"` | Container registry base URL for agent |
| images.agent.repo.path | string | `"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-agent"` | Container image path/name for agent |
| images.agent.tag | string | `"1.22.4-20261209.1796841721167"` | Container image tag for agent |
| images.api | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager"},"tag":"1.24.9-20261209.1796841812664"}` | Container image configuration for the RAM API |
| images.api.pullPolicy | string | `"IfNotPresent"` | Image pull policy for API container |
| images.api.repo.base | string | `"cr.sas.com"` | SAS container registry |
| images.api.repo.path | string | `"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager"` | SAS API image |
| images.api.tag | string | `"1.24.9-20261209.1796841812664"` | Image tag (defaults to chart appVersion) |
| images.embedding | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"ghcr.io","path":"huggingface/text-embeddings-inference"},"tag":"cpu-1.8.3"}` | Container image configuration for embedding model inference |
| images.embedding.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| images.embedding.repo.base | string | `"ghcr.io"` | Container registry base URL for embedding model inference |
| images.embedding.repo.path | string | `"huggingface/text-embeddings-inference"` | Container image path/name for embedding model inference |
| images.embedding.tag | string | `"cpu-1.8.3"` | Container image tag for embedding model inference with CPU |
| images.eval | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-evaluation"},"tag":"1.19.4-20261210.1796918661769"}` | Container image configuration for evaluations |
| images.eval.pullPolicy | string | `"IfNotPresent"` | Image pull policy for eval container |
| images.eval.repo.base | string | `"cr.sas.com"` | Container registry base URL for evaluation service |
| images.eval.repo.path | string | `"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-evaluation"` | Container image path/name for evaluation service |
| images.eval.tag | string | `"1.19.4-20261210.1796918661769"` | Container image tag for evaluation service |
| images.goose | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-db-migration"},"tag":"1.19.2-20261209.1796832334396"}` | Goose migration tool container image configuration |
| images.goose.pullPolicy | string | `"IfNotPresent"` | Image pull policy for Goose container |
| images.goose.repo.base | string | `"cr.sas.com"` | Container registry base URL for Goose |
| images.goose.repo.path | string | `"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-db-migration"` | Container image path/name for Goose |
| images.goose.tag | string | `"1.19.2-20261209.1796832334396"` | Goose container image tag |
| images.imagePullSecrets | list | `[]` | Global image pull secrets for accessing private container registries Applied to all sub-charts that reference private registries |
| images.keycloak | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"quay.io","path":"keycloak/keycloak"},"tag":"26.7.3"}` | Container image configuration for Keycloak |
| images.keycloak.pullPolicy | string | `"IfNotPresent"` | Image pull policy for Keycloak container |
| images.keycloak.repo | object | `{"base":"quay.io","path":"keycloak/keycloak"}` | Container image configuration for Keycloak |
| images.keycloak.repo.base | string | `"quay.io"` | Container registry base URL for Keycloak |
| images.keycloak.repo.path | string | `"keycloak/keycloak"` | Container image path/name for Keycloak |
| images.keycloak.tag | string | `"26.7.3"` | Keycloak container image tag |
| images.kubectl | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"docker.io","path":"alpine/k8s"},"tag":"1.35.0"}` | kubectl container image configuration (used for Kubernetes operations) |
| images.kubectl.pullPolicy | string | `"IfNotPresent"` | Image pull policy for kubectl container |
| images.kubectl.repo | object | `{"base":"docker.io","path":"alpine/k8s"}` | Container image configuration for kubectl |
| images.kubectl.repo.base | string | `"docker.io"` | Container registry base URL for kubectl image |
| images.kubectl.repo.path | string | `"alpine/k8s"` | Container image path/name for kubectl |
| images.kubectl.tag | string | `"1.35.0"` | kubectl container image tag |
| images.mcpToolbox | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"us-central1-docker.pkg.dev","path":"database-toolbox/toolbox/toolbox"},"tag":"1.10.0"}` | Container image configuration for PSQL Toolbox MCP Server |
| images.mcpToolbox.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| images.mcpToolbox.repo.base | string | `"us-central1-docker.pkg.dev"` | Container registry base URL for embedding model inference |
| images.mcpToolbox.repo.path | string | `"database-toolbox/toolbox/toolbox"` | Container image path/name for embedding model inference |
| images.mcpToolbox.tag | string | `"1.10.0"` | Container image tag for embedding model inference with CPU |
| images.oauthProxy | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"quay.io","path":"oauth2-proxy/oauth2-proxy"},"tag":"v7.15.4"}` | Container image configuration for OAuth2 Proxy |
| images.oauthProxy.pullPolicy | string | `"IfNotPresent"` | Image pull policy for OAuth2 Proxy container |
| images.oauthProxy.repo.base | string | `"quay.io"` | Container registry base URL for OAuth2 Proxy |
| images.oauthProxy.repo.path | string | `"oauth2-proxy/oauth2-proxy"` | Container image path/name for OAuth2 Proxy |
| images.oauthProxy.tag | string | `"v7.15.4"` | OAuth2 Proxy container image tag |
| images.postgres | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"docker.io","path":"postgres"},"tag":"17-alpine"}` | PostgreSQL database container image configuration |
| images.postgres.pullPolicy | string | `"IfNotPresent"` | Image pull policy for PostgreSQL container |
| images.postgres.repo | object | `{"base":"docker.io","path":"postgres"}` | Container image configuration for Postgres |
| images.postgres.repo.base | string | `"docker.io"` | Container registry base URL for PostgreSQL |
| images.postgres.repo.path | string | `"postgres"` | Container image path/name for PostgreSQL |
| images.postgres.tag | string | `"17-alpine"` | PostgreSQL container image tag |
| images.postgrest | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"docker.io","path":"postgrest/postgrest"},"tag":"v16.2"}` | PostgREST main container image configuration |
| images.postgrest.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| images.postgrest.repo.base | string | `"docker.io"` | PostgREST registry |
| images.postgrest.repo.path | string | `"postgrest/postgrest"` | Official PostgREST image |
| images.postgrest.tag | string | `"v16.2"` | Image tag (defaults to chart appVersion) |
| images.repo | object | `{"base":null}` | Image repository details (useful for private registries) |
| images.repo.base | string | `nil` | Base container registry URL (used when mirrorring images) |
| images.theme | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-iot-keycloak-theme"},"tag":"1.4.6-20261210.1796902402931"}` | Custom theme container image configuration |
| images.theme.pullPolicy | string | `"IfNotPresent"` | Image pull policy for theme container |
| images.theme.repo | object | `{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-iot-keycloak-theme"}` | Container image configuration for the SAS Keycloak theme |
| images.theme.repo.base | string | `"cr.sas.com"` | Container registry base URL for theme |
| images.theme.repo.path | string | `"viya-4-x64_oci_linux_2-docker/sas-iot-keycloak-theme"` | Container image path/name for theme |
| images.theme.tag | string | `"1.4.6-20261210.1796902402931"` | Theme container image tag |
| images.ui | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-app"},"tag":"1.17.6-20261209.1796841977062"}` | Container image configuration for UI |
| images.ui.pullPolicy | string | `"IfNotPresent"` | Image pull policy for UI container |
| images.ui.repo.base | string | `"cr.sas.com"` | Container registry base URL |
| images.ui.repo.path | string | `"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-app"` | Container image path/name |
| images.ui.tag | string | `"1.17.6-20261209.1796841977062"` | Container image tag |
| images.vectorizationHub | object | `{"pullPolicy":"IfNotPresent","repo":{"base":"cr.sas.com","path":"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-vectorization-hub"},"tag":"1.19.12-20261209.1796856974543"}` | Container image configuration for vectorization hub |
| images.vectorizationHub.pullPolicy | string | `"IfNotPresent"` | Image pull policy for vectorization hub container |
| images.vectorizationHub.repo.base | string | `"cr.sas.com"` | Container registry base URL for vectorization hub |
| images.vectorizationHub.repo.path | string | `"viya-4-x64_oci_linux_2-docker/sas-retrieval-agent-manager-vectorization-hub"` | Container image path/name for vectorization hub |
| images.vectorizationHub.tag | string | `"1.19.12-20261209.1796856974543"` | Container image tag for vectorization hub |
| ingress | object | `{"annotations":{},"api":{"annotations":{},"paths":["/SASRetrievalAgentManager/api"]},"className":null,"classType":null,"contour":{"addons":[],"extraRoutes":[],"hub":{"name":null},"includes":[],"redirectBarePrefix":true,"redirectStatusCode":302,"root":{"name":null},"timeoutPolicy":{}},"domain":null,"enableRootIngress":true,"enabled":true,"gateway":{"annotations":{},"className":null,"create":false,"extraRules":[],"httpListenerName":null,"httpPort":80,"httpsListenerName":null,"httpsPort":443,"httpsRedirect":true,"infrastructure":{},"listeners":[],"name":null,"namespace":null,"parentRefs":[],"referenceGrant":{"enabled":true,"name":null},"sectionName":null,"timeouts":{}},"keycloak":{"paths":["/SASRetrievalAgentManager/auth","/SASRetrievalAgentManager/auth/realms","/SASRetrievalAgentManager/auth/resources"]},"keycloakAdmin":{"paths":["/SASRetrievalAgentManager/auth/admin"]},"oauthProxy":{"logoutPaths":["/SASRetrievalAgentManager/logout"],"paths":["/SASRetrievalAgentManager/oauth2"]},"postgrest":{"annotations":{},"paths":["/SASRetrievalAgentManager/postgrest","/SASRetrievalAgentManager/postgrest/monitoring"]},"tls":{"caCertificate":"","certManager":{"dnsNames":[],"duration":null,"enabled":false,"issuerRef":{"kind":"ClusterIssuer","name":""},"renewBefore":null},"certificate":"","enabled":true,"insecureEdgeTerminationPolicy":"","key":"","secretName":"","termination":""},"ui":{"annotations":{},"paths":["/SASRetrievalAgentManager"]}}` | Ingress configuration for all services |
| ingress.annotations | object | `{}` | Annotations applied to all ingress resources Default nginx annotations are defined in templates/ingress/_nginx.tpl Add annotations here to override defaults or add new ones |
| ingress.api | object | `{"annotations":{},"paths":["/SASRetrievalAgentManager/api"]}` | API ingress configuration Default annotations defined in templates/ingress/_nginx.tpl (nginx.default.annotations.api) |
| ingress.api.annotations | object | `{}` | Additional annotations for the API ingress (override or extend defaults) |
| ingress.api.paths | list | `["/SASRetrievalAgentManager/api"]` | API ingress paths configuration |
| ingress.className | string | `nil` | Ingress controller class name If not set, defaults are used based on classType For `classType: gateway` this is the GatewayClass of a Gateway this chart creates; `ingress.gateway.className` takes precedence. It is never placed on an HTTPRoute. |
| ingress.classType | string | `nil` | Ingress controller class type (nginx, route, contour, gateway, or null) `gateway` publishes Gateway API HTTPRoutes, and a Gateway of its own when `enableRootIngress` is true. It must be set explicitly; it is never inferred from `className`. |
| ingress.contour | object | `{"addons":[],"extraRoutes":[],"hub":{"name":null},"includes":[],"redirectBarePrefix":true,"redirectStatusCode":302,"root":{"name":null},"timeoutPolicy":{}}` | Contour-specific settings. Only read when the resolved ingress class type is `contour`. Under Contour this chart publishes a root HTTPProxy that owns the FQDN plus one child per component, rather than a single combined object, so the hostname stays open to charts shipped outside this one. |
| ingress.contour.addons | list | `[]` | Add-ons published under a path prefix this release assigns, for children that cannot carry an absolute prefix themselves -- a stock upstream chart that only knows how to serve `/`. The include carries `conditions: [{prefix}]` and Contour concatenates it with the child's own, so a child matching `/` is served at `<prefix>/`. The child must set no virtualhost (it inherits this hostname and its certificate) and MUST set `ingressClassName`, or Contour ignores it silently -- the child sits at `NotReconciled` while the parent reports `IncludeNotFound`, pointing the error at the wrong object. Attaches to the root when this release owns it, and to the hub when a foreign root does, so it is one values change in either mode. The render fails rather than publishing a path map that cannot work: a prefix of `/`, a prefix this release already serves, or two add-ons on one prefix. Example:   - name: litellm     namespace: litellm     prefix: /litellm |
| ingress.contour.extraRoutes | list | `[]` | Extra routes appended to whichever object carries this release's delegations -- the root when it owns the hostname, the hub otherwise. An escape hatch for a route that belongs to the hostname rather than to any component. Written through verbatim, so it is on you to keep it valid. |
| ingress.contour.hub | object | `{"name":null}` | The delegation hub: a single child that names this release's components and its add-ons, so the root owning the FQDN adopts ONE entry rather than one per component. Published automatically when `enableRootIngress` is false, and not at all when it is true -- a root this release owns names its children directly, so the indirection would be inert. There is no switch because there is no combination of the two where a choice is useful. Nothing about the routing changes; what changes is that a later add-on is attached here instead of in the other release's manifests. That matters because a root owned by SAS Viya is applied from Viya's own deployment, so adding to it means a kustomize patch and a redeploy -- a runtime `kubectl patch` is replaced by the next apply. |
| ingress.contour.hub.name | string | `nil` | Name of the hub HTTPProxy. Defaults to `<fullname>-hub`. Set this to adopt a hub already named in the other release's root. |
| ingress.contour.includes | list | `[]` | Additional child HTTPProxies to delegate from this release's root, for add-ons that must answer on the same hostname. Each entry needs a `name`, plus a `namespace` when the child lives outside the release namespace. The child must set no virtualhost of its own, and must carry the full path prefix it serves, because these includes add no conditions. This is the same contract this release's own children use, and the one SAS's monitoring stack uses to publish Grafana under Viya's root. Prefer it when you control the child. Use `addons` below when you do not. Example:   - name: litellm     namespace: litellm |
| ingress.contour.redirectBarePrefix | bool | `true` | Redirect each add-on's BARE prefix to its slashed form. Default for the `addons` list; override per entry with `redirectBarePrefix`. The concatenated prefix always carries a trailing slash, so `/litellm` matches nothing in the child and would fall through to this release's `/` catch-all -- landing the visitor in RAM rather than on a 404. This is the redirect a web server does for a directory. Turn it off only for a child that answers the bare form itself and redirects the slashed form back to it: the two would otherwise bounce off each other until the browser gives up. Entries in `includes` never need it -- they carry their own full prefix. |
| ingress.contour.redirectStatusCode | int | `302` | Status code for those redirects. 302 stays recoverable; 301 is cached by the browser and outlives the config that produced it. Contour accepts 301, 302, 303, 307 and 308. |
| ingress.contour.root | object | `{"name":null}` | Overrides for the root HTTPProxy, which is created only when `enableRootIngress` is true. |
| ingress.contour.root.name | string | `nil` | Name of the root HTTPProxy. Defaults to `<fullname>-ingress`. Set this to adopt an existing root created under a different name. |
| ingress.contour.timeoutPolicy | object | `{}` | Contour timeoutPolicy applied to the API child's routes. Agent and evaluation calls can outlive Envoy's 15s default, which surfaces as a 504 mid-request. Example: {response: 300s} |
| ingress.domain | string | `nil` | Default domain/host for ingress resources If not set, each chart uses its own host configuration |
| ingress.enableRootIngress | bool | `true` | Whether RAM owns the root of the hostname. When true the chart answers at `/` (for Contour it creates the root HTTPProxy that owns the FQDN and the certificate; for nginx it sets the app-root annotation). Set it false when another release already owns the hostname -- on a cluster running SAS Viya that is `sas-httpproxy-root`. RAM then publishes only its child HTTPProxies, and that root must include them; `helm install` prints the exact fragment to add. |
| ingress.enabled | bool | `true` | Enable ingress resources globally |
| ingress.gateway | object | `{"annotations":{},"className":null,"create":false,"extraRules":[],"httpListenerName":null,"httpPort":80,"httpsListenerName":null,"httpsPort":443,"httpsRedirect":true,"infrastructure":{},"listeners":[],"name":null,"namespace":null,"parentRefs":[],"referenceGrant":{"enabled":true,"name":null},"sectionName":null,"timeouts":{}}` | Gateway API settings. Only read when the resolved ingress class type is `gateway`. The chart publishes one HTTPRoute per component, and a Gateway of its own when `enableRootIngress` is true. Routes attach to a Gateway whose `allowedRoutes` permits this namespace. |
| ingress.gateway.annotations | object | `{}` | Annotations for a Gateway this chart creates, for example `service.beta.kubernetes.io/azure-dns-label-name`. Applied only if the controller propagates Gateway annotations. |
| ingress.gateway.className | string | `nil` | GatewayClass for a Gateway this chart creates. Falls back to `ingress.className`. Required when `create` is true; an unknown class leaves a Gateway that no controller reconciles. Ignored when attaching to an existing Gateway. |
| ingress.gateway.create | bool | `false` | Create the Gateway object, with its listeners, address and certificate. Off by default, so routes attach to an existing ingress Gateway rather than provision a second load balancer. Separate from `enableRootIngress`, which only decides whether this release serves `/`. |
| ingress.gateway.extraRules | list | `[]` | Extra rules prepended to the hostname route, alongside the `/` redirect. Written through verbatim. |
| ingress.gateway.httpListenerName | string | `nil` | Name of the existing Gateway's plain-HTTP listener. Required to publish the HTTP-to-HTTPS redirect when attaching to a Gateway this chart did not create: an unpinned redirect route also attaches to the HTTPS listener and redirects HTTPS to itself. |
| ingress.gateway.httpPort | int | `80` | Port of the generated HTTP listener. |
| ingress.gateway.httpsListenerName | string | `nil` | Name of the existing Gateway's HTTPS listener. Pins the bare-host redirect to that listener so it cannot answer on plain HTTP. |
| ingress.gateway.httpsPort | int | `443` | Port of the generated HTTPS listener. Only used when TLS is enabled. |
| ingress.gateway.httpsRedirect | bool | `true` | Publish an HTTPRoute redirecting the HTTP listener to HTTPS. Only applies when this release owns the Gateway and TLS is enabled. The HTTP listener is still created, so plain-HTTP clients get a redirect rather than a refused connection. |
| ingress.gateway.infrastructure | object | `{}` | `spec.infrastructure` of a Gateway this chart creates: labels and annotations the controller puts on the Service and Deployment it generates. |
| ingress.gateway.listeners | list | `[]` | Full override for the listeners of a Gateway this chart creates. When empty the chart renders an HTTP listener, plus an HTTPS listener holding `ingress.tls.secretName` when TLS is enabled. Setting this disables the HTTP-to-HTTPS redirect and the listener pinning on the hostname routes. |
| ingress.gateway.name | string | `nil` | Name of the Gateway. Created under this name when `create` is true; otherwise the existing Gateway these routes attach to. Defaults to `<fullname>-gateway`; when attaching, set it to the Gateway that serves the hostname, for example `envoy`. |
| ingress.gateway.namespace | string | `nil` | Namespace of that Gateway. Defaults to the release namespace. Always emitted on the parentRef: an omitted namespace resolves in the route's namespace and matches nothing. |
| ingress.gateway.parentRefs | list | `[]` | Full override for the `parentRefs` of every component route, written through verbatim. When empty, one reference is built from `name`/`namespace`/`sectionName`. Example:   - name: envoy     namespace: envoy-gateway-system |
| ingress.gateway.referenceGrant | object | `{"enabled":true,"name":null}` | Let a Gateway in another namespace terminate TLS with this release's certificate. Rendered when `ingress.gateway.namespace` differs from the release namespace and TLS is on, scoped to the single Secret named by `ingress.tls.secretName`. The Gateway must still name this namespace in its `certificateRefs`. |
| ingress.gateway.referenceGrant.enabled | bool | `true` | Whether to create the ReferenceGrant. |
| ingress.gateway.referenceGrant.name | string | `nil` | Name of the ReferenceGrant. Defaults to `<fullname>-gateway-tls`. |
| ingress.gateway.sectionName | string | `nil` | Listener to attach the component routes to, by name. Unset attaches to every listener whose hostname and protocol match. |
| ingress.gateway.timeouts | object | `{}` | HTTPRoute timeouts applied to the API route. Agent and evaluation calls can outlive the proxy default and return a 504 mid-request. Example: {request: 300s} |
| ingress.keycloak | object | `{"paths":["/SASRetrievalAgentManager/auth","/SASRetrievalAgentManager/auth/realms","/SASRetrievalAgentManager/auth/resources"]}` | Keycloak public ingress configuration |
| ingress.keycloak.paths | list | `["/SASRetrievalAgentManager/auth","/SASRetrievalAgentManager/auth/realms","/SASRetrievalAgentManager/auth/resources"]` | Keycloak public paths configuration |
| ingress.keycloakAdmin | object | `{"paths":["/SASRetrievalAgentManager/auth/admin"]}` | Keycloak admin ingress configuration |
| ingress.keycloakAdmin.paths | list | `["/SASRetrievalAgentManager/auth/admin"]` | Keycloak admin paths configuration |
| ingress.oauthProxy | object | `{"logoutPaths":["/SASRetrievalAgentManager/logout"],"paths":["/SASRetrievalAgentManager/oauth2"]}` | OAuth2 Proxy ingress configuration |
| ingress.oauthProxy.logoutPaths | list | `["/SASRetrievalAgentManager/logout"]` | OAuth2 logout paths |
| ingress.oauthProxy.paths | list | `["/SASRetrievalAgentManager/oauth2"]` | OAuth2 authentication paths |
| ingress.postgrest | object | `{"annotations":{},"paths":["/SASRetrievalAgentManager/postgrest","/SASRetrievalAgentManager/postgrest/monitoring"]}` | PostgREST ingress configuration Default annotations defined in templates/ingress/_nginx.tpl (nginx.default.annotations.postgrest) |
| ingress.postgrest.annotations | object | `{}` | Additional annotations for the PostgREST ingress (override or extend defaults) |
| ingress.postgrest.paths | list | `["/SASRetrievalAgentManager/postgrest","/SASRetrievalAgentManager/postgrest/monitoring"]` | PostgREST paths configuration |
| ingress.tls.caCertificate | string | `""` | PEM-encoded CA certificate content, paired with `certificate` |
| ingress.tls.certManager | object | `{"dnsNames":[],"duration":null,"enabled":false,"issuerRef":{"kind":"ClusterIssuer","name":""},"renewBefore":null}` | Manage the TLS certificate through cert-manager instead of supplying it directly For nginx/contour, the chart creates a cert-manager `Certificate` issuing into `secretName`. For OpenShift Routes, the chart instead adds cert-manager.io/* annotations and relies on the openshift-routes controller (github.com/cert-manager/openshift-routes) being installed to patch the Route. IMPORTANT: For OpenShift Routes, you MUST have cert-manager/openshift-routes installed in your cluster. It is NOT included with the standard cert-manager or Red Hat's cert-manager Operator. Install it with: `helm install openshift-routes -n cert-manager oci://ghcr.io/cert-manager/charts/openshift-routes` Routes without the openshift-routes controller will have annotations but no certificate will be populated into spec.tls. |
| ingress.tls.certManager.dnsNames | list | `[]` | Additional DNS names for the certificate `ingress.domain` is always included |
| ingress.tls.certManager.duration | string | `nil` | Certificate validity duration (e.g. 2160h) If not set, cert-manager's default is used |
| ingress.tls.certManager.enabled | bool | `false` | When true, TLS for this chart's ingress resources is managed by cert-manager instead of `certificate`/`key`/`caCertificate`. For OpenShift Routes, requires openshift-routes controller to be installed. |
| ingress.tls.certManager.issuerRef | object | `{"kind":"ClusterIssuer","name":""}` | Reference to the cert-manager Issuer/ClusterIssuer that signs the certificate. For nginx/contour, a Certificate object is created to request certs from this Issuer. For OpenShift Routes, these values are passed as annotations to the openshift-routes controller (requires openshift-routes to be installed separately). |
| ingress.tls.certManager.issuerRef.kind | string | `"ClusterIssuer"` | Kind of issuer: Issuer or ClusterIssuer |
| ingress.tls.certManager.issuerRef.name | string | `""` | Name of the Issuer or ClusterIssuer |
| ingress.tls.certManager.renewBefore | string | `nil` | How long before expiry to renew (e.g. 360h) If not set, cert-manager's default is used |
| ingress.tls.certificate | string | `""` | PEM-encoded certificate content Used directly by the Route template, and to create `secretName` for nginx/contour, when `certManager.enabled` is false Ignored when `certManager.enabled` is true |
| ingress.tls.enabled | bool | `true` | Enable TLS/SSL termination |
| ingress.tls.insecureEdgeTerminationPolicy | string | `""` | What an OpenShift Route does with plain HTTP requests. Ignored for nginx/contour. Empty uses "Redirect". Must be "None" or absent for passthrough routes, which this chart cannot express -- another reason passthrough is unsupported here. |
| ingress.tls.key | string | `""` | PEM-encoded private key content, paired with `certificate` |
| ingress.tls.secretName | string | `""` | Name of the TLS secret For nginx/contour this is referenced directly (and created by the chart from `certificate`/`key`/`caCertificate`, or by cert-manager when `certManager.enabled`) Not used for OpenShift Routes, which have no secretName field: the certificate is either supplied inline via `certificate`/`key`/`caCertificate`, or (when `certManager.enabled`) patched onto the Route directly by the openshift-routes controller (github.com/cert-manager/openshift-routes) using the annotations below |
| ingress.tls.termination | string | `""` | OpenShift Route TLS termination. Ignored for nginx/contour. Empty uses "edge", where the router terminates TLS and talks plain HTTP to the service. "reencrypt" re-encrypts to the service and needs `destinationCACertificate`, which this chart does not render; "passthrough" hands the connection to the pod untouched and is incompatible with the path-based routing the chart emits. |
| ingress.ui | object | `{"annotations":{},"paths":["/SASRetrievalAgentManager"]}` | UI ingress configuration Default annotations defined in templates/ingress/_nginx.tpl (nginx.default.annotations.ui) |
| ingress.ui.annotations | object | `{}` | Additional annotations for the UI ingress (override or extend defaults) |
| ingress.ui.paths | list | `["/SASRetrievalAgentManager"]` | UI ingress paths configuration |
| integrations | object | `{"istio":{"enabled":false,"waypoint":{"name":"waypoint","waypointFor":"all"}},"kueue":{"apiVersion":"kueue.x-k8s.io/v1beta2","clusterQueueName":"","config":{"cpuQuota":"32","memoryQuota":"128Gi","nvidiaGpuQuota":0,"podQuota":6},"createClusterObjects":null,"enabled":true,"localQueueName":"","resourceFlavorName":""},"linkerd":{"enabled":true},"trustedCerts":{"enabled":false,"name":"trusted-certs-bundle","type":"configMap"},"viya":{"enabled":false,"namespace":"","sso":{"acceptViyaTokens":true,"adminGroup":"","adminSecret":"","clientId":"ram-client","clientSecret":"","configureSASLogon":true,"displayName":"SAS Viya","enabled":false,"existingClientSecret":"","idpAlias":"viya-oidc","idpHint":true,"issuerURI":"","registerClient":true,"tokenAudience":"openid","tokenExchange":true,"userGroup":"User"},"tls":{"caBundleConfigMap":"","caBundleKey":"ca.crt","insecureSkipVerify":false},"url":""}}` | Integrations with external services |
| integrations.istio | object | `{"enabled":false,"waypoint":{"name":"waypoint","waypointFor":"all"}}` | Istio ambient mesh integration. Deploys a waypoint proxy (L7 Envoy) into the release namespace so that X-Forwarded-For is populated with the real source pod IP for all HTTP traffic. |
| integrations.istio.enabled | bool | `false` | Enable Istio waypoint proxy and namespace enrollment |
| integrations.istio.waypoint | object | `{"name":"waypoint","waypointFor":"all"}` | Waypoint proxy configuration |
| integrations.istio.waypoint.name | string | `"waypoint"` | Name of the Gateway (waypoint) resource |
| integrations.istio.waypoint.waypointFor | string | `"all"` | Traffic types handled by the waypoint. "all" processes both east-west service traffic and ingress workload traffic. "service" handles east-west service traffic only. "workload" handles ingress workload traffic only. |
| integrations.kueue | object | `{"apiVersion":"kueue.x-k8s.io/v1beta2","clusterQueueName":"","config":{"cpuQuota":"32","memoryQuota":"128Gi","nvidiaGpuQuota":0,"podQuota":6},"createClusterObjects":null,"enabled":true,"localQueueName":"","resourceFlavorName":""}` | Kueue configuration for job scheduling and resource management |
| integrations.kueue.apiVersion | string | `"kueue.x-k8s.io/v1beta2"` | API version for the Kueue objects. Upstream Kueue served v1beta1 until 0.15 and v1beta2 from 0.15; the OpenShift Kueue Operator lags upstream. Check with: kubectl api-resources --api-group=kueue.x-k8s.io |
| integrations.kueue.clusterQueueName | string | `""` | Name of the ClusterQueue (cluster-scoped) the LocalQueue draws from. Empty uses "cluster-queue". An externally created ClusterQueue must select this release's namespace, or nothing will ever be admitted. |
| integrations.kueue.config | object | `{"cpuQuota":"32","memoryQuota":"128Gi","nvidiaGpuQuota":0,"podQuota":6}` | Kueue configuration |
| integrations.kueue.config.cpuQuota | string | `"32"` | Kueue CPU quota |
| integrations.kueue.config.memoryQuota | string | `"128Gi"` | Kueue memory quota |
| integrations.kueue.config.nvidiaGpuQuota | int | `0` | Kueue gpu quota |
| integrations.kueue.config.podQuota | int | `6` | Kueue pod quota |
| integrations.kueue.createClusterObjects | string | `nil` | Create the CLUSTER-SCOPED Kueue objects (ResourceFlavor, ClusterQueue). null (default) follows `enabled`. Set to false on clusters where application installers may not create cluster-scoped objects: an administrator applies them out of band (see examples/openshift/kueue-queues.yaml) and this release creates only the namespaced LocalQueue that binds its namespace to them. |
| integrations.kueue.enabled | bool | `true` | Kueue enablement flag. When false, no Kueue objects are created at all and the API server's spawned workloads are admitted by whatever default the cluster provides. |
| integrations.kueue.localQueueName | string | `""` | Name of the LocalQueue (namespaced). Empty uses "genai-queue". WARNING: the API image labels the workloads it spawns with this name. Changing it without a matching change in the image leaves those workloads permanently Pending. |
| integrations.kueue.resourceFlavorName | string | `""` | Name of the ResourceFlavor (cluster-scoped). Empty uses "retrieval-agent-manager". |
| integrations.linkerd | object | `{"enabled":true}` | Linkerd service mesh configuration |
| integrations.linkerd.enabled | bool | `true` | Add the Linkerd injection annotation to all chart pods. |
| integrations.trustedCerts | object | `{"enabled":false,"name":"trusted-certs-bundle","type":"configMap"}` | Trusted certificate configuration for secure communication with external services |
| integrations.trustedCerts.name | string | `"trusted-certs-bundle"` | Name of the ConfigMap or Secret containing trusted certificates (if enabled) |
| integrations.trustedCerts.type | string | `"configMap"` | Type of Kubernetes resource used to store trusted certificates Be aware that when managing these with trust-manager, it requires some explicit configuration to work with the operator. Refer to the documentation for more details: https://cert-manager.io/docs/trust/trust-manager/installation/#enable-secret-targets |
| integrations.viya | object | `{"enabled":false,"namespace":"","sso":{"acceptViyaTokens":true,"adminGroup":"","adminSecret":"","clientId":"ram-client","clientSecret":"","configureSASLogon":true,"displayName":"SAS Viya","enabled":false,"existingClientSecret":"","idpAlias":"viya-oidc","idpHint":true,"issuerURI":"","registerClient":true,"tokenAudience":"openid","tokenExchange":true,"userGroup":"User"},"tls":{"caBundleConfigMap":"","caBundleKey":"ca.crt","insecureSkipVerify":false},"url":""}` | Viya configuration for when deploying in parallel |
| integrations.viya.enabled | bool | `false` | Wether or not viya is enabled on the cluster |
| integrations.viya.namespace | string | `""` | Kubernetes namespace Viya is deployed in, when it shares this cluster. Setting it lets the chart restart `sas-logon-app` after changing its issuer URI, which is the only way that change takes effect. The chart then creates a Role and RoleBinding in that namespace. Leave empty if Viya is in another cluster or you prefer to restart it yourself; the install will tell you when a restart is outstanding. |
| integrations.viya.sso | object | `{"acceptViyaTokens":true,"adminGroup":"","adminSecret":"","clientId":"ram-client","clientSecret":"","configureSASLogon":true,"displayName":"SAS Viya","enabled":false,"existingClientSecret":"","idpAlias":"viya-oidc","idpHint":true,"issuerURI":"","registerClient":true,"tokenAudience":"openid","tokenExchange":true,"userGroup":"User"}` | Single sign-on through Viya's SASLogon. When enabled the chart configures RAM's Keycloak to federate logins to Viya, so users sign in with their Viya credentials and RAM can retrieve their Viya token to run compute on their behalf. Requires `integrations.viya.enabled` and `ingress.enabled`. |
| integrations.viya.sso.acceptViyaTokens | bool | `true` | Trust raw Viya bearer tokens at oauth2-proxy by adding the Viya issuer to `extra_jwt_issuers`. Needed only for callers that hit RAM's API directly with a Viya token instead of through a browser session, such as a SAS Studio or Job Execution process. The entry is appended to `iam.oauthProxy.extraJwtIssuers` rather than written separately -- oauth2-proxy reads one `extra_jwt_issuers` key, so two writers would mean one issuer silently losing. Listing the Viya issuer there yourself takes precedence over this. |
| integrations.viya.sso.adminGroup | string | `""` | Keycloak group to place every federated Viya user in ON TOP OF `userGroup`. Empty by default, and that default is a security boundary rather than a preference. The mapper is a hardcoded-group mapper: it has no condition, so whoever it names is granted to everyone who can sign in to Viya. This chart's `Admin` group carries Keycloak's `realm-management` roles (`manage-users`, `view-users`, `view-events` -- see `templates/iam/keycloak/realm-secret.yaml`), so setting this to `Admin` hands Keycloak user administration to every Viya user. Nothing in RAM needs it: the Admin/User distinction is enforced by the RAM API against Viya's live `SASAdministrators` membership, not by this mapper. Set it only if you genuinely want that blanket grant. Clearing it on upgrade removes the mapper, revoking the grant. |
| integrations.viya.sso.adminSecret | string | `""` | Name of an existing Secret holding Viya administrator credentials under the keys `username` and `password`. Required unless both `registerClient` and `configureSASLogon` are false, because every change the chart makes on the Viya side authenticates with it. Create one with: `kubectl create secret generic viya-admin --from-literal=username=... --from-literal=password=...` |
| integrations.viya.sso.clientId | string | `"ram-client"` | OAuth client ID registered in Viya SASLogon and used by Keycloak's identity provider to federate logins |
| integrations.viya.sso.clientSecret | string | `""` | OAuth client secret for `clientId`. Leave empty to generate one and persist it in a chart-managed Secret; the generated value is reused on upgrade. The same secret must be registered on the Viya SASLogon client. |
| integrations.viya.sso.configureSASLogon | bool | `true` | Set `issuer.uri` on SASLogon's `sas.logon.jwt` configuration so Viya stamps a dialable issuer on its tokens. On by default because token verification cannot work without it. The change only takes effect once `sas-logon-app` restarts -- set `integrations.viya.namespace` to let the chart do that too. Requires `adminSecret`. |
| integrations.viya.sso.displayName | string | `"SAS Viya"` | Display name shown on the Keycloak login page for the Viya provider |
| integrations.viya.sso.enabled | bool | `false` | Enable Viya SSO configuration of the Keycloak realm |
| integrations.viya.sso.existingClientSecret | string | `""` | Name of an existing Secret holding the Viya client secret under the key `client-secret`. Takes precedence over `clientSecret`. |
| integrations.viya.sso.idpAlias | string | `"viya-oidc"` | Alias of the Viya identity provider entry created in Keycloak |
| integrations.viya.sso.idpHint | bool | `true` | Send users straight to Viya's SASLogon by pinning `kc_idp_hint` on oauth2-proxy's `login_url`, instead of stopping at Keycloak's provider chooser. On by default: once SSO is enabled, federation is the only way in, so the chooser offers a choice the user does not have. This must be rendered by the chart rather than patched onto the live ConfigMap afterwards -- Helm owns the whole `oauth2-proxy.cfg` key, so an in-place edit is discarded by the next `helm upgrade`. Turn it off if local Keycloak accounts still need to reach the login form. |
| integrations.viya.sso.issuerURI | string | `""` | Issuer URI to configure on SASLogon's `sas.logon.jwt` definition. Defaults to `{integrations.viya.url}/SASLogon`. SASLogon ships with no external issuer and emits `http://localhost/SASLogon/oauth/token` until one is set, which no token verifier can dial. With `configureSASLogon` enabled the chart sets this value for you; otherwise it must already match what an administrator configured. |
| integrations.viya.sso.registerClient | bool | `true` | Register (or update) the OAuth client in Viya SASLogon. Without this client Keycloak has nothing to federate to and login cannot work, so it is on by default; turn it off only if the client is managed elsewhere. Requires `adminSecret`. |
| integrations.viya.sso.tokenAudience | string | `"openid"` | Audience oauth2-proxy requires in the `aud` claim of a Viya token, paired with the issuer as `<issuer>=<audience>`. A token fetched with `scope=openid` carries `openid`, which is what the SAS Studio flow in the deployment repo's connection scripts does, so that is the default. Set it to the OAuth client ID -- `sas.cli` for those scripts -- if your callers request a different scope, or verification will reject tokens that are otherwise valid. |
| integrations.viya.sso.tokenExchange | bool | `true` | Authorize the RAM application client to exchange a Keycloak session for a fresh Viya token via Keycloak's token-exchange endpoint. Without this, RAM can only read the stale copy captured at login, which Viya never refreshes. Requires the `token-exchange` and `admin-fine-grained-authz:v1` Keycloak server features. |
| integrations.viya.sso.userGroup | string | `"User"` | Keycloak group every federated Viya user is placed in. This one is unconditional by design -- it carries only the application's own user role, and it is what lets a Viya user reach RAM at all. Set to empty to create no group mapper at all. |
| integrations.viya.tls | object | `{"caBundleConfigMap":"","caBundleKey":"ca.crt","insecureSkipVerify":false}` | How the SSO job verifies Viya's TLS certificate. It authenticates to Viya as an administrator and registers an OAuth client, so this connection carries the admin password from `sso.adminSecret`, a bearer token, and the OAuth client secret -- not just the public discovery document. Verification is therefore on, and a deployment using a private CA should supply the bundle rather than turn it off. |
| integrations.viya.tls.caBundleConfigMap | string | `""` | Name of a ConfigMap holding the CA bundle that signed Viya's certificate, for a deployment whose CA this cluster does not already trust. Mounted into the job and passed to curl as `--cacert`. Create one with: `kubectl create configmap viya-ca --from-file=ca.crt=/path/to/ca.crt` |
| integrations.viya.tls.caBundleKey | string | `"ca.crt"` | Key within `caBundleConfigMap` holding the PEM bundle. |
| integrations.viya.tls.insecureSkipVerify | bool | `false` | Skip certificate verification when talking to Viya. Accepts an impersonated Viya, which can capture the administrator password and the OAuth client secret, or substitute the discovery document to point RAM at an attacker's endpoints. Use `caBundleConfigMap` instead; this is a last resort for a throwaway environment. |
| integrations.viya.url | string | `""` | Base URL of the SAS Viya deployment (for example `https://viya.example.com`). Required when `integrations.viya.sso.enabled` is true: the chart reads Viya's OIDC discovery document from `{url}/SASLogon/.well-known/openid-configuration` to configure the Keycloak identity provider. |
| name | string | `"retrieval-agent-manager"` | Override the full name of all resources created by this chart This becomes the prefix for all Kubernetes resource names |
| platform | string | `"azure"` | Platform we are deploying on. (azure, aws, kubernetes, openshift) |
| podAnnotations | object | `{}` | Annotations to be added to all pods deployed by the SAS Retrieval Agent manager chart Linkerd adds `linkerd.io/inject: "enabled"` when `integrations.linkerd.enabled` is true. Global and component annotations can override this default. |
| podLabels | object | `{"sas.com/deployment":"retrieval-agent-manager","workload.sas.com/class":"ram"}` | Labels to be added to all pods deployed by the SAS Retrieval Agent manager chart |
| security | object | `{"gpg":{"config":{"passphrase_path":"/mnt/config/gpg_passphrase","private_key_path":"/mnt/config/gpg_key"},"nameOverride":""},"scc":{"binding":"","create":null,"name":""}}` | SAS Retrieval Agent Manager Security: Security services |
| security.gpg.config.passphrase_path | string | `"/mnt/config/gpg_passphrase"` | Path to GPG passphrase secret mount |
| security.gpg.config.private_key_path | string | `"/mnt/config/gpg_key"` | Path to GPG private key secret mount |
| security.gpg.nameOverride | string | `""` | Override the base name used for GPG resource naming. Must match --name-override passed to bootstrap-gpg.sh. Default produces: retrieval-agent-manager-gpg-{passphrase,private-key,public-key} |
| security.scc | object | `{"binding":"","create":null,"name":""}` | OpenShift SecurityContextConstraints. Ignored on every other platform. |
| security.scc.binding | string | `""` | How the SCC is granted to this release's ServiceAccounts. cluster   - ClusterRoleBinding. Cluster-scoped, needs cluster administrator rights. namespace - RoleBinding in the release namespace. Keeps the grant local; use when             the cluster forbids ClusterRoleBindings for application workloads. none      - The chart grants nothing; an administrator binds the SCC out of band. Empty (default) follows `platform`: cluster on openshift, none elsewhere. Empty rather than null because helm-schema drops null from a generated enum, which would make the default fail validation against this chart's own schema. |
| security.scc.create | string | `nil` | Create the SecurityContextConstraints and its backing ClusterRole. Both are CLUSTER-SCOPED, so this requires cluster administrator privileges. null (default) follows `platform`: true on openshift, false elsewhere. Set to false when an administrator applies them out of band, and pair it with `binding: namespace` so the release still grants itself the SCC from inside its own namespace. See examples/openshift/scc-namespace-scoped.yaml. |
| security.scc.name | string | `""` | Name of the SecurityContextConstraints to create and/or grant. Empty uses "<fullname>-scc". Override to point the binding at an SCC that an administrator applied under a different name. |
| storage | object | `{"application":{"pvc":{"accessModes":["ReadWriteOnce"],"existingClaim":"","name":"vhub-pv","size":"20Gi","storageClassName":null}},"customStorageClass":{"create":null,"name":""},"embedding":{"pvc":{"accessModes":["ReadWriteMany"],"existingClaim":"","name":"embedding-pv","size":"40Gi","storageClassName":null}}}` | SAS Retrieval Agent Manager Storage: Storage services |
| storage.application | object | `{"pvc":{"accessModes":["ReadWriteOnce"],"existingClaim":"","name":"vhub-pv","size":"20Gi","storageClassName":null}}` | Application data storage configuration |
| storage.application.pvc | object | `{"accessModes":["ReadWriteOnce"],"existingClaim":"","name":"vhub-pv","size":"20Gi","storageClassName":null}` | Persistent Volume Claim configuration (only used when type is 'pvc') |
| storage.application.pvc.accessModes | list | `["ReadWriteOnce"]` | Access modes for the root directory PVC |
| storage.application.pvc.existingClaim | string | `""` | Existing claim name for the root directory PVC (if not creating a new one) |
| storage.application.pvc.name | string | `"vhub-pv"` | Name for the PVC |
| storage.application.pvc.size | string | `"20Gi"` | Size for the root directory PVC |
| storage.application.pvc.storageClassName | string | `nil` | Storage class name for the root directory PVC |
| storage.customStorageClass | object | `{"create":null,"name":""}` | Custom storage class configuration |
| storage.customStorageClass.create | string | `nil` | Whether to create the custom storage class |
| storage.customStorageClass.name | string | `""` | Storage class name for all PVCs. Uses the platform default when empty. |
| storage.embedding | object | `{"pvc":{"accessModes":["ReadWriteMany"],"existingClaim":"","name":"embedding-pv","size":"40Gi","storageClassName":null}}` | Embedding storage configuration |
| storage.embedding.pvc | object | `{"accessModes":["ReadWriteMany"],"existingClaim":"","name":"embedding-pv","size":"40Gi","storageClassName":null}` | Persistent Volume Claim configuration for embedding models |
| storage.embedding.pvc.accessModes | list | `["ReadWriteMany"]` | Access modes for the embedding PVC |
| storage.embedding.pvc.existingClaim | string | `""` | Existing claim name for the embedding PVC (if not creating a new one) |
| storage.embedding.pvc.name | string | `"embedding-pv"` | Name for the PVC |
| storage.embedding.pvc.size | string | `"40Gi"` | Size for the embedding PVC |
| storage.embedding.pvc.storageClassName | string | `nil` | Storage class name for the embedding PVC |
| ui | object | `{"affinity":{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}},"autoscaling":{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80,"targetMemoryUtilizationPercentage":80},"config":{"sslVerify":false},"livenessProbe":{"failureThreshold":9,"periodSeconds":15,"successThreshold":1,"timeoutSeconds":1},"nodeSelector":{},"podAnnotations":{},"podLabels":{},"podSecurityContext":{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"readinessProbe":{"failureThreshold":9,"periodSeconds":15,"successThreshold":1,"timeoutSeconds":1},"replicaCount":2,"resources":{"limits":{"cpu":"500m","memory":"256Mi"},"requests":{"cpu":"25m","memory":"128Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}},"service":{"internalPort":8180,"port":8080,"type":"ClusterIP"},"serviceAccount":{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-app"},"tolerations":[],"volumeMounts":[],"volumes":[]}` | SAS Retrieval Agent Manager UI: Main frontend service |
| ui.affinity | object | `{"nodeAffinity":{"preferredDuringSchedulingIgnoredDuringExecution":[{"preference":{"matchExpressions":[{"key":"sas.com/deployment","operator":"In","values":["retrieval-agent-manager"]}]},"weight":1},{"preference":{"matchExpressions":[{"key":"workload.sas.com/class","operator":"In","values":["ram"]}]},"weight":2}]}}` | Map of node/pod affinities |
| ui.autoscaling | object | `{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80,"targetMemoryUtilizationPercentage":80}` | Horizontal Pod Autoscaler configuration |
| ui.autoscaling.enabled | bool | `false` | Enable horizontal pod autoscaling |
| ui.autoscaling.maxReplicas | int | `100` | Maximum number of replicas |
| ui.autoscaling.minReplicas | int | `1` | Minimum number of replicas |
| ui.autoscaling.targetCPUUtilizationPercentage | int | `80` | Target CPU utilization percentage for scaling |
| ui.autoscaling.targetMemoryUtilizationPercentage | int | `80` | Target memory utilization percentage for scaling (optional) |
| ui.config.sslVerify | bool | `false` | Whether to verify SSL certificates for backend API calls |
| ui.livenessProbe | object | `{"failureThreshold":9,"periodSeconds":15,"successThreshold":1,"timeoutSeconds":1}` | Liveness probe configuration |
| ui.livenessProbe.failureThreshold | int | `9` | Number of consecutive failures required to mark container as not ready |
| ui.livenessProbe.periodSeconds | int | `15` | How often to perform the probe |
| ui.livenessProbe.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| ui.livenessProbe.timeoutSeconds | int | `1` | Timeout for the probe |
| ui.nodeSelector | object | `{}` | Node labels for pod assignment |
| ui.podAnnotations | object | `{}` | Annotations to add to the pods |
| ui.podLabels | object | `{}` | Labels to add to the pods |
| ui.podSecurityContext | object | `{"fsGroup":10001,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the pods |
| ui.podSecurityContext.fsGroup | int | `10001` | Group ID for file system ownership |
| ui.podSecurityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| ui.podSecurityContext.runAsNonRoot | bool | `true` | Indicates that the container must be run as a non-root user |
| ui.podSecurityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| ui.podSecurityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the pod |
| ui.readinessProbe | object | `{"failureThreshold":9,"periodSeconds":15,"successThreshold":1,"timeoutSeconds":1}` | Readiness probe configuration |
| ui.readinessProbe.failureThreshold | int | `9` | Number of consecutive failures required to mark container as not ready |
| ui.readinessProbe.periodSeconds | int | `15` | How often to perform the probe |
| ui.readinessProbe.successThreshold | int | `1` | Minimum consecutive successes for the probe to be considered successful |
| ui.readinessProbe.timeoutSeconds | int | `1` | Timeout for the probe |
| ui.replicaCount | int | `2` | Number of replicas to run. Chart is not designed to scale horizontally, use at your own risk |
| ui.resources | object | `{"limits":{"cpu":"500m","memory":"256Mi"},"requests":{"cpu":"25m","memory":"128Mi"}}` | The resources to allocate for the container |
| ui.resources.limits | object | `{"cpu":"500m","memory":"256Mi"}` | Resource limits for the container |
| ui.resources.limits.cpu | string | `"500m"` | CPU limit |
| ui.resources.limits.memory | string | `"256Mi"` | Memory limit |
| ui.resources.requests | object | `{"cpu":"25m","memory":"128Mi"}` | Resource requests for the container |
| ui.resources.requests.cpu | string | `"25m"` | CPU request |
| ui.resources.requests.memory | string | `"128Mi"` | Memory request |
| ui.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"add":[],"drop":["ALL"]},"readOnlyRootFilesystem":true,"runAsGroup":10001,"runAsNonRoot":true,"runAsUser":10001,"seccompProfile":{"type":"RuntimeDefault"}}` | The security context for the application container |
| ui.securityContext.allowPrivilegeEscalation | bool | `false` | Whether a process can gain more privileges than its parent process |
| ui.securityContext.capabilities | object | `{"add":[],"drop":["ALL"]}` | Linux capabilities to add/drop for the container |
| ui.securityContext.readOnlyRootFilesystem | bool | `true` | Whether the container has a read-only root filesystem |
| ui.securityContext.runAsGroup | int | `10001` | Group ID to run the entrypoint of the container process |
| ui.securityContext.runAsNonRoot | bool | `true` | Whether the container must be run as a non-root user |
| ui.securityContext.runAsUser | int | `10001` | User ID to run the entrypoint of the container process |
| ui.securityContext.seccompProfile | object | `{"type":"RuntimeDefault"}` | Seccomp profile for the container |
| ui.service | object | `{"internalPort":8180,"port":8080,"type":"ClusterIP"}` | Kubernetes Service configuration |
| ui.service.internalPort | int | `8180` | Internal service port (bypasses OAuth2 proxy for service-to-service calls) |
| ui.service.port | int | `8080` | Kubernetes Service port (routes through OAuth2 proxy for ingress/external traffic) |
| ui.service.type | string | `"ClusterIP"` | Kubernetes Service type |
| ui.serviceAccount | object | `{"annotations":{},"automount":true,"create":true,"name":"retrieval-agent-manager-app"}` | Service account configuration |
| ui.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| ui.serviceAccount.automount | bool | `true` | Automatically mount a ServiceAccount's API credentials |
| ui.serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| ui.serviceAccount.name | string | `"retrieval-agent-manager-app"` | The name of the service account to use. Set explicitly so the name stays stable for anything that references it out of band, such as the OpenShift SCC RoleBinding. With `create: false` this must name a ServiceAccount that already exists. |
| ui.tolerations | list | `[]` | Tolerations for pod assignment |
| ui.volumeMounts | list | `[]` | Additional volumeMounts on the output Deployment definition |
| ui.volumes | list | `[]` | Additional volumes on the output Deployment definition |
| upgradeValidation | object | `{"protectedPaths":["db.init.config.application.adminRole"]}` | Helm upgrade validation configuration |
| upgradeValidation.protectedPaths | list | `["db.init.config.application.adminRole"]` | Value paths that cannot change during an upgrade |
| users | object | `{"application":{"admin":{"password":"","username":"AppAdmin"}},"database":{"admin":{"password":"","username":"azure_pg_admin"}},"embedding":{"password":"","username":"sas_ram_embedding_user"},"keycloak":{"admin":{"password":"","username":"kcAdmin"},"user":{"password":"","username":"sas_keycloak_user"}},"migration":{"password":"","username":"sas_ram_migration"},"monitoring":{"password":"","username":"sas_mon_pgrest_user"},"otel":{"password":"","username":"sas_ram_otel_user"},"postgrest":{"password":"","username":"sas_ram_pgrest_user"},"vectorStore":{"password":"","username":"sas_vector_store_user"},"vectorizationJob":{"password":"","username":"sas_ram_vectorization_user"}}` | User account configuration for all services |
| vectorizationHub | object | `{"config":{"availableHardware":{"execution_providers":["cpu","openvino"],"hide_destination_secrets":"False","hide_llm_secrets":"False","job_req_cpu":{"default":2,"max":6,"min":1},"job_req_mem":{"default":"8Gi","max":"48Gi","min":"8Gi","model_default":{"all-MiniLM-L6-v2":"16Gi","distiluse-base-multilingual-cased-v2":"16Gi","granite-embedding-278m-multilingual":"16Gi","nomic-embed-text-v2-moe":"16Gi"}},"mcp_req_cpu":{"default":0.5,"max":6,"min":0.1},"mcp_req_mem":{"default":"512Mi","max":"4Gi","min":"512Mi"},"openvino_device_type":["CPU_FP32"],"plugin_req_cpu":{"default":0.5,"max":6,"min":0.1},"plugin_req_mem":{"default":"1Gi","max":"16Gi","min":"1Gi"},"supported_ocr_languages":{"paddle":["eng","chi_tra","dan","deu","spa","fra","ita","nld","pol","por","ara"],"tesseract":["eng","chi_tra","jpn","dan","deu","spa","fra","ita","nld","pol","por","chi_sim","osd","equ","ara","tur","heb"]}},"postgreSQLCertSecret":""}}` | SAS Retrieval Agent Manager Vectorization Hub: Main vectorization service |
| vectorizationHub.config | object | `{"availableHardware":{"execution_providers":["cpu","openvino"],"hide_destination_secrets":"False","hide_llm_secrets":"False","job_req_cpu":{"default":2,"max":6,"min":1},"job_req_mem":{"default":"8Gi","max":"48Gi","min":"8Gi","model_default":{"all-MiniLM-L6-v2":"16Gi","distiluse-base-multilingual-cased-v2":"16Gi","granite-embedding-278m-multilingual":"16Gi","nomic-embed-text-v2-moe":"16Gi"}},"mcp_req_cpu":{"default":0.5,"max":6,"min":0.1},"mcp_req_mem":{"default":"512Mi","max":"4Gi","min":"512Mi"},"openvino_device_type":["CPU_FP32"],"plugin_req_cpu":{"default":0.5,"max":6,"min":0.1},"plugin_req_mem":{"default":"1Gi","max":"16Gi","min":"1Gi"},"supported_ocr_languages":{"paddle":["eng","chi_tra","dan","deu","spa","fra","ita","nld","pol","por","ara"],"tesseract":["eng","chi_tra","jpn","dan","deu","spa","fra","ita","nld","pol","por","chi_sim","osd","equ","ara","tur","heb"]}},"postgreSQLCertSecret":""}` | Vectorization Hub configuration settings |
| vectorizationHub.config.availableHardware | object | `{"execution_providers":["cpu","openvino"],"hide_destination_secrets":"False","hide_llm_secrets":"False","job_req_cpu":{"default":2,"max":6,"min":1},"job_req_mem":{"default":"8Gi","max":"48Gi","min":"8Gi","model_default":{"all-MiniLM-L6-v2":"16Gi","distiluse-base-multilingual-cased-v2":"16Gi","granite-embedding-278m-multilingual":"16Gi","nomic-embed-text-v2-moe":"16Gi"}},"mcp_req_cpu":{"default":0.5,"max":6,"min":0.1},"mcp_req_mem":{"default":"512Mi","max":"4Gi","min":"512Mi"},"openvino_device_type":["CPU_FP32"],"plugin_req_cpu":{"default":0.5,"max":6,"min":0.1},"plugin_req_mem":{"default":"1Gi","max":"16Gi","min":"1Gi"},"supported_ocr_languages":{"paddle":["eng","chi_tra","dan","deu","spa","fra","ita","nld","pol","por","ara"],"tesseract":["eng","chi_tra","jpn","dan","deu","spa","fra","ita","nld","pol","por","chi_sim","osd","equ","ara","tur","heb"]}}` | Available hardware configuration for processing |
| vectorizationHub.config.availableHardware.execution_providers | list | `["cpu","openvino"]` | Execution providers for ML/AI processing |
| vectorizationHub.config.availableHardware.hide_destination_secrets | string | `"False"` | Whether to hide the destination secrets in the UI |
| vectorizationHub.config.availableHardware.hide_llm_secrets | string | `"False"` | Whether to hide the LLM api key in the UI |
| vectorizationHub.config.availableHardware.job_req_cpu | object | `{"default":2,"max":6,"min":1}` | CPU requirements for jobs |
| vectorizationHub.config.availableHardware.job_req_cpu.default | int | `2` | Default CPU allocation for jobs |
| vectorizationHub.config.availableHardware.job_req_cpu.max | int | `6` | Maximum CPU allocation for jobs |
| vectorizationHub.config.availableHardware.job_req_cpu.min | int | `1` | Minimum CPU allocation for jobs |
| vectorizationHub.config.availableHardware.job_req_mem | object | `{"default":"8Gi","max":"48Gi","min":"8Gi","model_default":{"all-MiniLM-L6-v2":"16Gi","distiluse-base-multilingual-cased-v2":"16Gi","granite-embedding-278m-multilingual":"16Gi","nomic-embed-text-v2-moe":"16Gi"}}` | Memory requirements for jobs |
| vectorizationHub.config.availableHardware.job_req_mem.default | string | `"8Gi"` | Default memory allocation for jobs |
| vectorizationHub.config.availableHardware.job_req_mem.max | string | `"48Gi"` | Maximum memory allocation for jobs |
| vectorizationHub.config.availableHardware.job_req_mem.min | string | `"8Gi"` | Minimum memory allocation for jobs |
| vectorizationHub.config.availableHardware.job_req_mem.model_default | object | `{"all-MiniLM-L6-v2":"16Gi","distiluse-base-multilingual-cased-v2":"16Gi","granite-embedding-278m-multilingual":"16Gi","nomic-embed-text-v2-moe":"16Gi"}` | Model-specific memory defaults |
| vectorizationHub.config.availableHardware.mcp_req_cpu | object | `{"default":0.5,"max":6,"min":0.1}` | CPU requirements for jobs |
| vectorizationHub.config.availableHardware.mcp_req_cpu.default | float | `0.5` | Default CPU allocation for MCP |
| vectorizationHub.config.availableHardware.mcp_req_cpu.max | int | `6` | Maximum CPU allocation for MCP |
| vectorizationHub.config.availableHardware.mcp_req_cpu.min | float | `0.1` | Minimum CPU allocation for MCP |
| vectorizationHub.config.availableHardware.mcp_req_mem | object | `{"default":"512Mi","max":"4Gi","min":"512Mi"}` | Memory requirements for jobs |
| vectorizationHub.config.availableHardware.mcp_req_mem.default | string | `"512Mi"` | Default memory allocation for jobs |
| vectorizationHub.config.availableHardware.mcp_req_mem.max | string | `"4Gi"` | Maximum memory allocation for jobs |
| vectorizationHub.config.availableHardware.mcp_req_mem.min | string | `"512Mi"` | Minimum memory allocation for jobs |
| vectorizationHub.config.availableHardware.openvino_device_type | list | `["CPU_FP32"]` | OpenVINO device types supported |
| vectorizationHub.config.availableHardware.plugin_req_cpu | object | `{"default":0.5,"max":6,"min":0.1}` | CPU requirements for plugins |
| vectorizationHub.config.availableHardware.plugin_req_cpu.default | float | `0.5` | Default CPU allocation for MCP |
| vectorizationHub.config.availableHardware.plugin_req_cpu.max | int | `6` | Maximum CPU allocation for MCP |
| vectorizationHub.config.availableHardware.plugin_req_cpu.min | float | `0.1` | Minimum CPU allocation for MCP |
| vectorizationHub.config.availableHardware.plugin_req_mem | object | `{"default":"1Gi","max":"16Gi","min":"1Gi"}` | Memory requirements for plugins |
| vectorizationHub.config.availableHardware.plugin_req_mem.default | string | `"1Gi"` | Default memory allocation for plugins |
| vectorizationHub.config.availableHardware.plugin_req_mem.max | string | `"16Gi"` | Maximum memory allocation for plugins |
| vectorizationHub.config.availableHardware.plugin_req_mem.min | string | `"1Gi"` | Minimum memory allocation for plugins |
| vectorizationHub.config.availableHardware.supported_ocr_languages | object | `{"paddle":["eng","chi_tra","dan","deu","spa","fra","ita","nld","pol","por","ara"],"tesseract":["eng","chi_tra","jpn","dan","deu","spa","fra","ita","nld","pol","por","chi_sim","osd","equ","ara","tur","heb"]}` | Supported OCR languages by engine |
| vectorizationHub.config.availableHardware.supported_ocr_languages.paddle | list | `["eng","chi_tra","dan","deu","spa","fra","ita","nld","pol","por","ara"]` | Languages supported by PaddleOCR |
| vectorizationHub.config.availableHardware.supported_ocr_languages.tesseract | list | `["eng","chi_tra","jpn","dan","deu","spa","fra","ita","nld","pol","por","chi_sim","osd","equ","ara","tur","heb"]` | Languages supported by Tesseract |
| vectorizationHub.config.postgreSQLCertSecret | string | `""` | Secret containing the cert used for database connections in vectorization jobs |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)
