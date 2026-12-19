# AKS cost estimate vs Azure Container Apps

**Region and pricing date:** Azure pricing varies by region, currency, operating-system image, uptime and negotiated discounts. Enter the same region and usage assumptions in the [Azure Pricing Calculator](https://azure.microsoft.com/pricing/calculator/) before submission and replace the estimate column below with the calculator's displayed monthly totals. Do not present placeholder figures as live prices.

| Component / option | Assumption | Monthly estimate |
|---|---|---:|
| AKS control plane | Standard tier if required; confirm free-tier eligibility in calculator | $[calculator] |
| AKS worker nodes | 2 small Linux nodes, 730 hours/month | $[calculator] |
| Load balancer | One standard load balancer and expected data processing | $[calculator] |
| Managed disks / networking | OS disks and expected outbound data | $[calculator] |
| Monitoring | Azure Monitor / Log Analytics ingestion and retention | $[calculator] |
| **AKS total** | Sum of the above | **$[calculator]** |
| Azure Container Apps | Consumption plan, scale-to-zero when idle; estimate active vCPU-seconds, GiB-seconds and requests | **$[calculator]** |

## When each option wins

AKS wins when the team needs Kubernetes APIs, multiple services, node-level control, predictable always-on capacity, or a shared cluster for several workloads. Its fixed node and load-balancer costs make it less attractive for a single low-traffic service. Azure Container Apps usually wins for intermittent traffic and a small API because it can scale to zero, but cold starts and less low-level Kubernetes control are trade-offs.
