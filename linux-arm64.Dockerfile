# syntax=docker/dockerfile:1
# check=skip=InvalidDefaultArgInFrom
ARG UPSTREAM_IMAGE
ARG UPSTREAM_TAG_SHA

FROM ${UPSTREAM_IMAGE}:${UPSTREAM_TAG_SHA}
EXPOSE 3003
ARG IMAGE_STATS
ENV IMAGE_STATS=${IMAGE_STATS} WEBUI_PORTS="3003/tcp"

ARG VERSION
RUN zipfile="/tmp/app.zip" && curl -fsSL -o "${zipfile}" "https://github.com/jamcalli/Pulsarr/releases/download/v${VERSION}/pulsarr-v${VERSION}-linux-arm64.zip" && unzip -q "${zipfile}" -d "${APP_DIR}" && rm "${zipfile}" && \
    mv "${APP_DIR}/pulsarr-v${VERSION}-linux-arm64" "${APP_DIR}/bin" && \
    chmod -R u=rwX,go=rX "${APP_DIR}"

COPY root/ /
RUN find /etc/s6-overlay/s6-rc.d -name "run*" -execdir chmod +x {} +
