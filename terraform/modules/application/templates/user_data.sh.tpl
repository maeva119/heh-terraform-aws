#!/bin/bash
set -euxo pipefail

dnf install -y nginx
systemctl enable nginx

cat > /usr/share/nginx/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>HEH | Infrastructure as Code</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
    background-color: #f8fafc;
    color: #1e293b;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 24px;
}

.container {
    width: 100%;
    max-width: 720px;
    padding: 40px;
    background-color: #ffffff;
    border: 1px solid #e2e8f0;
    border-radius: 8px;
}

.badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 4px 12px;
    border-radius: 4px;
    background-color: #f1f5f9;
    border: 1px solid #cbd5e1;
    color: #334155;
    font-size: 12px;
    font-weight: 600;
    letter-spacing: 0.5px;
}

.dot {
    width: 8px;
    height: 8px;
    background-color: #16a34a;
    border-radius: 50%;
}

h1 {
    font-size: clamp(24px, 4vw, 32px);
    font-weight: 600;
    margin: 20px 0 12px;
    color: #0f172a;
}

h1 span {
    color: #475569;
    font-weight: 400;
}

.subtitle {
    color: #475569;
    font-size: 15px;
    line-height: 1.6;
    margin: 0;
}

.cards {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 16px;
    margin-top: 32px;
}

.card {
    background-color: #f8fafc;
    padding: 20px;
    border-radius: 6px;
    border: 1px solid #e2e8f0;
}

.card h3 {
    color: #0f172a;
    font-size: 15px;
    font-weight: 600;
    margin: 0 0 6px;
}

.card p {
    color: #64748b;
    font-size: 14px;
    margin: 0;
}

footer {
    margin-top: 32px;
    padding-top: 20px;
    border-top: 1px solid #e2e8f0;
    color: #64748b;
    font-size: 13px;
    line-height: 1.5;
}

@media (max-width: 600px) {
    .container {
        padding: 24px;
    }

    .cards {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="badge">
        <span class="dot"></span>
        DEV · ONLINE
    </div>

    <h1>HEH <span>| Infrastructure as Code</span></h1>

    <p class="subtitle">
        Infrastructure AWS automatisée avec Terraform.<br>
        Déploiement d'une application Nginx sur Amazon EC2.
    </p>

    <div class="cards">

        <div class="card">
            <h3>Amazon AWS</h3>
            <p>Infrastructure Cloud</p>
        </div>

        <div class="card">
            <h3>Terraform</h3>
            <p>Infrastructure as Code</p>
        </div>

        <div class="card">
            <h3>Amazon EC2</h3>
            <p>Serveur applicatif</p>
        </div>

        <div class="card">
            <h3>Nginx</h3>
            <p>Serveur Web HTTP</p>
        </div>

    </div>

    <footer>
        Projet HEH · Environnement DEV<br>
        CHEDJOU WOKAM Ange
    </footer>

</div>

</body>
</html>
EOF

systemctl restart nginx