# /deploy - Deploy Project

Deploy this project to its configured destination.

## Instructions

1. Look for deployment configuration:
   - Check for `vercel.json` (Vercel)
   - Check for `fly.toml` (Fly.io)
   - Check for `railway.json` (Railway)
   - Check for `Dockerfile` (container deployment)
   - Check `.github/workflows/*.yml` for `azure/container-apps-deploy-action` (Azure Container Apps)
   - Check for `.github/workflows/deploy.yml` (GitHub Actions, generic)

2. **If the target is Azure Container Apps and the workflow sets any environment variable with `secretref:`**, that secret must already exist in the Azure Container App itself, the deploy action does not create or sync it from GitHub secrets. Before deploying:
   - Check whether the referenced secret already exists: `az containerapp secret list --name <app> --resource-group <rg>`
   - If it's missing, create it first: `az containerapp secret set ...`
   - Do not tell the user the deploy will populate it automatically, it will not, and the container will fail to start on the missing var

3. If a deployment config is found:
   - Confirm the deployment target with the user
   - Run the appropriate deploy command
   - Report deployment status and URL

4. If no deployment config is found:
   - Ask the user where they want to deploy
   - Help set up deployment configuration

## Common Deploy Commands
- Vercel: `vercel --prod`
- Fly.io: `fly deploy`
- Railway: `railway up`
- Manual Docker: `docker build -t app . && docker push`
- Azure Container Apps: via the GitHub Actions workflow, or `az containerapp update`
