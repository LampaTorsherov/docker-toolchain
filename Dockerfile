ARG DEBIAN_RELEASE=bookworm

FROM buildpack-deps:${DEBIAN_RELEASE}

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get upgrade -y && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        # Build toolchain
        build-essential \
        binutils \
        pkg-config \
        cmake \
        ninja-build \
        meson \
        autoconf \
        automake \
        libtool \
        nasm \
        yasm \
        bison \
        flex \
        python3 \
        # Debugging and diagnostics
        gdb \
        strace \
        ltrace \
        patchelf \
        # Kerberos, LDAP, authentication
        libkrb5-dev \
        krb5-config \
        krb5-user \
        libldap-dev \
        libsasl2-dev \
        libsasl2-modules-gssapi-mit \
        libpam0g-dev \
        # Cryptography and TLS
        libssl-dev \
        libgnutls28-dev \
        libgcrypt20-dev \
        libsodium-dev \
        nettle-dev \
        libnss3-dev \
        # Networking
        libcurl4-openssl-dev \
        libssh-dev \
        libssh2-1-dev \
        libnghttp2-dev \
        libpcap-dev \
        libevent-dev \
        libuv1-dev \
        # Compression and archives
        zlib1g-dev \
        libbz2-dev \
        liblzma-dev \
        liblz4-dev \
        libzstd-dev \
        libbrotli-dev \
        libsnappy-dev \
        libarchive-dev \
        # Databases and messaging
        libpq-dev \
        libsqlite3-dev \
        libmariadb-dev \
        unixodbc-dev \
        libhiredis-dev \
        librdkafka-dev \
        liblmdb-dev \
        librocksdb-dev \
        # Text, encoding and serialization
        libxml2-dev \
        libxslt1-dev \
        libexpat1-dev \
        libyaml-dev \
        libicu-dev \
        libpcre2-dev \
        libonig-dev \
        libprotobuf-dev \
        protobuf-compiler \
        # Images, fonts and documents
        libjpeg-dev \
        libpng-dev \
        libtiff-dev \
        libwebp-dev \
        libfreetype-dev \
        libfontconfig1-dev \
        libharfbuzz-dev \
        libpoppler-cpp-dev \
        libmagic-dev \
        # Linux APIs and system integration
        linux-libc-dev \
        libsystemd-dev \
        libudev-dev \
        libdbus-1-dev \
        libcap-dev \
        libseccomp-dev \
        libmount-dev \
        libblkid-dev \
        libfuse3-dev \
        libaio-dev \
        liburing-dev \
        libbpf-dev \
        libelf-dev \
        libnuma-dev \
        # General-purpose libraries
        libffi-dev \
        libgmp-dev \
        libmpfr-dev \
        libmpc-dev \
        libncurses-dev \
        libreadline-dev \
        libedit-dev \
        uuid-dev \
        # Utilities
        jq \
        zip \
        unzip \
        rsync \
        patch \
        file \
        gettext \
        openssl \
        tzdata \
        ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
