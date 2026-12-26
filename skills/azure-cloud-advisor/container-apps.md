# Container Apps

```bash
RG=rg-shop-prod LOCATION=westeurope ACR=acmeregistry
az group create -n "$RG" -l "$LOCATION"
az identity create -g "$RG" -n id-shop-api
ID=$(az identity show -g "$RG" -n id-shop-api --query id -o tsv)
PRINCIPAL=$(az identity show -g "$RG" -n id-shop-api --query principalId -o tsv)
az role assignment create --assignee-object-id "$PRINCIPAL" --assignee-principal-type ServicePrincipal \
  --role AcrPull --scope "$(az acr show -n "$ACR" --query id -o tsv)"
az containerapp env create -g "$RG" -n cae-shop -l "$LOCATION"
az containerapp create -g "$RG" -n shop-api --environment cae-shop \
  --image "$ACR.azurecr.io/shop/api:1.4.0" --user-assigned "$ID" \
  --registry-server "$ACR.azurecr.io" --registry-identity "$ID" \
  --target-port 8080 --ingress internal --min-replicas 1 --max-replicas 10
```

- A user-assigned identity exists before the application, so it can pull the first image. A system-assigned one cannot.
- `--ingress external` only for what the public must reach.
- `--min-replicas 0` saves money and adds a cold start.
- The CLI is for a trial. Production goes through Bicep or Terraform: `terraform-guide`.

Zero-downtime release: deployment slots on App Service (`az webapp deployment slot swap`), revisions with traffic split on Container Apps.
