# Docker Basics Project

A very simple project to learn Docker: run a web server (Nginx) inside a container.

## Files
- `index.html` — the webpage the server shows
- `Dockerfile` — instructions to build the container image

## 1. Build the image
```bash
docker build -t my-web-server .
```

## 2. Run the container
```bash
docker run -d -p 8080:80 --name my-container my-web-server
```
- `-d` runs it in the background
- `-p 8080:80` maps your computer's port 8080 to the container's port 80
- `--name` gives the container an easy name

Now open **http://localhost:8080** in your browser.

## 3. Container lifecycle commands
```bash
docker ps                  # list running containers
docker ps -a                # list ALL containers (including stopped)
docker stop my-container     # stop the container
docker start my-container    # start it again
docker restart my-container   # restart it
docker rm my-container        # remove the container (must be stopped first)
```

## 4. Monitor & troubleshoot
```bash
docker logs my-container          # see server logs
docker logs -f my-container        # follow logs live
docker stats my-container           # live CPU/memory usage
docker inspect my-container          # detailed info (including health status)
docker exec -it my-container sh       # open a shell INSIDE the container
```

Check health status:
```bash
docker inspect --format='{{.State.Health.Status}}' my-container
```

## 5. Clean up
```bash
docker stop my-container
docker rm my-container
docker rmi my-web-server
```

## Good practices (as you grow this project)
- Use small base images (like `alpine`) to keep images lightweight
- Never store secrets/passwords inside the image
- One process per container
- Always add a `HEALTHCHECK` so Docker knows if the app is actually working
- Use `.dockerignore` to avoid copying unnecessary files into the image
