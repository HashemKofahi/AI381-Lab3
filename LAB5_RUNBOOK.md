# AI381 Lab 5 execution runbook

## Before cluster setup
1. Work in the existing `AI381-Lab3` repository; preserve the Lab 3/Lab 4 files.
2. Confirm the `ci` workflow publishes `ghcr.io/hashemkofahi/ai381-lab3:<7-char-sha>`.
3. Make the GHCR package public.
4. Merge this Lab 5 content to `main`, then wait for `gitops-bump` to update the image tag.
5. Create a fine-grained GitHub token scoped only to this repository with Contents: Read and write; add it as Actions secret `GITOPS_TOKEN`. Never place the token in source files or recordings.

## Part 0 - platform
Run the commands in the instructor handout. On Windows, use WSL2 Ubuntu with Docker Desktop running. Start with 4 CPUs and 6 GB. If the machine cannot sustain this, stop unnecessary applications and use the instructor's 4 GB fallback; expect less headroom for monitoring.

## Part 1 - manifests
```bash
kubectl apply -f deploy/platform/gatewayclass.yaml
kubectl apply -k deploy/base
kubectl -n churn get pods -w
kubectl -n churn port-forward svc/churn-api 8080:80
curl -s localhost:8080/health
curl -s -X POST localhost:8080/predict -H 'Content-Type: application/json' -d @sample_request.json
```
The initial `newTag` in `deploy/base/kustomization.yaml` must be replaced by a real published SHA before applying. Never deploy the literal placeholder.

## Part 2 - GitOps
```bash
git add deploy .github/workflows/gitops-bump.yml monitoring
git commit -m "Lab 5: Kubernetes manifests, GitOps and observability"
git push origin lab5
gh pr create --fill
```
Merge the PR after checks pass, then:
```bash
kubectl apply -f deploy/argocd/application.yaml
kubectl -n argocd get applications
```
The `gitops-bump` workflow updates the tag after successful `ci` runs on `main`. For protected `main`, add the `GITOPS_TOKEN` secret described above.

## Part 3 - intentional bad rollout and rollback
Use a separate branch and PR. Change only `newTag` to `this-tag-does-not-exist`, merge, and observe `ImagePullBackOff` while the two healthy replicas remain available. Restore Git truth with a revert commit/PR. Do not use `kubectl rollout undo`.

## Part 4 - dashboard
Import `monitoring/dashboard.json` into Grafana or create the four panels using the PromQL in that file. Send requests first; allow Prometheus a few scrape intervals to collect data. Export the dashboard from Grafana after verifying the four panels and commit the exported JSON.

## Part 5 - SLO and load
```bash
kubectl apply -f monitoring/slo-rules.yaml
kubectl -n monitoring port-forward svc/monitoring-kube-prometheus-prometheus 9090:9090
docker run --rm -i -e URL=http://host.docker.internal:8080 grafana/k6 run - < loadtest/k6.js
kubectl get hpa -n churn -w
```
If CPU does not cross 60%, the HPA may stay at two replicas; show the actual result, do not fabricate scaling.

## Part 6 - drift and cost
```bash
pip install -r requirements-mlops.txt
python drift/drift_report.py
```
Open `reports/drift_report.html`. Complete `COST.md` with actual region-specific calculator totals before recording.

## Memory / laptop stability
The API pods request 256 MiB each and have 512 MiB limits. Prometheus requests 400 MiB; Alertmanager requests 64 MiB. The instructor's monitoring values disable several control-plane exporters to reduce local memory. Do not run multiple clusters or duplicate monitoring stacks. Use `kubectl get pods -A` and `docker stats` to identify pressure. The 6 GB Minikube setting is recommended by the instructor; 4 GB is a fallback, not a guarantee that every component will fit.
