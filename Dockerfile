FROM golang:1.25

# Install dependencies
RUN apt-get update && \
    apt-get install -y wget ca-certificates gettext-base

# Install ttyd
RUN case $(uname -m) in \
    x86_64) TTYD_ARCH=x86_64 ;; \
    aarch64) TTYD_ARCH=aarch64 ;; \
    *) echo "Unsupported architecture: $(uname -m)"; exit 1 ;; \
    esac && \
    wget https://github.com/tsl0922/ttyd/releases/download/1.7.7/ttyd.${TTYD_ARCH} \
    -O /usr/local/bin/ttyd && \
    chmod +x /usr/local/bin/ttyd

# Install latest crush from source
RUN go install github.com/charmbracelet/crush@latest

# Expose ttyd port
EXPOSE 7681

# Set default entrypoint to run crush via ttyd
ENTRYPOINT ["/start.sh"]
CMD ["/usr/local/bin/ttyd", "-W", "/go/bin/crush"]

COPY ./crush.json /root/.config/crush/crush.json.template
COPY ./local-share-crush.json /root/.local/share/crush/crush.json.template
COPY ./start.sh /start.sh
RUN chmod +x /start.sh

WORKDIR /app
RUN touch CRUSH.md