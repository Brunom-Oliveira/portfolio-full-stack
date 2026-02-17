# Portfolio Full Stack - Deploy em VPS Ubuntu

## Rodar local
```bash
npm install
npm run dev
```

## Rodar com Docker
```bash
docker compose up -d --build
```

Acesse:
- http://localhost:8080

## Deploy automatico no VPS (GitHub Actions)
Este projeto ja inclui:
- `scripts/deploy.sh` (script de deploy no servidor)
- `.github/workflows/deploy-vps.yml` (workflow para deploy no push em `main`)
- `ops/nginx-portfolio.conf` (template de virtual host do Nginx)

### 1) Configurar o VPS (uma vez)
No servidor Ubuntu:
```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y nginx git curl rsync
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs
```

Clone o projeto no caminho esperado pelo workflow:
```bash
sudo mkdir -p /var/www
cd /var/www
sudo git clone https://github.com/SEU_USUARIO/SEU_REPO.git portfolio_app
sudo chown -R $USER:$USER /var/www/portfolio_app
```

De permissao ao script:
```bash
cd /var/www/portfolio_app
chmod +x scripts/deploy.sh
```

### 2) Configurar Nginx
Copie o template e ajuste o dominio:
```bash
sudo cp /var/www/portfolio_app/ops/nginx-portfolio.conf /etc/nginx/sites-available/portfolio
sudo nano /etc/nginx/sites-available/portfolio
```

Ative o site:
```bash
sudo ln -s /etc/nginx/sites-available/portfolio /etc/nginx/sites-enabled/portfolio
sudo nginx -t
sudo systemctl reload nginx
```

### 3) Configurar secrets no GitHub
Em `Settings > Secrets and variables > Actions`, crie:
- `VPS_HOST` (IP ou dominio do servidor)
- `VPS_USER` (usuario SSH, ex: `ubuntu`)
- `VPS_SSH_KEY` (chave privada SSH)
- `VPS_PORT` (opcional, padrao `22`)

### 4) Deploy
Ao fazer `push` na branch `main`, o workflow executa:
```bash
bash scripts/deploy.sh main
```

## HTTPS (recomendado)
Depois de apontar o dominio para o VPS:
```bash
sudo apt install -y certbot python3-certbot-nginx
sudo certbot --nginx -d seu-dominio.com -d www.seu-dominio.com
```
