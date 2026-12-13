APP_NAME	  	:= podtato-head-app
IMAGE_TAG 	   	:= $(shell git rev-parse --short HEAD)
READINESS_PATH	:= /readyz
HEALTH_PATH    	:= /healthz

.DEFAULT_GOAL := help
.PHONY: help all init infrastructure release test teardown-all \
	local-build local-run-container \
	local-test-build local-test-run local-test-smoke local-test-teardown

all: local-build init infrastructure release test

init help infrastructure release test teardown-all:
	$(MAKE) -C aws-ha-multi-tier APP_NAME=$(APP_NAME) IMAGE_TAG=$(IMAGE_TAG) READINESS_PATH=$(READINESS_PATH) HEALTH_PATH=$(HEALTH_PATH) $@


# ----- Local --------------------------------------------------------------------------
local-build:
	docker buildx build -t $(APP_NAME):$(IMAGE_TAG) --build-arg APP_PORT=$(APP_PORT) .

local-run-container: local-build
	docker run --rm -it -p $(APP_PORT):$(APP_PORT) --name $(CONTAINER) -d $(APP):$(IMAGE_TAG)


# ----- Local Test ---------------------------------------------------------------------
local-test-build:
	docker buildx build -t $(APP):test .

local-test-run: build-test
	docker run --rm -it -p 8090:8090 --name $(CONTAINER)-test -d $(APP):test

local-test-smoke: run-test
	curl -s -w "%{http_code}\n" http://127.0.0.1:8090/$(READINESS_PATH)
	curl -s -w "%{http_code}\n" http://127.0.0.1:8090/$(HEALTH_PATH)

local-test-teardown:
	docker container kill $(CONTAINER)-test