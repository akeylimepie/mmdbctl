ARG MMDBCTL_VERSION

FROM alpine:latest

ARG MMDBCTL_VERSION

RUN set -eux; \
  case "$(apk --print-arch)" in \
    x86_64)  ARCH=amd64 ;; \
    aarch64) ARCH=arm64 ;; \
    armv7) ARCH=arm ;; \
    x86)     ARCH=386 ;; \
    *) echo "Unsupported arch: $(apk --print-arch)"; exit 1 ;; \
  esac; \
  wget https://github.com/ipinfo/mmdbctl/releases/download/mmdbctl-${MMDBCTL_VERSION}/mmdbctl_${MMDBCTL_VERSION}_linux_${ARCH}.tar.gz; \
  tar -xvf mmdbctl_${MMDBCTL_VERSION}_linux_${ARCH}.tar.gz; \
  rm mmdbctl_${MMDBCTL_VERSION}_linux_${ARCH}.tar.gz; \
  mv mmdbctl_${MMDBCTL_VERSION}_linux_${ARCH} /usr/local/bin/mmdbctl
