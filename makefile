.PHONY: build push deploy clean

IMAGE_NAME = senper/fastapi-app
TAG = latest

build:
	docker build -t $(IMAGE_NAME):$(TAG) ./app

push:
	docker push $(IMAGE_NAME):$(TAG)

deploy:
	kubectl apply -f kubernetes/

status:
	kubectl get pods -l app=fastapi-app
	kubectl get svc fastapi-service
	kubectl get deployment fastapi-deployment

logs:
	kubectl logs -l app=fastapi-app --tail=50

clean:
	kubectl delete -f kubernetes/
	docker rmi $(IMAGE_NAME):$(TAG) --force

local:
	docker-compose up --build