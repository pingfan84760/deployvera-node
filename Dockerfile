# Render node image (spec route B): official xray binary copied onto Alpine (has shell).
FROM ghcr.io/xtls/xray-core:latest AS xray
FROM alpine:3.20
WORKDIR /app
RUN apk add --no-cache ca-certificates curl
COPY --from=xray /usr/local/bin/xray /usr/local/bin/xray
COPY entrypoint.sh /entrypoint.sh
RUN chmod 755 /entrypoint.sh
EXPOSE 10000
ENTRYPOINT ["/entrypoint.sh"]
