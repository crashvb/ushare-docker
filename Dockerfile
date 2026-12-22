FROM crashvb/supervisord:202612221604@sha256:c34c3308e38aeea845695ff009b75200fa7d03b8adb0697c09f08971f34ae560
ARG org_opencontainers_image_created=undefined
ARG org_opencontainers_image_revision=undefined
LABEL \
	org.opencontainers.image.authors="Richard Davis <crashvb@gmail.com>" \
	org.opencontainers.image.base.digest="sha256:c34c3308e38aeea845695ff009b75200fa7d03b8adb0697c09f08971f34ae560" \
	org.opencontainers.image.base.name="crashvb/supervisord:202612221604" \
	org.opencontainers.image.created="${org_opencontainers_image_created}" \
	org.opencontainers.image.description="Image containing ushare." \
	org.opencontainers.image.licenses="Apache-2.0" \
	org.opencontainers.image.source="https://github.com/crashvb/ushare-docker" \
	org.opencontainers.image.revision="${org_opencontainers_image_revision}" \
	org.opencontainers.image.title="crashvb/ushare" \
	org.opencontainers.image.url="https://github.com/crashvb/ushare-docker"

# Install packages, download files ...
RUN docker-apt ushare

# Configure: ushare
ENV \
	USHARE_ARGS="--no-telnet --no-web" \
	USHARE_DIR=/media \
	USHARE_IFACE=eth0 \
	USHARE_NAME=uShare \
	USHARE_PORT=49200 \
	USHARE_TELNET_PORT=1337

# Configure: supervisor
COPY supervisord.ushare.conf /etc/supervisor/conf.d/ushare.conf

# Configure: healthcheck
COPY healthcheck.ushare /etc/healthcheck.d/ushare

EXPOSE 1337/tcp 1900/udp 49200/tcp

VOLUME ${USHARE_DIR}
