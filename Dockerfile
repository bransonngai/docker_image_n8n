# Optional: Custom Dockerfile if you need to extend n8n
# For most cases, the docker-compose.yml using the official image is sufficient

FROM n8nio/n8n:latest

# Add any custom packages or configurations here if needed
# USER root
# RUN apk add --update --no-cache <package-name>
# USER node

# The official image already handles everything needed
