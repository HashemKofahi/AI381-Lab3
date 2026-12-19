# AKS vs Azure Container Apps — Monthly Cost Estimate

**Estimate date:** December 19, 2026  
**Region:** East US  
**Currency:** USD  
**Pricing model:** Linux Pay-as-you-go, 730 hours/month  
**Workload:** One small churn prediction API, low traffic.

> These are illustrative public list-price estimates, not a saved
> Azure Pricing Calculator quote. Actual prices vary by region,
> subscription, usage, and negotiated discounts.

## 1. Azure Kubernetes Service (AKS)

| Component | Assumption | Monthly estimate |
|---|---|---:|
| AKS control plane | Standard tier, $0.10/hour × 730 | $73.00 |
| Worker nodes | 2 × Standard_B2s Linux, $30.37 each | $60.74 |
| Standard Load Balancer | $0.025/hour × 730 | $18.25 |
| Managed disks | 2 small OS disks, estimated allowance | $4.80 |
| Monitoring | Small Log Analytics ingestion allowance | $2.76 |
| **Estimated AKS total** | | **$159.55** |

The worker-node estimate uses the East US Linux B2s public
price of approximately $0.0416/hour. The Standard AKS tier
is selected for its uptime SLA.

## 2. Azure Container Apps

| Component | Assumption | Monthly estimate |
|---|---|---:|
| Compute | Consumption plan, scale to zero; usage within free grant | $0.00 |
| Requests | Below 2 million requests/month | $0.00 |
| **Estimated Container Apps total** | | **$0.00** |

This scenario assumes monthly usage stays within the Consumption
plan's free grants: 180,000 vCPU-seconds, 360,000 GiB-seconds,
and 2 million requests per subscription.

Additional resources such as dedicated networking, external
monitoring ingestion, or usage above the free grants can increase
the total.

## 3. Comparison and recommendation

| Category | AKS | Container Apps |
|---|---|---|
| Estimated monthly cost | $159.55 | $0.00 |
| Kubernetes control | Full Kubernetes API | Abstracted platform |
| Scaling to zero | Requires cluster/workload configuration | Supported |
| Operational effort | Higher | Lower |
| Best fit | Complex multi-service platforms | Small APIs and variable traffic |

For this small, low-traffic prediction API, Azure Container Apps
is the more economical option because it can scale to zero and
avoid compute charges while idle.

AKS is preferable when full Kubernetes control, multiple services,
custom networking, or node-level configuration is required.

## 4. References

- Azure Pricing Calculator:
  https://azure.microsoft.com/pricing/calculator/
- AKS pricing:
  https://azure.microsoft.com/pricing/details/kubernetes-service/
- AKS pricing tiers:
  https://learn.microsoft.com/azure/aks/free-standard-pricing-tiers
- Azure Container Apps pricing:
  https://azure.microsoft.com/pricing/details/container-apps/
- Container Apps billing and free grants:
  https://learn.microsoft.com/azure/container-apps/billing
