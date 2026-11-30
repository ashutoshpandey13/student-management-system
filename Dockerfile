FROM registry.access.redhat.com/ubi9/python-312-minimal:latest

# Switch to root to patch the OS packages
USER 0
# Update OS packages and clean caches
RUN microdnf update -y --nodocs && microdnf clean all && rm -rf /var/cache/yum /var/cache/dnf

# Set working directory
WORKDIR /app

# Copy requirements file
# Make the file readable by the non-root user
COPY --chown=1001:0 requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
# Make the file readable by the non-root user
COPY --chown=1001:0 app.py .

# Run as the non-root user
USER 1001

# Expose port 5000
EXPOSE 5000

# Set environment variables
ENV FLASK_APP=app.py
ENV PYTHONUNBUFFERED=1

# Run the application
CMD ["python", "app.py"]
