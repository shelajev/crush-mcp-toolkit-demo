#!/bin/sh

# Use envsubst to replace placeholders with environment variables
envsubst < /root/.config/crush/crush.json.template > /root/.config/crush/crush.json
envsubst < /root/.local/share/crush/crush.json.template > /root/.local/share/crush/crush.json

# Now that the config is updated, run the main application
exec "$@"