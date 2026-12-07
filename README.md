# express-app with a deployment pipeline (DevOps with Docker, exercise 3.1)

The Node.js/Express app from docker-hy/material-applications (express-app), with:

- `Dockerfile`: small Alpine based image, runs as the non-root `node` user, listens on port 8080
- `.github/workflows/release.yaml`: on every push to `main`, GitHub Actions builds the image for amd64 and arm64
  and pushes it to Docker Hub as `DOCKERHUB_USERNAME/express-app:latest`
- `docker-compose.yaml`: starts the app and Watchtower; Watchtower checks Docker Hub every 60 seconds and
  restarts the app when a new image is there

## Setup

1. In the GitHub repository settings, add the Actions secrets `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN`
   (a Docker Hub access token with read and write rights).
2. Push to `main` and check that the workflow in the Actions tab is green and the image is on Docker Hub.
3. Start the app and Watchtower: `DOCKERHUB_USERNAME=yourname docker compose up -d`, then open http://localhost:8080
4. Change the message in index.js, commit and push. After the workflow and one Watchtower poll, reload the browser.

## Use of AI

Use of AI: prepared with Claude (Anthropic) coding agent, directed by Fariborz Pezeshki; allowed by the course chapter 1 "Using AI tools".

The agent wrote the Dockerfiles, Compose files and scripts in this repository and ran the exercise tests against them in a Linux workspace with Docker 29 on 7 December 2026. Fariborz Pezeshki directed the work, reviews the files and is responsible for them.
