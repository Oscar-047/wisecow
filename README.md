# Wisecow on Kubernetes

This project packages a small Bash app called Wisecow and runs it on Kubernetes.
The app serves a random quote inside a cow using HTTP on port 4499.

## What I Built

 File and  What it does

 `Dockerfile` :Builds the container image 
 `deployment.yaml` : Runs the app in Kubernetes 
 `service.yaml` : Gives the app a stable internal address 
 `ingress.yaml` : Exposes the app with HTTPS 
 `kind-config.yaml` : Sets up a local Kubernetes cluster 
 `.github/workflows/cicd.yml` : Builds and deploys automatically on push 
 `scripts/system-health-monitor.sh` : Checks CPU, memory, disk, and processes 
 `scripts/app-health-checker.sh` : Checks if an app is up or down 

## Run the Container

## bash
docker build -t wisecow:v1 .
docker run -dt -p 4499:4499 wisecow:v1
curl http://localhost:4499


## Run the Container

Build the image:

### bash
docker build -t wisecow:v1 .

### Run Container
docker run -dt -p 4499:4499 wisecow:v1


## Deploy to Kubernetes

These commands use Kind (Kubernetes in Docker). You need Docker running first.

Create the cluster:

## bash
kind create cluster --name wisecow-cluster --config kind-config.yaml

## Load the image into the cluster
kind load docker-image ghcr.io/oscar-047/wisecow:latest --name wisecow-cluster