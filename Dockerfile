FROM nginx:1.27-alpine

# Build context is the REPOSITORY ROOT (see .github/workflows/ci.yml), so that the version
# below can be read from the same package.json the CI publishes the image tag from.
COPY images/ok-island/nginx.conf /etc/nginx/conf.d/default.conf
COPY images/ok-island/ok-island.html /usr/share/nginx/html/ok-island.html

# The page reports the version it was built from. Without it, a deploy that silently left
# the previous image running looks identical to one that worked.
COPY package.json /tmp/package.json
RUN sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' /tmp/package.json \
      > /usr/share/nginx/html/version.txt \
    && rm /tmp/package.json \
    && test -s /usr/share/nginx/html/version.txt

EXPOSE 8080

# This image logs to stdout/stderr, so boot and request lines reach the VM console and show
# up against the deployment.
CMD ["nginx", "-g", "daemon off;"]
