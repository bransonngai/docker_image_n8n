# n8n Multi-Machine Docker Setup

This setup allows multiple machines to run n8n while sharing the same PostgreSQL database.

## Important Configuration Notes

### Shared Components
- **PostgreSQL Database**: All machines connect to the same database at `xxx.xxx.xxx.xxx:5432`
- **Encryption Keys**: **CRITICAL** - All machines MUST use identical `N8N_ENCRYPTION_KEY` and `N8N_USER_MANAGEMENT_JWT_SECRET`

### Per-Machine Components
- **Redis**: Each machine runs its own Redis instance for queue management
- **n8n Data Volume**: Each machine has its own local data volume

## Prerequisites

1. Docker and Docker Compose installed
2. Network access to PostgreSQL server (xxx.xxx.xxx.xxx:5432)
3. PostgreSQL database `n8ndb` already created with user `n8nuser`

## Setup Instructions

### 1. Update Environment Variables

Edit the `.env` file and update:
- Replace `xxx` in `N8N_ENCRYPTION_KEY` with your actual encryption key
- Replace `xxx` in `N8N_USER_MANAGEMENT_JWT_SECRET` with your actual JWT secret
- **IMPORTANT**: Copy the SAME keys to ALL machines!

### 2. Start n8n

```cmd
docker-compose up -d
```

### 3. View Logs

```cmd
docker-compose logs -f n8n
```

### 4. Stop n8n

```cmd
docker-compose down
```

## Accessing n8n

Open your browser and navigate to:
```
http://localhost:5679
```

Or from another machine on your network:
```
http://<machine-ip>:5679
```

## Multiple Machines Setup

To run this on multiple machines:

1. **Copy this entire folder** to each machine
2. **Ensure the `.env` file has IDENTICAL encryption keys** on all machines
3. Run `docker-compose up -d` on each machine
4. Each instance will share:
   - User accounts
   - Workflows
   - Credentials (encrypted with the shared key)
   - Execution history

## Security Considerations

1. **Generate Strong Keys**: Replace `xxx` with strong random strings (at least 32 characters)
   ```cmd
   # Generate on Linux/Mac/WSL:
   openssl rand -base64 32
   ```

2. **Firewall**: Ensure PostgreSQL server only accepts connections from trusted IPs

3. **HTTPS**: Consider using a reverse proxy (nginx/traefik) with SSL for production

## Troubleshooting

### Connection Issues
```cmd
# Test PostgreSQL connectivity
docker run --rm -it postgres:15 psql -h xxx.xxx.xxx.xxx -U n8nuser -d n8ndb
```

### View Container Status
```cmd
docker-compose ps
```

### Reset Everything (Caution: Loses local data)
```cmd
docker-compose down -v
docker-compose up -d
```

## Configuration Options

You can modify these in `.env`:

- `N8N_PORT`: Change the port n8n listens on (default: 5679)
- `N8N_RUNNERS_ENABLED`: Enable/disable task runners (default: false)
- Database settings: Update if your PostgreSQL config changes
