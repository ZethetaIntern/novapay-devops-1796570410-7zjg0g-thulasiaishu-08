
# NovaPay Digital Bank – DevOps & Cloud Assessment

## 1. Project Overview

NovaPay is a fictional digital banking application. This project demonstrates a CI/CD pipeline designed to improve deployment reliability, application security and release speed.

The solution uses Docker, Jenkins, GitHub, automated testing, security scanning and Nginx-based deployment strategies.

## 2. Technology Stack

- Source Control: Git and GitHub
- CI/CD: Jenkins
- Frontend: React and Vite
- Backend: Node.js and Express
- Containerization: Docker and Docker Compose
- SAST: Semgrep
- Dependency Security: npm audit
- DAST: OWASP ZAP
- Policy Validation: Conftest and Rego
- Reverse Proxy: Nginx
- Database Migration Strategy: PostgreSQL SQL scripts

## 3. CI/CD Pipeline Stages

| Stage | Implementation |
|---|---|
| Source Control | GitHub repository |
| Build | Docker image build |
| Unit Testing | Jest and Supertest |
| Dependency Scanning | npm audit |
| SAST | Semgrep |
| Container Scanning | Trivy stage configured but currently skipped |
| Integration Testing | Backend health endpoint test |
| DAST | OWASP ZAP baseline scan |
| Policy Gate | Conftest and Rego |
| Deployment Verification | HTTP health check |

## 4. Blue-Green Deployment

Two backend environments are maintained:

- Blue: Current stable version
- Green: New deployment version

Nginx routes application requests to the selected backend.

Deployment procedure:
1. Keep Blue running.
2. Start and verify Green.
3. Update the Nginx upstream configuration.
4. Validate the configuration using nginx -t.
5. Apply changes using nginx -s reload.
6. Verify the application health endpoint.

Rollback is performed by switching Nginx traffic back to Blue.

## 5. Canary Deployment

Canary traffic distribution is configured using Nginx upstream weights:

- Blue: 90%
- Green: 10%

The canary script checks Green backend health. If Green fails its health check, the script changes the host Nginx configuration to route traffic to Blue and reloads Nginx.

This is a local demonstration of health-check-based rollback, not a production traffic-management system.

## 6. Database Expand-Contract Strategy

Three migration scripts demonstrate the approach:

1. Expand: Add new columns while retaining existing columns.
2. Backfill: Copy existing data into the new columns.
3. Contract: Remove old columns only after the updated application is stable.

The SQL scripts are illustrative and have not been executed against a live database.

## 7. Security and Compliance Controls

| Control Area | Demonstration |
|---|---|
| Secure coding | Semgrep SAST |
| Dependency security | npm audit |
| Container security | Trivy stage prepared; currently skipped |
| Dynamic security testing | OWASP ZAP baseline |
| Deployment policy | Conftest and Rego |
| Access separation | Jenkins deployment approval and role separation documented as a production requirement |
| Change tracking | Git commit history and Jenkins build history |

### RBI and PCI-DSS Alignment

The pipeline demonstrates selected security and operational controls relevant to:

- RBI IT and information-security expectations
- PCI-DSS v4.0 secure software development and vulnerability management

This project does not establish regulatory compliance or certification. A real bank would require formal control assessment, evidence, access reviews, audit trails and independent validation.

## 8. Availability and Reliability

The deployment design demonstrates:
- Health checks
- Blue-Green deployment
- Canary traffic routing
- Rollback procedure
- Graceful Nginx reload

The five-nines availability objective (99.999%) is a target, not a measured result of this local lab. Production availability would require multi-zone infrastructure, monitoring, disaster recovery and service-level measurements.

## 9. Project Limitations

- Implemented as a local Docker-based lab.
- Kubernetes orchestration is not implemented.
- Trivy container scanning is currently skipped in Jenkins.
- Database migrations are illustrative SQL scripts, not live database migrations.
- RBI and PCI-DSS controls are mapped for demonstration, not certified.
- Production segregation-of-duties approval workflow remains a deployment requirement.

## 10. Conclusion

This project demonstrates an automated CI/CD workflow with application testing, security checks, policy validation, Blue-Green deployment, Canary traffic routing, health checks and rollback.

The implementation provides a foundation for extending the solution to production cloud infrastructure.
