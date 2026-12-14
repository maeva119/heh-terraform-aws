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
    font-family: 'Segoe UI', Arial, sans-serif;
    background: linear-gradient(135deg, #0f172a, #1e293b);
    color: #f8fafc;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 25px;
}

.container {
    width: 100%;
    max-width: 850px;
    padding: 50px;
    background: rgba(255,255,255,0.05);
    border: 1px solid rgba(255,255,255,0.1);
    border-radius: 20px;
    text-align: center;
    box-shadow: 0 20px 60px rgba(0,0,0,0.3);
}

.badge {
    display: inline-block;
    padding: 10px 20px;
    border-radius: 30px;
    background: rgba(34,197,94,0.15);
    color: #4ade80;
    font-weight: bold;
    letter-spacing: 2px;
}

h1 {
    font-size: clamp(30px, 5vw, 48px);
    margin: 30px 0 15px;
}

h1 span {
    color: #38bdf8;
}

.subtitle {
    color: #94a3b8;
    font-size: 18px;
    line-height: 1.7;
}

.cards {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
    margin-top: 40px;
}

.card {
    background: rgba(255,255,255,0.05);
    padding: 25px;
    border-radius: 12px;
    border: 1px solid rgba(255,255,255,0.08);
}

.card h3 {
    color: #38bdf8;
    margin-top: 0;
}

.card p {
    color: #cbd5e1;
}

footer {
    margin-top: 40px;
    color: #94a3b8;
    font-size: 14px;
}

@media (max-width: 600px) {
    .container {
        padding: 25px;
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
        DEV &#9679; ONLINE
    </div>

    <h1>HEH <span>Infrastructure as Code</span></h1>

    <p class="subtitle">
        Infrastructure AWS automatisee avec Terraform.<br>
        Deploiement d'une application Nginx sur Amazon EC2.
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
        Projet HEH | Environnement DEV<br>
        CHEDJOU WOKAM Ange
    </footer>

</div>

</body>
</html>
EOF

systemctl restart nginx