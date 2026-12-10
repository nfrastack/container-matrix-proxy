# SPDX-FileCopyrightText: © 2026 Nfrastack <code@nfrastack.com>
#
# SPDX-License-Identifier: MIT

ARG \
    BASE_IMAGE \
 \
    GIT_SHA
FROM ${BASE_IMAGE}

LABEL \
        org.opencontainers.image.title="Matrix Proxy" \
        org.opencontainers.image.description="Proxy to your Matrix Homeserver" \
        org.opencontainers.image.url="https://hub.docker.com/r/nfrastack/matrix-proxy" \
        org.opencontainers.image.documentation="https://github.com/nfrastack/container-matrix-proxy/blob/main/README.md" \
        org.opencontainers.image.source="https://github.com/nfrastack/container-matrix-proxy.git" \
        org.opencontainers.image.authors="Nfrastack <code@nfrastack.com>" \
        org.opencontainers.image.vendor="Nfrastack <https://www.nfrastack.com>" \
        org.opencontainers.image.licenses="MIT"

COPY CHANGELOG.md LICENSE README.md build-rules /usr/src/container/

ENV \
    IMAGE_NAME="nfrastack/matrix-proxy" \
    IMAGE_REPO_URL="https://github.com/nfrastack/container-matrix-proxy/"

RUN echo "" && \
    set -a && \
    BUILD_ENV=" \
                NGINX_SITE_ENABLED=matrix_proxy \
                NGINX_CREATE_SAMPLE_HTML=FALSE \
              "\
              && \

    nfx build log image && \
    sed -i "s|{{NGINX_CLIENT_BODY_BUFFER_SIZE}}|30M|g" /container/data/nginx/templates/server/http-client.template && \
    nfx package update && \
    nfx package upgrade && \
    nfx package cleanup && \
    nfx build sbom snapshot

COPY rootfs /


