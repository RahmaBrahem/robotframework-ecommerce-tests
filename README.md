
<p align="center">
  <img src="https://i.postimg.cc/ZKvfFKRc/vscode-robotframework-python-selenium.png" alt="VS Code RobotFramework" width="400"/>
</p>

<h1 align="center">🤖 UI Test Automation – Robot Framework (POM Based)</h1>
<p align="center"><i>Framework de test structuré avec Page Object Model et Robot Framework</i></p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/Robot%20Framework-000000?style=for-the-badge&logo=robot-framework&logoColor=white" />
  <img src="https://img.shields.io/badge/Selenium-43B02A?style=for-the-badge&logo=selenium&logoColor=white" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/build-passing-brightgreen?style=for-the-badge&logo=github" />
  <img src="https://img.shields.io/badge/Version-1.0-blue?logoColor=white&label=Version" />
</p>

## 🚀 À propos

Ce projet implémente des tests UI automatisés avec **Robot Framework**, en suivant l’approche **Page Object Model (POM)**.  
Il propose une organisation modulaire des tests fonctionnels (connexion, ajout au panier, checkout...), avec un focus sur la réutilisabilité, la lisibilité et la maintenabilité.

## 🧱 Structure du projet

📁 **/Design-Pattern**  
├── 📁 **/SauceLabsProject**  
│   ├── 📁 **/ST_Connexion**  
│   │   ├── 📁 **/Function** → Keywords personnalisés  
│   │   ├── 📁 **/Variables** → Données sensibles (non versionnées)  
│   │   ├── 📁 **/result** → Rapports HTML générés après exécution   
│   │   └── 📄 **ST_CNX.robot** → Cas de test principal  
│  
│   ├── 📁 **/ST_Add_To_Cart**  
│   │   ├── 📁 **/Function**  
│   │   ├── 📁 **/Variables**  
│   │   ├── 📁 **/result**  
│   │   └── 📄 **ST_Add_To_Cart.robot**    
│  
│   ├── 📁 **/ST_Check_Out**  
│   │   ├── 📁 **/Function**  
│   │   ├── 📁 **/Variables**  
│   │   ├── 📁 **/result**  
│   │   └── 📄 **ST_Check_Out.robot**   

## ✅ Scénarios couverts

- ❌ Connexion avec identifiants invalides ou verrouillés
- ✅ Connexion avec identifiants valides
- 🔍 Filtrage des produits par prix
- ➕ Ajout d’articles au panier
- 👁️‍🗨️ Visualisation du panier
- 💳 Passage au paiement (Checkout)

✔️ Les fichiers `.robot` utilisent des mots-clés réutilisables (keywords) et des variables centralisées.

## 🔧 Technologies utilisées

- **Python 3.13.5**
- **Robot Framework 7.3.2**  
- **SeleniumLibrary**  
- **Chrome WebDriver** (configuration manuelle)  
- **Page Object Model** (implémenté via dossiers `Function/` et `Variables/`)  
- **Robot HTML Reports**

## ⚙️ Configuration & Pré-requis

> 🔒 Tous les fichiers `variables.robot` réels sont **ignorés par Git** (via `.gitignore`) pour protéger les données sensibles.  
> 📁 Un **exemple de configuration** est fourni ici à titre d’exemple : [`variables-example.txt`](./variables-example.txt)

### 📦 Dépendances à installer :

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
pip install robotframework-lsp
```

### 🌐 Préparer l'environnement :

* Avoir Python installé (`python --version`)
* Cloner le projet dans votre environnement local
* Lancer les tests depuis le dossier contenant les fichiers `.robot`

## ▶️ Exécution des Tests

Chaque suite est exécutable indépendamment via la ligne de commande, en se plaçant dans le dossier correspondant :

```bash
cd SauceLabsProject/ST_Connexion
robot --outputdir result ST_CNX.robot

cd ../ST_Add_To_Cart
robot --outputdir result ST_Add_To_Cart.robot

cd ../ST_Check_Out
robot --outputdir result ST_Check_Out.robot
```

## 📊 Résultats et rapports

Après chaque exécution, un rapport HTML complet est généré automatiquement :

* 📄 `log.html`    → donne les détails pas à pas de l’exécution
* 📄 `report.html` → fournit une synthèse claire des résultats
* 📄 `output.xml`  → fichier XML des résultats (pour intégration CI/CD)

### Exemple de rapport généré :

<img src="https://i.postimg.cc/XYDxZQTp/Rapport.png" alt="Robot Test Report" width="700"/>

> Les rapports sont accessibles dans le dossier `/result` de chaque module.

## 📈 Évolutions prévues

* Ajout de tests d’API avec **RequestsLibrary**
* Exécution multi-navigateurs via arguments en ligne de commande
* Intégration CI/CD avec **GitHub Actions**

## ✍️ Auteur

  <strong>Rahma Brahem</strong><br>
  <em>QA Engineer | Passionnée par l'automatisation</em><br>
  📎 <a href="https://github.com/RahmaBrahem">GitHub</a> &nbsp;|&nbsp;
  <a href="https://www.linkedin.com/in/rahmabrahemqa">LinkedIn</a> 

## 📜 Licence

Ce projet est publié sous la licence [MIT](https://opensource.org/licenses/MIT).  
Voir le fichier [LICENSE](./LICENSE) pour plus de détails.