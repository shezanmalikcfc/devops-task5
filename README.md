# TASK 5 – Kubernetes with Minikube
 
The goal was to set up a local Kubernetes cluster using Minikube, deploy a simple NGINX web server, expose it using a NodePort service, and verify that it runs successfully on the browser through Minikube’s service URL.

---

## Project Overview
I used Minikube to create a local Kubernetes environment and deployed an NGINX container inside it.  
The project demonstrates how to create and manage Kubernetes resources such as Namespaces, Deployments, and Services.

---

## Tools Used
- Docker Desktop (with WSL2 enabled)
- Minikube
- kubectl
- PowerShell

---

## Steps Performed

1. Started Docker Desktop and Minikube:
   ```powershell
   minikube start --driver=docker --cpus=2 --memory=3500
Applied the Kubernetes manifests:

powershell
Copy code
kubectl apply -f namespace.yaml
kubectl -n dev-task5 apply -f deployment.yaml
kubectl -n dev-task5 apply -f service.yaml
Verified that the resources were running:

powershell
Copy code
kubectl -n dev-task5 get pods
kubectl -n dev-task5 get svc
Accessed the application:

powershell
Copy code
minikube service hello-svc -n dev-task5 --url
The above command generated a URL that opened the NGINX welcome page in the browser.

Files Included
namespace.yaml – Creates a namespace named dev-task5

deployment.yaml – Deploys two replicas of an NGINX pod

service.yaml – Exposes the deployment on NodePort 30080

screenshots/ – Contains proof of the running pods, service, and browser output

Result
The setup successfully deployed and exposed an NGINX web application on a local Kubernetes cluster using Minikube.
Two NGINX pods were running under the namespace dev-task5, and the application was accessible through the NodePort service on the browser.