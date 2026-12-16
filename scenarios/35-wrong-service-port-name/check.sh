kubectl -n shop get svc api -o jsonpath='{.spec.ports[0].targetPort}' | grep -qx http &&
kubectl -n shop get endpointslices -l kubernetes.io/service-name=api \
  -o jsonpath='{.items[*].endpoints[*].conditions.ready}|{.items[*].ports[*].port}' | grep -qx 'true true|' &&
kubectl -n shop logs deploy/loadgen --tail=1 | grep -q -- 'GET /api/items -> 502$'
