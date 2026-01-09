Docker & Deployment
===================

This project is a static site (HTML/CSS/JS). The included `Dockerfile` builds an nginx image that serves the site.

Local build & run (Docker required):

1. Build the image:

```
docker build -t YOUR_DOCKERHUB_USER/love-calculator:latest .
```

2. Run locally:

```
docker run -d -p 8080:80 --name love-calculator YOUR_DOCKERHUB_USER/love-calculator:latest
```

Or use `docker-compose` for local testing:

```
docker-compose up --build
```

Push to Docker Hub:

```
docker login
docker push YOUR_DOCKERHUB_USER/love-calculator:latest
```

On a remote Ubuntu server (example):

1. Install Docker (run as root or with sudo):

```bash
apt update
apt install -y apt-transport-https ca-certificates curl gnupg lsb-release
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
  | tee /etc/apt/sources.list.d/docker.list > /dev/null
apt update
apt install -y docker-ce docker-ce-cli containerd.io
systemctl enable --now docker
```

2. Pull image and run:

```
docker pull YOUR_DOCKERHUB_USER/love-calculator:latest
docker run -d -p 80:80 --name love-calculator --restart unless-stopped YOUR_DOCKERHUB_USER/love-calculator:latest
```

Using `docker-compose` on server:

1. Copy `docker-compose.yml` to server and run:

```
docker-compose up -d
```

Automating from Git (optional):
- Use GitHub Actions or GitLab CI to build & push image on push to `main`.
- On the server, use `watchtower` or a simple webhook to pull & restart the container.

If you want, I can also:
- Add a GitHub Actions workflow that builds and pushes to Docker Hub on push.
- Create a systemd unit or compose file on your server and show exact commands for your server OS.
