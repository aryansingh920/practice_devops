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
