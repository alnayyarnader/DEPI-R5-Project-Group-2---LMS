# 📎 Project Name

**LMS — Learning Management System**

*Digital Egypt Pioneers Initiative (DEPI) graduation project*

## 📌 Project Overview

LMS is a multi-role learning platform for students, parents, instructors and administrators. It connects learning content, sessions, tasks, exams, feedback and progress tracking in one application.

The graduation project applies DevOps practices to that application through automated infrastructure provisioning, host configuration, container packaging, Kubernetes deployment and monitoring on AWS.

**Implementation status:** Application code, automated tests, GitHub Actions CI workflows and Dockerfiles are present. Terraform/S3, Ansible, Kubernetes on AWS EC2, and Prometheus/Alertmanager/Grafana are the agreed implementation target.

![LMS Project Overview](LMS_Project_Infograph.png)

## 👥 Team Members

| # | Member |
| --- | --- |
| 1 | Nader Mohamed |
| 2 | Youssef Emad Hussin |
| 3 | Omar Mohamed |
| 4 | Islam Mselhy |
| 5 | Mohamed Elashry |
| 6 | Mohamed Nader |

## 🎓 Instructor

**أبو بكر (Abu Bakr)**

## ⚒️ Technologies Used

| Area | Technology | Role |
| --- | --- | --- |
| Frontend | React 19, Vite | Build the learning interface as static assets. |
| Frontend serving | Nginx | Serve the frontend and provide the configured HTTPS/proxy entry point. |
| Backend | Node.js 22, Express 5 | Run the REST API and application services. |
| Real-time communication | Socket.IO | Deliver live application events. |
| Database | MongoDB, Mongoose | Persist users, learning content, submissions and progress. |
| Files and email | Cloudinary, Nodemailer/SMTP | Handle uploaded files and email-dependent workflows. |
| Testing | Jest, Supertest, Vitest, Testing Library | Verify backend and frontend behaviour. |
| Packaging | Docker | Package application components into versioned images. |
| Continuous integration | GitHub Actions | Run automated checks; extend into release automation. |
| Infrastructure | Terraform, AWS EC2 | Provision the target compute infrastructure. |
| Remote infrastructure state | AWS S3 | Store Terraform state separately from application data. |
| Configuration management | Ansible | Configure EC2 and automate Kubernetes setup and deployments. |
| Orchestration | Kubernetes | Run application and monitoring workloads on EC2. |
| Monitoring | Prometheus, Grafana, Alertmanager | Collect metrics, display dashboards and route alerts. |

## 🎯 Project Objectives

- Deliver a connected learning experience with clear roles, feedback and progress visibility.
- Reduce manual infrastructure setup and configuration drift through Terraform and Ansible.
- Provision AWS EC2 infrastructure with Terraform state stored in an S3 remote backend.
- Configure the EC2 instance and automate Kubernetes setup and application/monitoring deployment with Ansible.
- Package the application into versioned Docker images and verify changes through GitHub Actions.
- Deploy Nginx, the backend and MongoDB as a three-tier Kubernetes application with persistent database storage.
- Make application and cluster health visible through Prometheus, Grafana and Alertmanager.
- Verify deployment health, preserve secrets, and document rollback and recovery procedures.

## 📦 Project Scope

### Application

Bring sessions, tasks, exams, schedules, communication and progress tracking into one platform. Instructors organise learning and review work; students learn and submit assignments; parents follow progress; administrators manage access and users.

Use that application as a practical three-tier DevOps project: serve the frontend through Nginx, run the backend as a Kubernetes Deployment, and persist MongoDB data through a StatefulSet and persistent storage.

### Problems Addressed

The learning experience becomes harder to manage when content, submissions, feedback and schedules are spread across different tools. Parents need visibility into progress, and students benefit from timely feedback and clear next steps.

The delivery platform addresses a separate set of engineering problems:

- Manual infrastructure setup and configuration drift.
- Differences between development and deployment environments.
- Inconsistent release procedures and late discovery of defects.
- Limited monitoring, alerting and recovery visibility.

### Application Workflow, Outputs and Stakeholders

The application workflow describes the learning journey rather than the deployment tools:

