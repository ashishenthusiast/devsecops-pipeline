# DevSecOps Security Pipeline

## Overview
A GitHub Actions pipeline that checks a containerised Python web app for security problems on every push and pull request.

## Pipeline steps
1. **Gitleaks:** scans for leaked secrets
2. **Checkov:** checks the Dockerfile and workflow configuration
3. **Docker:** builds the image
4. **Trivy:** fails on fixable HIGH or CRITICAL vulnerabilities

## How to run
Fork this repository, enable Actions, then push a commit.

To run the app locally:
```
docker build -t demo .
docker run -p 8000:8000 demo
```
Open http://localhost:8000

## Problem I faced
The first run failed: Trivy found 9 HIGH findings (4 in Alpine packages, 5 in Python packages).

## How I fixed it
I upgraded the Alpine packages and removed pip, which the app does not need at runtime. The next run passed.

## Evidence
![Successful pipeline run](pipeline.png)

## What I learned
A successful build is not automatically a secure image.

## Next improvements
Pin the base image by digest and schedule a weekly scan.

_Built as a learning project with AI assistance._
![security](https://github.com/ashishenthusiast/devsecops-pipeline/actions/workflows/security.yml/badge.svg)
<img width="1905" height="867" alt="image" src="https://github.com/user-attachments/assets/0907d95e-1541-409c-b932-38d1fc45b7c3" />

