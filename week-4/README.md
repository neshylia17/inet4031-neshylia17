# Week 4, Docker Compose with PostgreSQL

## What this does
Runs the incident tracker and a PostgreSQL database as a two-service Compose stack, with data persisted in a named volume. Compose is now stopped, and Kubernetes (k3s) is how this app actually runs.

## Requirements
- Docker Compose
- k3s and kubectl
- A `.env` file in `week-4/` (copy `.env.example` and fill in real values)

## Run it
    kubectl apply -f .

## Verify
    kubectl get pods

Or visit http://localhost:8080 in a browser (via kubectl port-forward).

## Stop it
    kubectl delete -f .
