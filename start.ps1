Param(
  [string]$Namespace = "dev-task5",
  [string]$Driver = "docker",
  [int]$CPU = 2,
  [int]$MemoryMB = 4096
)

Write-Host "== Checking tools =="
$tools = @("minikube","kubectl","docker")
foreach ($t in $tools) {
  if (-not (Get-Command $t -ErrorAction SilentlyContinue)) {
    Write-Warning "$t not found on PATH."
  } else {
    Write-Host "$t OK"
  }
}

Write-Host "== Start minikube (if not running) =="
$profile = "task5"
$mkStatus = (& minikube status -p $profile) 2>$null
if ($LASTEXITCODE -ne 0 -or -not ($mkStatus -join "`n") -like "*Running*") {
  minikube start -p $profile --driver=$Driver --cpus=$CPU --memory=$MemoryMB
}

Write-Host "== Ensure namespace =="
kubectl get ns $Namespace 2>$null
if ($LASTEXITCODE -ne 0) {
  kubectl apply -f .\namespace.yaml | Out-Host
}

Write-Host "== Apply manifests =="
kubectl -n $Namespace apply -f .\deployment.yaml | Out-Host
kubectl -n $Namespace apply -f .\service.yaml | Out-Host

Write-Host "== Wait for pods Ready =="
kubectl -n $Namespace rollout status deploy/hello-deploy

Write-Host "== Show resources =="
kubectl -n $Namespace get deploy,po,svc -o wide | Out-Host

Write-Host "== Try opening service via minikube =="
$u = (minikube -p $profile service hello-svc -n $Namespace --url)
Write-Host "Open this URL in your browser:"
Write-Host $u
