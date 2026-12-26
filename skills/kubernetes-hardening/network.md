# Network policies

Template: `templates/networkpolicy.yaml`.

- Blocking egress without the DNS rule breaks every name lookup.
- A CNI without support accepts the policies and enforces nothing. Test with a real connection.
- In `from`, two selectors in one item mean "and", two items mean "or".
- Block the cloud metadata address, `169.254.169.254`, for pods that do not need it.