```mermaid
flowchart LR
    A[Instructor sets sessions and tasks]
    B[Student learns and submits work]
    C[Instructor reviews and grades]
    D[Student and parent track progress]
    A --> B --> C --> D
```

**Learning content and student submissions → Assessment and progress analysis → Results, feedback and progress reports.**

#### Application Outputs

| Output | Purpose |
| --- | --- |
| Role-based dashboards | Give each role access to its relevant learning information. |
| Session schedules and learning materials | Organise sessions, course content and upcoming activities. |
| Reviewed submissions and exam results | Return assessments and instructor feedback to learners. |
| Student progress reports | Help students, parents and instructors follow performance over time. |
| XP, badges and leaderboards | Provide motivation and recognition for learning activity. |
| AI-generated session summaries | Summarise session information when an AI provider is configured. |

Messaging, channels, notifications and a session whiteboard support collaboration. The code sandbox remains under development and is outside the scope of the deliverables presented here.

#### Stakeholders

| Stakeholder | Interest |
| --- | --- |
| Students | Learning materials, submissions, feedback and progress. |
| Parents | Visibility into their children's learning and results. |
| Instructors | Session planning, assessment and student follow-up. |
| Administrators | User management and controlled access. |
| Developers | Consistent checks, reproducible builds and traceable releases. |
| DevOps team | Infrastructure automation, deployment visibility and recovery. |

### DevOps Implementation Methodology

The target implementation follows these steps:

1. Define AWS infrastructure with Terraform and keep its remote state in S3.
2. Use Ansible to configure the EC2 instance, prepare Kubernetes, and apply application and monitoring configuration.
3. Review changes through pull requests and verify them with GitHub Actions.
4. Build versioned Docker images for the frontend and backend.
5. Deploy the three application tiers to Kubernetes and verify application health.
6. Collect metrics with Prometheus, display dashboards in Grafana and route alerts through Alertmanager.
7. Document and practise rollback and data-recovery procedures.

Tests, linting, configuration checks and protected secrets support the delivery process. The existing CI workflows are the starting point for the broader release automation.

<details>
<summary>Target deployment architecture and monitoring</summary>

#### Infrastructure Responsibilities

**Terraform → AWS EC2 instance provisioning.**

Terraform describes and provisions AWS infrastructure. Its S3 remote backend stores the state object, conventionally named `terraform.tfstate`, with bucket versioning and state locking included in the target configuration.

**Ansible → Configure AWS EC2 instance → Kubernetes configuration and deployment.**

Ansible configures the provisioned host, prepares the Kubernetes environment and applies configuration for:

- The three-tier application: frontend, backend and database.
- Prometheus monitoring.
- Grafana dashboards.
- Alertmanager configuration and alert routing.

```mermaid
flowchart LR
    TF[Terraform] -->|Provision| EC2[AWS EC2 instance]
    TF -. Remote state .-> S3[(S3: terraform.tfstate)]
    ANS[Ansible] -->|Configure| EC2
    ANS --> SETUP[Kubernetes setup and configuration]
    SETUP --> APP[Deploy three-tier application]
    SETUP --> MON[Deploy Prometheus, Grafana and Alertmanager]
```

S3 is infrastructure state storage, not the application database. The selected database option is MongoDB in a Kubernetes StatefulSet with a PersistentVolumeClaim (PVC).

#### Three Application Tiers

| Tier | Target deployment |
| --- | --- |
| Frontend | React/Vite production assets served by Nginx. |
| Backend | Node.js/Express/Socket.IO container managed by a Kubernetes Deployment and Service. |
| Database | MongoDB StatefulSet with persistent storage through a PVC. |
| Hosting | Kubernetes hosted on an AWS EC2 instance. |

```mermaid
flowchart LR
    USER[Browser] -->|HTTPS| WEB[Nginx: frontend and API proxy]
    WEB -->|API and Socket.IO| API[Backend Service and Deployment]
    API --> DB[(MongoDB StatefulSet)]
    DB --- PVC[PersistentVolumeClaim]
    API --> FILES[Cloudinary]
    API --> MAIL[SMTP]
    API -. Optional summaries .-> AI[AI provider]
```

