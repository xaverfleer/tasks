setup:
	kind delete cluster
	kind create cluster --config deploy/kind-config.yaml
	kind load docker-image tasks:latest
	kubectl apply -f deploy/k8s/tasks-app.yaml -f deploy/k8s/service.yaml
