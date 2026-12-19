# Day 18 — Failure Simulation & Recovery

## Objective

Validate application resilience by simulating a PostgreSQL outage, observing backend health-check failures, and verifying recovery after the database restarts.

## Environment

- Docker Compose
- Node.js / Express backend
- PostgreSQL 16
- Prometheus
- Grafana

## Failure Simulation

1. Verified the backend and PostgreSQL were healthy.
2. Confirmed both Prometheus targets were UP.
3. Stopped PostgreSQL:

   ```bash
   docker stop cloudforge-postgres

## Recovery Verification

1. Restarted PostgreSQL using Docker Compose.
2. Confirmed PostgreSQL returned to healthy status.
3. Verified the backend database health endpoint:
   - GET /api/db-health
   - HTTP 200 OK
   - PostgreSQL connected successfully.
4. Verified Prometheus targets:
   - dispatchops-backend: UP
   - prometheus: UP

## Results

- PostgreSQL outage successfully simulated.
- Backend database connectivity failure detected.
- Backend recovered after PostgreSQL restart.
- Monitoring targets returned to UP status.

## Conclusion

The local CloudForge environment demonstrated basic failure detection,
service recovery, database health monitoring, and Prometheus target
verification without using paid cloud infrastructure.