The initial backend target uses one application replica because Socket.IO state, rate limits and scheduled jobs currently include process-local behaviour. Additional replicas require deliberate coordination of those responsibilities. The EC2-based target does not imply host-level high availability.

#### Delivery Workflow per Stack

| Component | Target workflow |
| --- | --- |
| Frontend | React source → tests/lint → Vite build → Nginx image → Kubernetes rollout. |
| Backend | Node.js/Express source → Jest tests → Docker image → Kubernetes Deployment. |
| Database | MongoDB StatefulSet configuration → PVC provisioning → connectivity and persistence checks. |
| Infrastructure | Terraform review/plan → EC2 provisioning, using the S3 state backend. |
| Host and cluster configuration | Ansible playbooks → EC2 configuration → Kubernetes and application/monitoring configuration. |
| Monitoring | Prometheus configuration and alert rules → Grafana dashboards → Alertmanager receivers. |

Infrastructure provisioning and Ansible configuration are distinct from routine application releases; changing application code does not require recreating the EC2 instance.

#### CI/CD

Current GitHub Actions workflows already define:

- **Backend:** Node 22, `npm ci`, and the Jest integration test suite.
- **Frontend:** Node 22, `npm ci`, tests, source linting and a production-shaped build.

The planned release extension adds versioned image publication, staging smoke tests, production approval, Kubernetes rollout verification and a documented rollback path. Promote the same tested image rather than rebuilding it for each environment.

#### Monitoring and Alerting

The selected monitoring deployment is **Kubernetes pods**, alongside the application workloads.

```mermaid
flowchart LR
    TARGETS[Application and cluster metrics] -->|Collected by| PROM[Prometheus]
    PROM -->|Metric data| GRAF[Grafana dashboards]
    PROM -->|Firing alerts| ALERT[Alertmanager]
    ALERT --> NOTIFY[Configured notification receivers]
```

Grafana visualises Prometheus data. Alertmanager groups and routes alerts; it is not an intermediate step between Prometheus and Grafana. Application instrumentation, scrape targets, alert rules, dashboards and notification receivers still need to be configured and verified.

</details>

### Current Implementation Status

| Component | Status in this workspace |
| --- | --- |
| Backend and frontend source | Present in separate repositories under `Backend/` and `FrontEnd/`. |
| Automated tests | Present; run results must be checked for the release being evaluated. |
| GitHub Actions CI | Workflow files present in both repositories. |
| Docker packaging | Dockerfiles present; image build/runtime validation is still required for the target architecture. |
| AWS/Terraform/S3 infrastructure | Planned; no Terraform configuration is included in the current source directories. |
| Ansible and Kubernetes deployment | Planned; playbooks and target manifests still need implementation. |
| Prometheus, Grafana and Alertmanager | Planned; monitoring configuration still needs implementation. |


<details>
<summary>Local development, environment configuration and verification</summary>

#### Prerequisites

- Node.js **22.x**, satisfying the current package contract `>=22.12.0 <23`.
- npm and an accessible MongoDB database.
- Cloudinary configuration required by the backend environment validator.
- SMTP configuration for email workflows; an AI provider is optional for summaries.

The commands below use PowerShell and assume both component directories are already available. Copy example environment files only when a local file does not already exist.

#### 1. Start the Backend

From the workspace root:

```powershell
cd Backend
npm ci
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
```

Edit `Backend/.env` using your own local configuration. Key groups are:

| Group | Variables |
| --- | --- |
| Runtime/database | `NODE_ENV`, `PORT`, `CONNECTION_STRING`, `SALT_ROUNDS` |
| Authentication | `JWT_TOKEN_SECRET`, `JWT_TOKEN_EXPIRES_IN`, `JWT_REFRESH_TOKEN_SECRET`, `JWT_REFRESH_EXPIRES_IN` |
| Browser access | `CORS_ORIGIN`, `CLIENT_URL` |
| Uploads | `CLOUDINARY_CLOUD_NAME`, `CLOUDINARY_API_KEY`, `CLOUDINARY_API_SECRET` |
| Email | `EMAIL_HOST`, `EMAIL_PORT`, `EMAIL_SECURE`, `EMAIL_USER`, `EMAIL_PASS` |
| Optional AI | `AI_API_KEY`, `AI_BASE_URL`, `AI_MODEL` |

