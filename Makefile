.PHONY: build clean

CONTAINER_RUNTIME := $(shell ./copilotup --container-runtime || echo podman)

build:
	$(CONTAINER_RUNTIME) build --no-cache --tag copilotup .

clean:
	$(CONTAINER_RUNTIME) rmi -f copilotup
