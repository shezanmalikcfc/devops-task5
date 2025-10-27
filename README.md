# TASK 5 – Kubernetes with Minikube

This project was part of my DevOps internship. The goal was to set up a local Kubernetes cluster using **Minikube** and deploy a simple **NGINX web application** inside it. The app was exposed using a **NodePort service**, making it accessible through the browser via Minikube’s URL.

---

## ⚙️ What I Used
- **Docker Desktop** (with WSL2 engine)
- **Minikube**
- **kubectl**
- **PowerShell**

---

## 🚀 Steps Performed
1. Started Docker Desktop and Minikube:
   ```powershell
   minikube start --driver=docker --cpus=2 --memory=3500
Applied the Kubernetes manifests:

powershell
Copy code
kubectl apply -f namespace.yaml
kubectl -n dev-task5 apply -f deployment.yaml
kubectl -n dev-task5 apply -f service.yaml
Verified resources:

powershell
Copy code
kubectl -n dev-task5 get pods
kubectl -n dev-task5 get svc
Accessed the NGINX page using:

powershell
Copy code
minikube service hello-svc -n dev-task5 --url
📁 Files Included
namespace.yaml – Creates namespace dev-task5

deployment.yaml – Deploys 2 NGINX pods

service.yaml – Exposes app on NodePort 30080

screenshots/ – Proof of deployment and output

✅ Result
The cluster ran successfully with 2 NGINX pods inside the dev-task5 namespace.
The NodePort service exposed the app externally, and the NGINX welcome page was accessible through Minikube’s generated URL.

yaml
Copy code
