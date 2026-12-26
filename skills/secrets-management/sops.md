# SOPS

Template: `templates/sops.yaml`.

```bash
sops encrypt -i secrets/prod/db.yaml
sops edit secrets/prod/db.yaml
sops updatekeys secrets/prod/db.yaml && sops rotate -i secrets/prod/db.yaml   # when someone leaves
```

Someone who had the key can still read the old commits. When they leave, change the secrets too.
