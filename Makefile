build-all:
	docker buildx build -t raketenkult/gns3debian:latest debian/
	docker buildx build -t raketenkult/gns3alpine:latest alpine/
	docker buildx build -t raketenkult/gns3kali:latest kali/

build-and-push-all:
	docker buildx build -t raketenkult/gns3debian:latest debian/ --push
	docker buildx build -t raketenkult/gns3alpine:latest alpine/ --push
	docker buildx build -t raketenkult/gns3kali:latest kali/ --push

build-debian:
	docker buildx build -t raketenkult/gns3debian:latest debian/

build-alpine:
	docker buildx build -t raketenkult/gns3alpine:latest alpine/

build-kali:
	docker buildx build -t raketenkult/gns3kali:latest kali/

push-debian:
	docker buildx build -t raketenkult/gns3debian:latest debian/ --push

push-alpine:
	docker buildx build -t raketenkult/gns3alpine:latest alpine/ --push

push-kali:
	docker buildx build -t raketenkult/gns3kali:latest kali/ --push

help:
	@echo "build-all: build all images"
	@echo "build-debian: build debian image"
	@echo "build-alpine: build alpine image"
	@echo "build-kali: build kali image"
	@echo "push-all: push all images"
	@echo "push-debian: push debian image"
	@echo "push-alpine: push alpine image"
	@echo "push-kali: push kali image"
	@echo "help: show this help"
