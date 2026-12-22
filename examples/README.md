# Deployment Assets

## Supported Platforms

### Azure

| File Type | Link | Description                                                                                                        |
|-----------|------|--------------------------------------------------------------------------------------------------------------------|
| **Environment**         | [azure.env](./azure/azure.env) | Environment variables needed for Azure deployment                          |
| **Terraform Variables** | [terraform.tfvars](./azure/terraform.tfvars) | Terraform variable definitions for Azure infrastructure              |

### AWS

| File Type | Link | Description                                                                                                     |
|-----------|------|-----------------------------------------------------------------------------------------------------------------|
| **Environment**         | [aws.env](./aws/aws.env)                         | Environment variables for AWS deployment              |
| **Terraform Variables** | [terraform.tfvars](./aws/terraform.tfvars)                   | Terraform variable definitions for AWS infrastructure |
| **EFS Configuration**   | [efs.yaml](./aws/efs.yaml)                       | Amazon Elastic File System configuration              |
| **Trust Policy**        | [trust-policy.json](./aws/trust-policy.json)     | IAM trust policy for service roles                    |

### Open Source Kubernetes

| File Type | Link | Description                                                                                               |
|-----------|------|-----------------------------------------------------------------------------------------------------------|
| **Ansible Variables** | [ansible-vars.yaml](./k8s/ansible-vars.yaml)         | Ansible playbook variables                    |

### OpenShift

| File Type | Link | Description                                                                                               |
|-----------|------|-----------------------------------------------------------------------------------------------------------|
| **Ansible Variables** | [ansible-vars.yaml](./k8s/ansible-vars.yaml)         | Ansible playbook variables                    |

## Getting Started

1. **Choose your platform** - Navigate to the appropriate directory (azure, aws, or k8s)
2. **Copy templates** - Copy the example files into a local directory
3. **Customize infrastructure templates** - Edit the infrastructure files with your environment-specific values
4. **Configure Values File** - Edit the example SAS Retrieval Agent Manager Values file to your needs, or build one with the [values file generator](https://sassoftware.github.io/sas-retrieval-agent-manager-deployment/values-generator/)
5. **Deploy** - Use the appropriate deployment tools (Terraform, Helm, Ansible) for your chosen platform
