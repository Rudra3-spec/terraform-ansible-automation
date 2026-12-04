## Terraform and Ansible Automation with Atlantis

## Overview

This project automates the provisioning and configuration of Google Cloud VMs using **Terraform, Atlantis, and Ansible**.

The goal is to create infrastructure through a GitHub Pull Request and automatically configure the provisioned VMs after Terraform apply, without manually running Ansible.

## Architecture

```text
Developer (Mac)
      |
      v
  GitHub Repository
      |
      v
  Pull Request
      |
      v
    Atlantis
      |
      v
 Terraform Plan
      |
      v
 PR Approval
      |
      v
 atlantis apply
      |
      v
 Terraform creates VMs
      |
      v
 Ansible runs automatically
      |
      +--------------------+
      |                    |
      v                    v
  Nginx VM             MongoDB VM
  nginx role           mongodb role
```

## Technology Stack

- **Cloud:** Google Cloud Platform (GCP)
- **Infrastructure as Code:** Terraform
- **Automation:** Ansible
- **CI/CD:** Atlantis
- **Version Control:** Git and GitHub
- **Webhook/Tunnel:** Ngrok
- **Operating System:** Debian 12

## Repository Structure

```text
terraform-ansible-automation/
│
├── ansible/
│   ├── ansible.cfg
│   ├── requirements.yml
│   ├── inventory/
│   │   └── gcp.yml
│   ├── playbooks/
│   │   └── main.yml
│   └── roles/
│       ├── nginx/
│       │   ├── defaults/
│       │   ├── handlers/
│       │   ├── tasks/
│       │   └── templates/
│       └── mongodb/
│           ├── defaults/
│           ├── handlers/
│           └── tasks/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars
│
├── atlantis.yaml
└── README.md
```

## Infrastructure Provisioning

Terraform uses the reusable compute module:

`Rudra3-spec/terraform-gcp-modules`

The configuration provisions two VMs:

| VM Name | Machine Type | Purpose |
|---|---|---|
| nginx-web-01 | e2-medium | Nginx web server |
| mongodb-db-01 | e2-medium | MongoDB database server |

Both VMs are provisioned in the `asia-south1-a` zone using the existing GCP VPC and subnet.

## Ansible Configuration

Ansible uses the Google Cloud dynamic inventory plugin to discover running VMs.

### Dynamic Inventory

File: `ansible/inventory/gcp.yml`

The inventory:
- Discovers running instances in GCP.
- Uses the Atlantis VM's attached service account for GCP authentication.
- Uses internal VM IP addresses for SSH connections.
- Automatically groups instances by their names.

Group mapping:

| VM Name | Ansible Group | Role |
|---|---|---|
| nginx-web-01 | nginx | nginx |
| mongodb-db-01 | mongodb | mongodb |

### Main Playbook

File: `ansible/playbooks/main.yml`

The playbook selects the appropriate role based on the inventory group:

- Nginx VM → Nginx role
- MongoDB VM → MongoDB role

### Nginx Role

The Nginx role:
- Installs Nginx.
- Starts and enables the service.
- Configures the default Nginx site using a Jinja2 template.
- Validates the configuration.
- Restarts Nginx when configuration changes.

### MongoDB Role

The MongoDB role:
- Installs required packages.
- Adds the MongoDB repository and GPG key.
- Installs MongoDB 8.0.
- Starts and enables the MongoDB service.

## SSH Authentication

SSH key-based authentication is used between the Atlantis VM and the application VMs.

- The private

## Atlantis PR Workflow
Terraform plan and apply are managed through Atlantis pull requests.
