FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    apache2 \
    curl \
    vim \
    net-tools \
    procps \
    tar \
    gzip \
    bc \
    && apt-get clean

WORKDIR /app

COPY scripts/ /app/scripts/
COPY source/ /app/source/

RUN chmod +x /app/scripts/*.sh

RUN mkdir -p /app/logs /app/backups /app/evidencias

EXPOSE 80

CMD ["apache2ctl", "-D", "FOREGROUND"]