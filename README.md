# sample-app

The smallest service for the [k8s-lab](https://github.com/denyall-dev/k8s-lab)
CI/CD pipeline: a Go HTTP server (`/` returns its version, `/healthz`), tests,
a distroless non-root image, and a workflow that builds, publishes and deploys it
through GitOps.

Use it as a template: **Use this template → Create a new repository** in your
own organization, next to your copy of
[deployment](https://github.com/denyall-dev/deployment). The whole setup is in
k8s-lab's [docs/cicd.md](https://github.com/denyall-dev/k8s-lab/blob/main/docs/cicd.md).

```
push to main → test → ghcr.io/<org>/sample-app:<sha> → commit to <org>/deployment → Argo CD
```

| Setting | Where | What |
| --- | --- | --- |
| `DEPLOY_KEY` secret | this repository | Created by `./lab deploy-key sample-app`: write access to the deployment repository only |
| `DEPLOYMENT_REPO` variable | optional | Default `<org>/deployment` |
| `RUNS_ON` variable | optional | `self-hosted` to use the lab's runners (private repositories only) |

Run locally: `go test ./... && go run .` then `curl localhost:8080`.

## License

[Apache-2.0](LICENSE)
