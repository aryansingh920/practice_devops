docker build -f ./Dockerfile -t web-container:0.1 .

docker run -d -p 8090:80 --name web-app-0.1 web-container:0.1


kubectl config current-context
kubectl cluster-info
kubectl config get-contexts
kubectl config use-context kind-dev-cluster

kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# or 

kubectl apply -f ./k8s


docker start kind-dev-cluster-control-plane

kind get clusters

kubectl config use-context kind-devops-app-cluster

kubectl port-forward svc/hello-app-prod-service 8080:80

kubectl rollout restart deployment/hello-app-prod

kind load docker-image web-app:0.1 --name kind-devops-app-cluster


kubectl apply -f k8s/deployment.yaml



helm create my-hello-app

helm template my-release-app ./my-hello-app

helm install my-release-app ./my-hello-app

helm upgrade my-release-app ./my-hello-app

helm uninstall my-release-app


# deployment process
docker build --no-cache -t hello-web:v4 .

kind load docker-image hello-web:v4 --name devops-app-cluster

helm upgrade my-release-app ./my-hello-app

kubectl rollout restart deployment/my-release-app-deployment
