# Comenzi folosite in proiect
# Braslasu Alexandru - 342C1

# Task0
cd ~
ssh -i ~/.ssh/id_rsa student@10.9.2.77
sudo apt update
git --version
curl --version
wget --version
vim --version
docker --version
kubectl version
kind --version
helm version

# Task1
cd ~
kind create cluster
kubectl cluster-info
kubectl get pods -A
kubectl get nodes

# Task2
cd ~
kubectl create ns gitea-ns
kubectl get ns
helm repo add gitea-charts https://dl.gitea.com/charts/
helm repo update
helm repo ls
vi values.yaml
helm install gitea gitea-charts/gitea -f values.yaml -n gitea-ns
kubectl get pods -n gitea-ns
kubectl --namespace gitea-ns port-forward svc/gitea-http 3000:3000
ssh -J fep -L 3000:localhost:3000 student@10.9.2.77 # din alt terminal

# Task3
kubectl create ns argocd
kubectl get ns
helm repo add argo https://argoproj.github.io/argo-helm
helm repo update
helm install argocd argo/argo-cd --namespace argocd --create-namespace
kubectl get all -n argocd
kubectl port-forward service/argocd-server -n argocd 8080:443
ssh -J fep -L 8080:localhost:8080 student@10.9.2.77 # din alt terminal
kubectl get secret argocd-initial-admin-secret -n argocd   -o jsonpath="{.data.password}" | base64 -d && echo
kubectl get svc -n gitea-ns

# Task4
git clone http://localhost:3000/alex_braslasu/nginx-deployment.git
cd nginx-deployment/
git clone https://gitlab.cs.pub.ro/SCGC/cloud-courses.git
cd cloud-courses/
rm -rf .git
cd ..
docker login -u alexbraslasu
cd cloud-courses/
docker build -t alexbraslasu/cloud-courses-app:latest .
docker push alexbraslasu/cloud-courses-app:latest
cd ../manifests/
vi cloud-courses-deployment.yaml
vi cloud-courses-service.yaml
vi nginx-deployments.yaml
vi nginx-service.yaml
vi nginx-config.yaml
cd ..
git add .
git commit -m "Added deployment and service for cloud-courses app and for nginx (+configmap)"
git push
cd ~
kubectl get ns
vi application.yaml
kubectl apply -f application.yaml
kubectl get application -A
kubectl port-forward svc/nginx-service 8081:80
ssh -J fep -L 8081:localhost:8081 student@10.9.2.77 # din alt terminal
kubectl get deployments -A
kubectl get svc -A

# Task5
cd ~/nginx-deployment/manifests/
vi nginx-deployments.yaml
cd ..
git status
git add .
git commit -m "Added liveness probe to deployment"
git status
git push
cd ~
kubectl get application -A
kubectl get pods -A
kubectl logs nginx-reverse-proxy-<...> # se vor afisa logurile afisate la interval stabilit in livenessProbe
kubectl describe pod nginx-reverse-proxy-<...>
kubectl describe deployment nginx-reverse-proxy

# Task6
helm create my-chart
cd my-chart/templates/
rm *
rm -rf tests/
vi cloud-courses-deployment.yaml
vi cloud-courses-service.yaml
vi nginx-deployments.yaml
vi nginx-service.yaml
vi nginx-config.yaml
cd ..
vi values.yaml
cd ~
helm lint my-chart
helm template test my-chart
helm package my-chart
curl --user alex_braslasu:{password} -X POST --upload-file ./my-chart-0.1.0.tgz http://localhost:3000/api/packages/alex_braslasu/helm/api/charts
helm repo add my-chart-pack http://localhost:3000/api/packages/alex_braslasu/helm
helm repo update
helm install my-app ~/my-chart-0.1.0.tgz
kubectl get all
helm list
kubectl port-forward svc/nginx-service 8081:443