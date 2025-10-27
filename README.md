# TASK 5 – Kubernetes with Minikube

This task demonstrates deploying a simple **NGINX web application** on a **local Kubernetes cluster** using **Minikube** and **kubectl**.  
It includes a Namespace, Deployment, and NodePort Service — showing how to run, verify, scale, and access an app inside Kubernetes.

---

## 📦 Files Included

| File | Purpose |
|------|----------|
| `namespace.yaml` | Creates an isolated namespace `dev-task5` |
| `deployment.yaml` | Deploys 2 replicas of an NGINX container |
| `service.yaml` | Exposes the app via a NodePort service |
| `start.ps1` *(optional)* | PowerShell script to automate setup |
| `/screenshots/` | Proof of working setup (pods, service, browser view) |

---

## ⚙️ Prerequisites

- Windows 10 or 11  
- **Docker Desktop** (running with WSL 2 engine)  
- **Minikube**  
- **kubectl** command-line tool  
- PowerShell 7 or newer  

---

## 🚀 Steps to Run

1. **Start Docker Desktop** → make sure it shows “Running”.  
2. **Start Minikube**:
   ```powershell
   minikube start --driver=docker --cpus=2 --memory=3500
Apply all YAMLs:

powershell
Copy code
kubectl apply -f namespace.yaml
kubectl -n dev-task5 apply -f deployment.yaml
kubectl -n dev-task5 apply -f service.yaml
Verify deployment:

powershell
Copy code
kubectl -n dev-task5 get pods
kubectl -n dev-task5 get svc
Access the app:

powershell
Copy code
minikube service hello-svc -n dev-task5 --url
→ Copy the printed URL into your browser.
You should see the NGINX Welcome Page.

🔍 Verification Commands
powershell
Copy code
# Check detailed status
kubectl -n dev-task5 describe deploy/hello-deploy
kubectl -n dev-task5 logs deploy/hello-deploy -c nginx --tail=50

# Scale replicas
kubectl -n dev-task5 scale deploy/hello-deploy --replicas=4

# Cleanup
kubectl delete ns dev-task5
minikube stop
minikube delete