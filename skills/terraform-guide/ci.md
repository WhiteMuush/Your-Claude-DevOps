# CI and drift

Plan on the pull request with a read-only identity, apply after merge with another one, both through OIDC. Apply the plan that was reviewed. A nightly `plan -detailed-exitcode` finds drift: 0 none, 2 changes, 1 error.

`prevent_destroy = true` on databases and storage, plus the deletion lock of the cloud: the first one disappears with the block of code.
