# Local DevSecOps Pipeline

A complete end-to-end DevSecOps pipeline running locally on Kubernetes (Kind) without cloud dependencies.

## Architecture
- **Infrastructure**: Kind (Kubernetes in Docker), managed by Terraform.
- **CI**: Jenkins (Helm deployment).
- **Security**: SonarQube (SAST), Trivy (Container Scan).
- **CD**: ArgoCD (GitOps).
- **Monitoring**: Prometheus & Grafana.
- **Application**: Node.js microservice.

## Prerequisites
- Docker Desktop (Running)
- PowerShell (Administrator)

## Setup
1. **Install Tools** (if not already done):
   ```powershell
   .\scripts\setup_tools.ps1
   ```
2. **Create Infrastructure**:
   ```powershell
   cd terraform
   terraform init
   terraform apply -auto-approve
   ```
3. **Configure Access**:
   ```powershell
   $env:KUBECONFIG="C:\hpc_project\kubeconfig"
   ```

## Access Points
| Service | URL | Credentials |
|---------|-----|-------------|
| **Jenkins** | [http://localhost:30000](http://localhost:30000) | `admin` / `admin_password_123` |
| **ArgoCD** | `kubectl port-forward svc/argocd-server -n argocd 8080:443` -> https://localhost:8080 | `admin` / (Get pass: `kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($input))`) |
| **SonarQube** | `kubectl port-forward svc/sonarqube-sonarqube -n sonarqube 9000:9000` -> http://localhost:9000 | `admin` / `admin` (changeme) |
| **Grafana** | `kubectl port-forward svc/monitoring-grafana -n monitoring 3000:80` -> http://localhost:3000 | `admin` / `prom-operator` |
| **Prometheus** | `kubectl port-forward svc/monitoring-kube-prometheus-prometheus -n monitoring 9090:9090` -> http://localhost:9090 | N/A |
| **App** | http://localhost:30003 (After deployment) | N/A |

## Pipeline Workflow
1. Push code to Git.
2. Jenkins triggers: Checkout -> SonarScan -> Build -> Docker Build -> Trivy Scan -> Update Helm Repo.
3. ArgoCD detects change in Helm values -> Syncs to Cluster.

## Manual Steps Required
- **Git Repo**: Initialize a git repo in `C:\hpc_project` and push to a remote (GitHub/GitLab) to fully enable the "GitOps" flow. Update `argocd/application.yaml` with your repo URL.
- **Jenkins Jobs**: Create a "Pipeline" job in Jenkins pointing to your Git repo or the local `Jenkinsfile`.
