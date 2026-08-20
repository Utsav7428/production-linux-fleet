FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Kolkata

RUN apt-get update && \
    apt-get install -y \
        openssh-server \
        python3 \
        sudo \
        curl \
        wget \
        git \
        vim \
        htop \
        unzip \
        ca-certificates \
        tzdata && \
    ln -sf /usr/share/zoneinfo/$TZ /etc/localtime && \
    echo $TZ > /etc/timezone && \
    mkdir -p /run/sshd && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash deploy && \
    mkdir -p /opt/apps && \
    chown deploy:deploy /opt/apps

RUN echo 'root:DevOps123!' | chpasswd

RUN sed -i 's/^#\?PermitRootLogin .*/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/^#\?PasswordAuthentication .*/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
