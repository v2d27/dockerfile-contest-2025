# # # Build command
docker buildx build \
    --platform linux/amd64,linux/arm64 \
    --file Dockerfile \
    --tag hercules9/docker-contest-vite-react:test \
    --cache-from=type=registry,ref=hercules9/docker-contest-vite-react:cache-$(uname -m) \
    --cache-to=type=registry,ref=hercules9/docker-contest-vite-react:cache-$(uname -m),mode=max \
    --push \
    .

# # Build command
docker buildx build \
    --platform linux/amd64,linux/arm64 \
    --file Dockerfile \
    --tag hercules9/docker-contest-vite-react:latest \
    --cache-from=type=registry,ref=hercules9/docker-contest-vite-react:cache-$(uname -m) \
    --push \
    .

# # # Run 
docker run --rm \
  --name frontend \
  -p 3000:3000 \
  --cap-drop=ALL \
  --security-opt no-new-privileges:true \
  --pull always \
  hercules9/docker-contest-vite-react:latest

# Build & Push base image
docker buildx build \
    --platform linux/amd64,linux/arm64 \
    --file Dockerfile.base \
    --tag hercules9/nginx-bookworm:latest \
    --tag hercules9/nginx-bookworm:1.28 \
    --tag hercules9/nginx-bookworm:1.28.0 \
    --push \
    .




trivy image --severity LOW,MEDIUM,HIGH,CRITICAL -f table -o trivy-report.txt hercules9/docker-contest-vite-react:latest
