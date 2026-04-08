# Infrastructure as Code: Zero-Trust Kubernetes (GKE)

## Architectural Overview
This Terraform blueprint provisions a highly available, enterprise-grade Google Kubernetes Engine (GKE) cluster. It is designed around the principle of "Security by Design," ensuring the infrastructure passes strict compliance audits (SOC2, HIPAA) by default.

## Core Provisioning Specs
* **Private Cluster Topology:** Completely removes Kubernetes nodes from the public internet. All outbound traffic is routed through Cloud NAT.
* **Strict RBAC & Least Privilege:** Enforces strict Role-Based Access Control, ensuring service accounts only possess the minimum permissions required to execute tasks.
* **Immutable Infrastructure:** Configuration drift is eliminated. The entire network, VPC, subnets, and cluster state are defined strictly in code.

## Executive ROI
This IaC deployment eliminates massive upfront hardware CapEx. It allows enterprise teams to spin up fully hardened disaster recovery environments in a secondary region in under 15 minutes.
