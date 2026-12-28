FROM nginx
ARG TARGETARCH
ADD --chmod=755 https://github.com/jqlang/jq/releases/latest/download/jq-linux-$TARGETARCH /usr/local/bin/jq
RUN jq --version && rm /usr/local/bin/jq
RUN curl -fLo /usr/local/bin/jq https://github.com/jqlang/jq/releases/latest/download/jq-linux-$(dpkg --print-architecture) && chmod +x /usr/local/bin/jq && jq --version
