# PropertySphere
Educational rental management demo. Use synthetic data only. Payments and contract confirmation are simulations.

## Windows setup
Start Docker Desktop. In PowerShell inside this folder: `Copy-Item .env.example .env`; `docker compose up -d --build`; `docker compose ps`. Open http://localhost:13100. All demo accounts use PropertyDemo123!: tenant, tenant2, owner, owner2, broker, facility, admin. Never deploy these shared credentials publicly.

## Tests
`docker compose exec api npm test` and `docker compose run --rm analytics pytest -q`. Tests create synthetic rows. Do not delete volumes to rerun tests.

## Architecture
Browser -> Express -> PostgreSQL; Express -> FastAPI for metrics. Redis container is reserved, not used for jobs. PostgreSQL exclusion constraint prevents overlapping leases; half-open date intervals allow adjacent leases. Unit and application locks serialize activation; rent schedule and lease commit atomically. Payment retry returns the same reference. Direct parameterized SQL chosen to make constraints and transactions explicit. Monthly schedule uses PostgreSQL calendar-month increments, no proration. Availability refers to today, not a requested future period.

## Assessment mapping (implementation is not certified)
1. Responsive UI and role-specific tabs; missing full listing detail and formal UI tests.
2. Core endpoints; renewal, deposits and document APIs incomplete.
3. Units, applications, leases, rent, inquiries, maintenance and document schema; separate property/listing history/occupants incomplete.
4. JWT and resource ownership; refresh/revocation and document authorization missing.
5. Occupancy, collections, arrears and maintenance cost; yield and valuation missing.
6. City/budget filters and separate Haversine endpoint; integrated radius search missing.
7. Application approval and atomic lease activation, rent schedule, maintenance resolution; renewal and assignment missing.
8. Local simulated payment and contract only; external integrations missing.
9. Five compose services; worker and comprehensive health checks missing.
10. Git instructions; actual PR/review/protection evidence required.
11. CI workflow included; scan/staging/release and run evidence required.
12. Core API and Python tests included; actual execution and broader tests required.
13. Endpoint reference in docs; full OpenAPI/Postman incomplete.
14. Local loopback bindings only; HTTPS hosting, backup/restore and monitoring required.
15. Overlap and duplicate regression scenarios included; incident investigation evidence required.

## Git
Create repository propertysphere; git init; git add .; git commit -m "PropertySphere core"; git branch -M main; git remote add origin YOUR_REPO_URL; git push -u origin main. Verify .env is ignored. Check Actions and capture results.
