FROM mongo:7-jammy

# Set the default database name
ENV MONGO_INITDB_DATABASE=lms

# Document the default MongoDB port
EXPOSE 27017


# Configure the container health check
HEALTHCHECK --interval=10s --timeout=5s --start-period=10s --retries=10 \
  CMD mongosh --quiet --eval "quit(db.adminCommand('ping').ok ? 0 : 2)"