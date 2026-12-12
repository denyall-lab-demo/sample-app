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
branch → pull request → checks: test, image build
       → squash merge to main → test → ghcr.io/<org>/sample-app:<sha>
       → deploy/sample-app in <org>/deployment → pull request "deploy: sample-app <sha>" → Argo CD
```

## Working with pull requests

Nobody pushes to `main`, people included. A change is a branch and a pull
request; the `test` and `image` checks must pass; it is squash-merged, so the
pull request title becomes the commit. Only the merge publishes an image and
deploys it: a pull request builds the image but never pushes it, and CI runs
with read-only permissions there.

```sh
git switch -c feat/greeting
# edit main.go, then
go test ./...
git commit -am "feat: greeting" && git push -u origin feat/greeting
gh pr create --fill
gh pr checks --watch
gh pr merge --squash --delete-branch
```

GitHub does not copy rules from a template: protect `main` of your copy with
`./lab protect sample-app deployment` in k8s-lab (a ruleset: pull request
required, squash only, required checks, no force push).

| Setting | Where | What |
| --- | --- | --- |
| `DEPLOY_KEY` secret | this repository | Created by `./lab deploy-key sample-app`; CI uses it only to push `deploy/sample-app` to the deployment repository, whose `promote` workflow opens the pull request |
| `DEPLOYMENT_REPO` variable | optional | Default `<org>/deployment` |
| `RUNS_ON` variable | this repository, optional | `self-hosted` to use the lab's runners (private repositories only; an organization variable does not reach private repositories on the free plan) |

Run locally: `go test ./... && go run .` then `curl localhost:8080`.

## License

[Apache-2.0](LICENSE)
