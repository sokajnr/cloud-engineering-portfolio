# Project 02 — Static Cloud Portfolio on AWS Amplify

**Author:** Andrew Odeyemi  
**Status:** Deployed website; confirm deployment status for each new GitHub commit  
**Live site:** https://main.d229ku10psc718.amplifyapp.com  
**Source:** https://github.com/sokajnr/cloud-engineering-portfolio

## Problem and objective

A cloud engineer needs more than a list of services on a résumé: recruiters and technical reviewers should be able to inspect documented projects and source code. This project delivers an accessible, responsive, HTTPS-hosted portfolio without a traditional application server.

## Architecture

```mermaid
flowchart LR
    A[GitHub repository - main] --> B[AWS Amplify Hosting]
    B --> C[HTTPS portfolio site]
    C --> D[Visitors and recruiters]
```

The website is plain HTML and CSS. No JavaScript framework, backend, or database is needed for its current scope.

## Implementation

1. Created a public GitHub repository containing `index.html`, `styles.css` and project documentation.
2. Connected the GitHub repository's `main` branch to AWS Amplify Hosting.
3. Configured the static site for root-level output with no build command.
4. Published the portfolio at the Amplify HTTPS address above.
5. Organized project case studies and clearly differentiated completed work from pending validation.

## Evidence and verification

- **Repository:** The public source code and commit history document site changes.
- **Hosting:** The live URL was recorded after successful initial deployment.
- **Update checks:** For future commits, inspect the Amplify deployment history, confirm a successful build/deploy, refresh the live page, and verify navigation and CSS on mobile and desktop.

**Important:** This repository documents the hosting configuration, but does not provide independent proof that every subsequent GitHub commit has successfully deployed.

## Skills demonstrated

AWS Amplify Hosting · GitHub · static website deployment · HTML5 · responsive CSS · HTTPS · accessible navigation · technical documentation

## Next improvements

- [ ] Verify the latest production deployment in the Amplify console.
- [ ] Run a mobile accessibility and keyboard navigation check.
- [ ] Add deployment screenshots without exposing private account details.
- [ ] Explore a custom domain if appropriate.
- [ ] Monitor AWS hosting cost and usage.

## Lessons learned

Static hosting reduces unnecessary infrastructure and helps make projects easy to share. Clear deployment verification and accurate documentation are as important as the visual design.
