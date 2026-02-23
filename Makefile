RELEASE_NAME=fleetdm-local
NAMESPACE=fleetdm-local
CHART_PATH=./fleetdm-local
LOCAL_PORT=8080
FLEET_SVC_PORT=8080

cluster:
	kind create cluster --name $(RELEASE_NAME) --config cluster-config.yaml
install:
	helm dependency update $(CHART_PATH) && helm upgrade --install $(RELEASE_NAME) $(CHART_PATH) -n $(NAMESPACE) --create-namespace
expose:
	kubectl port-forward svc/$(RELEASE_NAME)-service $(LOCAL_PORT):$(FLEET_SVC_PORT) -n $(NAMESPACE)
cleanup:
	kind delete cluster --name $(RELEASE_NAME)

.PHONY: cluster cleanup install expose
