Fly.io deployment for ZeroClaw

This branch adds a simple Fly.io deployment using a small two-stage Dockerfile optimized for production.

Files added:
- Dockerfile (Fly-optimized multi-stage Rust build)
- fly.toml (minimal Fly config)
- .github/workflows/deploy-fly.yml (CI workflow to deploy on push to this branch)

Required repository secret:
- FLY_API_TOKEN: Personal access token from Fly.io (add under Settings → Secrets → Actions)

How to deploy manually (local):
1. Install flyctl: https://fly.io/docs/hands-on/install-flyctl/
2. Login: flyctl auth login
3. Create app (optional): flyctl apps create <app-name> --region <region>
4. Deploy: flyctl deploy --config fly.toml

Notes:
- CI uses `flyctl deploy --remote-only` so you do not need to build the container inside the runner.
- The Dockerfile exposes port 3000 and sets the default command to run the ZeroClaw gateway: ["zeroclaw", "gateway"]
- This branch does not modify main. Merge when ready.
