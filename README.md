# ok-island

A small test image for an island. It serves one page that shows **ok-island** and the
version it was built from. Use it to check that a registry, a deployment and an island work
together.

| Image | Published as |
|---|---|
| `ok-island` | `ghcr.io/<owner>/ok-island` |

`<owner>` is the GitHub account that owns this repository, in lower case.

## What the image does

- Listens on port **8080**, on IPv4 and on IPv6.
- Answers `GET /healthz` with 200 and the text `ok`.
- Serves the page at `/` and the version at `/version.txt`.
- Logs to stdout and stderr.

## How it is built

The workflow in `.github/workflows/ci.yml` runs on every push to `main`:

1. It builds the image.
2. It tests the image: `/healthz`, the page, the version, and the IPv6 socket.
3. It pushes the image to `ghcr.io/<owner>/ok-island`, tagged with the version and with `latest`.

A pull request runs steps 1 and 2 only. Nothing is pushed.

The workflow uses its own `GITHUB_TOKEN`. No other secret is needed.

## Releasing a new version

1. Change the page or the image.
2. Raise `version` in `package.json`.
3. Merge to `main`.

The image tag comes from `version` in `package.json`, not from git tags.

## Run it on your machine

```bash
docker build -f images/ok-island/Dockerfile -t ok-island .
docker run --rm -p 8080:8080 ok-island
# open http://localhost:8080
```