For the default local frontend, use port `3000` for the backend, `NODE_ENV=development`, and `http://localhost:5173` for `CORS_ORIGIN` and `CLIENT_URL`. Use independent JWT secrets. Set `SCHEDULER_ENABLED=false` when starting locally without scheduled-job integrations.

If SMTP is omitted during development, leave the entire SMTP group empty; partially configured email settings fail validation. Email-dependent workflows require a working SMTP configuration. Production requires the full SMTP group.

```powershell
npm run env:check
npm run dev
```

In another terminal, check the running API:

```powershell
Invoke-RestMethod http://localhost:3000/api/v1/health
```

#### 2. Start the Frontend

Open a second terminal at the workspace root:

```powershell
cd FrontEnd
npm ci
if (-not (Test-Path .env.local)) { Copy-Item .env.example .env.local }
npm run dev
```

For local development, `VITE_API_BASE` and `VITE_SOCKET_URL` can be empty. The existing Vite configuration proxies `/api` and `/socket.io` to the backend on port `3000`. Open the development URL printed by Vite, normally `http://localhost:5173`.

#### 3. Run Checks

Run these commands from each component's own directory:

| Component | Commands |
| --- | --- |
| Backend | `npm test`, `npm run format:check` |
| Frontend | `npm test`, `npm run lint`, `npm run build` |

Frontend production builds require non-local HTTPS origins in `VITE_API_BASE` and `VITE_SOCKET_URL`. Use your real API origin without an `/api` path. Vite embeds `VITE_*` variables in browser assets, so they must never contain private credentials. A production configuration change requires rebuilding the frontend.

Container builds and Compose are not the default quick-start here. The current backend Compose file references a `runtime` build target that the current Dockerfile does not define; reconcile that configuration before using it as a runnable stack.

</details>

## 📅 Project Plan (5 Weeks)

This is the proposed five-week implementation schedule. Existing application code, tests, Dockerfiles and CI workflows form the starting point; each week's completion is based on its verification evidence.

| Week | Focus | Planned activities | Deliverables and completion checks |
| --- | --- | --- | --- |
| **1** | Analysis, application understanding and design | Review user roles and the learning workflow; inspect the frontend/backend contracts; confirm the three-tier architecture, scope and deployment requirements; prepare local environments. | Agreed architecture and task plan; local frontend/backend connectivity; documented environment requirements and baseline test results. |
| **2** | Containerisation and CI foundations | Review and align Dockerfiles with the Node 22 contract; build frontend/backend images; configure Nginx; extend GitHub Actions tests, linting and build checks. | Verified container builds, frontend/API connectivity and repeatable CI checks; reproducible image versioning approach. |
| **3** | AWS infrastructure and configuration management | Configure the Terraform S3 remote backend with versioning and state locking; provision EC2; create Ansible inventory/playbooks; configure the host and bootstrap Kubernetes. | Terraform configuration and remote-state verification; Ansible playbooks; an accessible Kubernetes environment on EC2. |
| **4** | Three-tier deployment and release workflow | Deploy the Nginx frontend, backend Deployment/Service, and MongoDB StatefulSet/PVC; connect services; automate image publication and rollout through GitHub Actions; verify staging and approval flow. | Working learning journey against the Kubernetes deployment; persistent database data after pod replacement; recorded health/smoke checks and a documented promotion process. |
| **5** | Monitoring, recovery and handover | Deploy Prometheus, Grafana and Alertmanager; configure metrics, dashboards and receivers; test alert delivery, rollback and data recovery; finalise documentation and demonstration. | Verified dashboards and test alert; rollback/recovery evidence; final README, architecture poster and end-to-end project demonstration. |

## 🔗 Project Link

| Resource | Link |
| --- | --- |
| Backend source repository | [LMS](https://github.com/youssefemadhassan66/LMS) |
| Frontend source repository | [LMS Frontend](https://github.com/youssefemadhassan66/LMS_FrontEnd) |
| Project architecture poster | [LMS project poster](LMS_Project_Infograph.png) |

