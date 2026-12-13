# The relay as CI ships it: the release's own linux-x64 binary, built and
# tested by the release workflow, on the same Ubuntu the release builds on
# (its glibc must be at least the build's). Build context: a
# directory holding `kage-relay`.
FROM ubuntu:24.04
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates \
 && rm -rf /var/lib/apt/lists/*
COPY kage-relay /usr/local/bin/kage-relay
# Keys, the store and owed.json live in the volume, owned by the host's
# kage user (the compose file runs the container as that uid).
WORKDIR /data
ENTRYPOINT ["/usr/local/bin/kage-relay"]
