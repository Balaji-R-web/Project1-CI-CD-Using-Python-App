# 🚀 Project 1 - AWS DevOps CI/CD

A simple end-to-end DevOps project using:

- Linux
- AWS
- Terraform
- Docker
- Kubernetes
- Jenkins
- GitHub
- Python Flask

---

## Architecture

```text
Developer
    |
    | git push
    v
GitHub
    |
    v
Jenkins
    |
    v
Docker Build
    |
    v
Docker Image
    |
    v
Kubernetes / K3s
    |
    v
Flask Application
    |
    v
Browser
