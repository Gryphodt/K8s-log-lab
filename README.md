# k8s-log-rca-lab - SRE / AIOps Portfolio Project

**Author:** Jorge Calva  
**Role:** Senior Site Reliability Engineer (SRE)  
**Context:** Banking platform incident analysis using Kubernetes, Elasticsearch, Kibana, and AIOps principles.

## 📌 Project Overview

This project demonstrates a complete **log-based Root Cause Analysis (RCA)** pipeline for a simulated banking transaction system. It showcases:

- Deployment of a **log generator** inside Kubernetes (Minikube) that produces realistic bank transfer logs (success/failure).
- **Elasticsearch + Kibana** running outside Kubernetes (Docker Compose) to avoid resource constraints.
- **Real-time log ingestion** from Kubernetes pods to Elasticsearch via HTTP API.
- **Kibana dashboard** to visualize transaction success vs failure rates per minute.
- **Automated stress test** to simulate incident spikes.
- **RCA report** demonstrating how to identify business logic errors (`insufficient_funds`) vs infrastructure failures.

This lab is part of my SRE portfolio, aligned with **PagerDuty AIOps Ready** and **Datadog SRE Learning Path** certifications.

## 🛠️ Technologies Used

| Tool | Purpose |
|------|---------|
| Minikube | Local Kubernetes cluster |
| Docker Compose | Run Elasticsearch + Kibana |
| Elasticsearch 7.17 | Log storage and search |
| Kibana 7.17 | Visualization and dashboarding |
| Alpine Linux + curl | Lightweight log generator inside K8s |
| Bash | Stress test script |

## 📂 Repository Contents

- `docker-compose-elk.yaml` – Spin up Elasticsearch and Kibana.
- `bank-log-generator.yaml` – Kubernetes Pod that generates bank transaction logs.
- `kibana-dashboard-export.ndjson` – Ready-to-import dashboard.
- `scripts/stress-test.sh` – Simulate a spike of failed transactions.
- `screenshots/` – Visual evidence of the dashboard and RCA process.

## 🧪 How to Reproduce This Lab

### Prerequisites

- [Docker](https://docs.docker.com/engine/install/) + Docker Compose
- [Minikube](https://minikube.sigs.k8s.io/docs/start/)
- `kubectl`, `curl`, `git`

### Step 1: Start Elasticsearch + Kibana

`bash`
docker-compose -f docker-compose-elk.yaml up -d
curl http://localhost:9200   
# Should return JSON

Kibana will be available at http://localhost:5601 (no login).

##Step 2: Start Minikube and deploy the log generator

`bash`
minikube start --cpus=2 --memory=4096 --driver=docker
kubectl create namespace logging
kubectl apply -f bank-log-generator.yaml
kubectl get pods -n logging

##Step 3: Verify logs are flowing to Elasticsearch

`bash`
curl "http://localhost:9200/bank-logs/_search?pretty&size=1"

##Step 4: Import the Kibana dashboard

Open Kibana → Stack Management → Saved Objects → Import.

Upload kibana-dashboard-export.ndjson.

Go to Dashboard → Open → "Bank Transactions Monitoring".

##Step 5: Run a stress test to simulate an incident

`bash`
chmod +x scripts/stress-test.sh
./scripts/stress-test.sh

##Observe the dashboard showing a spike in failed transactions.

##📊 Dashboard Preview
https://screenshots/dashboard-overview.png

##🔍 Root Cause Analysis (RCA) Example

Symptom: Sudden increase in failed transactions (from ~10% to 90% for 2 minutes).

Kibana filter used: status:failed

Findings: All failed transactions have error: "insufficient_funds". No 5xx HTTP errors, no connection timeouts.

Conclusion: The issue is not infrastructure-related; it's a business logic gap where clients are allowed to request transfers exceeding their balance.

Recommendation: Implement a pre-validation step in the bank API and improve error messaging for end users.

##🧠 AIOps Relevance

This lab directly maps to PagerDuty AIOps Ready competencies:

Noise reduction – filtering failed transactions by meaningful fields (error).

Event correlation – grouping failures by status and error.

Faster RCA – using Kibana to pinpoint the cause in seconds.

##📜 Certifications (Context)

PagerDuty AIOps Ready (2026)
Datadog SRE Learning Path (2026)
The Linux Foundation: Kubernetes & DevOps

##👤 Connect with me

LinkedIn | GitHub

This project is part of my professional portfolio. Feel free to clone and adapt.
