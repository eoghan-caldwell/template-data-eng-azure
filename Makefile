# ------------------------------
# Azure Data Engineering Template
# Makefile
# ------------------------------

SHELL := /bin/bash
.DEFAULT_GOAL := help

# Load environment variables from .env if present
ifneq (,$(wildcard .env))
    include .env
    export
endif

## help: Show available targets
help:
    @echo ""
    @echo "Available commands:"
    @echo "  make bootstrap        Initialize repo dependencies"
    @echo "  make validate         Validate Terraform & lint code"
    @echo "  make infra-init       Terraform init"
    @echo "  make infra-plan       Terraform plan"
    @echo "  make infra-apply      Terraform apply"
    @echo "  make deploy-functions Deploy Azure Functions"
    @echo "  make publish-adf      Publish ADF pipelines"
    @echo ""

## bootstrap: Install local dependencies
bootstrap:
    pip install -r requirements.txt

## validate: Lint and validate code
validate:
    cd infra && terraform fmt -check
    cd infra && terraform init -backend=false
    cd infra && terraform validate
    flake8 functions src

## infra-init: Initialise Terraform backend
infra-init:
    cd infra && terraform init

## infra-plan: Terraform plan
infra-plan:
    cd infra && terraform plan

## infra-apply: Terraform apply
infra-apply:
    cd infra && terraform apply

## deploy-functions: Deploy Azure Function app
deploy-functions:
    cd functions/validator && func azure functionapp publish $(FUNCTION_APP_NAME)

## publish-adf: Publish ADF resources
publish-adf:
    az datafactory publish \
        --factory-name $(ADF_NAME) \
        --resource-group $(RESOURCE_GROUP)