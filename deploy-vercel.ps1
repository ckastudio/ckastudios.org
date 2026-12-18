$ErrorActionPreference = "Stop"
Write-Host "ALL IN — ELYHERO × CKA PRO deployment helper" -ForegroundColor Cyan
Write-Host "This script cannot buy a domain or sign in on your behalf."
Write-Host "You need your own Vercel and GitHub accounts, and you must register ckastudio.ai if available."
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  throw "Node.js is missing. Install Node.js LTS from https://nodejs.org/en/download"
}
if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
  throw "npm is missing. Reinstall Node.js LTS and ensure npm is on PATH."
}
Write-Host "`n1/4 Installing dependencies..." -ForegroundColor Yellow
npm install
Write-Host "`n2/4 Checking local production build..." -ForegroundColor Yellow
npm run build
Write-Host "`n3/4 Installing/starting Vercel CLI login..." -ForegroundColor Yellow
npx vercel login
Write-Host "`n4/4 Deploying preview. Follow prompts and confirm project settings." -ForegroundColor Yellow
npx vercel
Write-Host "`nPreview deployment attempted. For production, use: npx vercel --prod" -ForegroundColor Green
Write-Host "Then open Vercel Project > Settings > Domains and add ckastudio.ai."
Write-Host "At your domain registrar, configure the DNS records Vercel displays. Do not guess DNS values."
