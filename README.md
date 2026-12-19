# Andrew Odeyemi | AWS Cloud Engineering Portfolio

**Live site:** https://main.d229ku10psc718.amplifyapp.com  
**GitHub:** https://github.com/sokajnr  
**Focus:** AWS cloud infrastructure • identity & access management • security fundamentals • technical documentation

A public, hands-on portfolio documenting what I configured, tested, and learned while developing AWS cloud engineering skills. The website also highlights my separate Scrum Master, business analysis, and healthcare operations experience. Projects are **clearly labeled by validation status**; no project is presented as production-ready without evidence.

## Featured projects

| Project | What it demonstrates | Status | Documentation |
| --- | --- | --- | --- |
| [Secure Amazon S3 & IAM Lab](projects/aws-cloud-security-lab/README.md) | Private S3 storage, SSE-S3, public-access blocking, IAM read-only policy, EC2 service role, preliminary policy simulation | Configured; simulator checks recorded; live validation pending | [Case study](projects/aws-cloud-security-lab/README.md) |
| [AWS Amplify Portfolio](projects/aws-amplify-portfolio/README.md) | Responsive static website, source control, GitHub-connected AWS Amplify hosting, HTTPS | Deployed; per-commit deployment verification recommended | [Case study](projects/aws-amplify-portfolio/README.md) |

See [ROADMAP.md](ROADMAP.md) for planned projects and validation tasks.

## Technology

- **Hands-on in this repository:** Amazon S3, IAM, IAM Policy Simulator, AWS Amplify, HTML, CSS, GitHub, JSON
- **Academic lab exposure:** Amazon EC2, Amazon EFS, cloud architecture and networking fundamentals
- **Engineering practices:** least privilege, secure defaults, clear limitations, version control, documentation

## How the website works

The site is a lightweight static application using plain HTML and CSS:

- `index.html` — portfolio content and accessible semantic structure
- `styles.css` — responsive design, components, and mobile styling
- `projects/` — individual case studies
- `ROADMAP.md` — planned enhancements and acceptance criteria
- `scripts/check-site.mjs` — dependency-free local static-site quality checks
- `.github/workflows/site-checks.yml` — automatic checks for main-branch commits and pull requests

To preview locally, open `index.html` in a browser. No package installation or build command is needed.

## Site checks

Run `node scripts/check-site.mjs` locally. GitHub Actions runs the same check on pushes and pull requests to `main`. The check covers HTML navigation anchors, duplicate IDs, internal file links, external link attributes and portfolio sections. It **does not** prove AWS Amplify deployed, validate live cloud resources or replace manual accessibility testing.

## Hosting and publishing

This repository is connected to **AWS Amplify Hosting** on the `main` branch. When Amplify detects a new commit and the deployment succeeds, the published site should update automatically. Check **AWS Console → Amplify → Hosting → Deployments** to confirm each deployment; a GitHub commit alone does not prove successful deployment.

Live site: https://main.d229ku10psc718.amplifyapp.com

## Security and transparency

- No AWS access keys, secrets, account numbers, or live infrastructure credentials are required in this repository.
- Code samples and architecture diagrams are **reference material**, not evidence of production infrastructure.
- The S3/IAM lab documents the four preliminary simulator results and explicitly notes that resource-specific authorization and live EC2 access have **not** been verified.
- Test and deployment claims should be supported by reproducible steps or sanitized evidence.

## About

**Andrew Odeyemi** — B.S., Cybersecurity Technology, University of Maryland Global Campus (May 2026). Professional background in business analysis, Agile coordination, and security operations.

[Live portfolio](https://main.d229ku10psc718.amplifyapp.com) · [GitHub profile](https://github.com/sokajnr)
