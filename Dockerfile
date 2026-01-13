# Test Dockerfile for Trivy scanning
FROM alpine:3.18

# Install some packages
RUN apk add --no-cache \
    curl \
    ca-certificates

# Create a non-root user
RUN addgroup -g 1000 appuser && \
    adduser -D -u 1000 -G appuser appuser

WORKDIR /app

# Copy application files
COPY --chown=appuser:appuser . /app

USER appuser

CMD ["sh"]
