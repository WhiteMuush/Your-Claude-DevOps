# Find why a pod fails

Follow this order. It answers most cases in four commands.

```bash
kubectl get pods -n shop -o wide
kubectl describe pod api-7d9 -n shop          # State, Last State, Exit Code, Events
kubectl logs api-7d9 -n shop --previous       # the container that died, not the new one
kubectl get events -n shop --sort-by=.lastTimestamp | tail -20
```

| What you see | Usual cause | Next step |
|---|---|---|
| `Pending` | Not enough requests free, taint, unbound volume | The scheduler says why in the events |
| `ImagePullBackOff` | Wrong name or tag, missing `imagePullSecrets`, registry limit | Read the exact error in the events |
| `CreateContainerConfigError` | ConfigMap, Secret or key missing | `kubectl get configmap,secret -n shop` |
| `CrashLoopBackOff` | The application stops | `logs --previous`, then the exit code |
| Exit code 137, `OOMKilled` | Above the memory limit | Measure, then fix the leak or raise the limit |
| Exit code 137, not `OOMKilled` | Killed after a failed liveness probe or a slow stop | Look for `Unhealthy` in the events |
| Exit code 1 or 2 | Application error, often configuration | Logs |
| Exit code 126 or 127 | Command not executable or not found | Check `command` and the architecture of the image |
| `Running` but not `Ready` | Readiness probe fails | Test the path from inside the pod |
| `Terminating` for a long time | Finalizer, or lost node | Find who owns the finalizer before removing it |
| `Evicted` | Disk or memory pressure on the node | `kubectl describe node` |

**A Service does not answer:** `kubectl get endpointslices -n shop -l kubernetes.io/service-name=api`. Empty means that the selector does not match or that no pod is ready. Filled means a wrong `targetPort` or a NetworkPolicy.

**Image without a shell:** `kubectl debug -it api-7d9 -n shop --image=busybox:1.37 --target=api`.

**After a deployment:** `kubectl rollout status`, then `kubectl rollout undo deployment/api -n shop`. With Argo CD, revert in Git instead.

Change one thing at a time, and write what proved the cause. Deleting the pod often hides the problem and its logs.
