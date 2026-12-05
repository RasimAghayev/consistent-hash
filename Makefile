IMAGE ?= consistent-hash
TAG ?= local

.PHONY: build test verify up down run

build:
	docker build -t $(IMAGE):$(TAG) .

test: build
	docker run --rm $(IMAGE):$(TAG) ./consistent_hash_tests

verify: test

run: build
	docker run --rm $(IMAGE):$(TAG)

up: verify
	docker run --rm --name consistent-hash-local $(IMAGE):$(TAG)

down:
	docker rm -f consistent-hash-local 2>/dev/null || true
