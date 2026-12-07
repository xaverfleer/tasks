setup:
	kind delete cluster
	kind create cluster --config deploy/kind-config.yaml
	kubectl create secret docker-registry artifact-registry-secret \
	  --docker-server=europe-west6-docker.pkg.dev \
	  --docker-username=_json_key \
	  --docker-password="$(cat key.json)"
	kubectl apply -f deploy/k8s/tasks-app.yaml -f deploy/k8s/service.yaml
build-image:
	./mvnw spring-boot:build-image -Dspring-boot.build-image.imageName=tasks:latest
