#!/usr/bin/env python3
# ╔══════════════════════════════════════════════════════════════╗
# ║         CID ERROR 404 — Python Toolkit Pro v1.0             ║
# ║         © 2026 @Cid_404lost — Tous droits réservés          ║
# ║         Achat & contact : t.me/Cid_404lost                  ║
# ║         Prix : 7$ — Copie interdite sans autorisation       ║
# ╚══════════════════════════════════════════════════════════════╝

import os
import sys
import time
import subprocess

# ── Installation automatique des bibliothèques ──────────────────
def install_libs():
    libs = [
        "requests", "rich", "colorama", "bs4", "scapy",
        "paramiko", "cryptography", "pymongo", "sqlalchemy",
        "pillow", "openpyxl", "python-docx", "schedule",
        "click", "inquirer", "aiohttp", "pyfiglet"
    ]
    print("\033[33m[*] Vérification des bibliothèques...\033[0m")
    for lib in libs:
        try:
            __import__(lib.replace("-", "_").split(".")[0])
        except ImportError:
            print(f"\033[33m[+] Installation de {lib}...\033[0m")
            subprocess.run(
                [sys.executable, "-m", "pip", "install", lib, "-q"],
                capture_output=True
            )
    print("\033[32m[✔] Toutes les bibliothèques sont prêtes !\033[0m")
    time.sleep(1)

install_libs()

# ── Imports après installation ──────────────────────────────────
import requests
import hashlib
import socket
import json
import sqlite3
import smtplib
import ftplib
import zipfile
import tarfile
import shutil
import platform
try:
    import psutil
except ImportError:
    psutil = None
from datetime import datetime
from pathlib import Path
from urllib.parse import urlparse

try:
    from rich.console import Console
    from rich.panel import Panel
    from rich.table import Table
    from rich.progress import Progress, SpinnerColumn, TextColumn
    from rich.text import Text
    from rich import print as rprint
    from rich.prompt import Prompt, Confirm
    RICH = True
except ImportError:
    RICH = False

try:
    from colorama import Fore, Back, Style, init
    init(autoreset=True)
    R = Fore.RED; G = Fore.GREEN; Y = Fore.YELLOW
    C = Fore.CYAN; M = Fore.MAGENTA; W = Fore.WHITE
    B = Style.BRIGHT; RS = Style.RESET_ALL
except ImportError:
    R=G=Y=C=M=W=B=RS=""

try:
    import pyfiglet
    FIGLET = True
except ImportError:
    FIGLET = False

try:
    from cryptography.fernet import Fernet
    from cryptography.hazmat.primitives import hashes
    from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
    import base64
    CRYPTO = True
except ImportError:
    CRYPTO = False

try:
    import paramiko
    PARAMIKO = True
except ImportError:
    PARAMIKO = False

try:
    import sqlite3
    SQLITE = True
except ImportError:
    SQLITE = False

try:
    from PIL import Image, ImageFilter, ImageEnhance
    PIL_OK = True
except ImportError:
    PIL_OK = False

try:
    import openpyxl
    EXCEL = True
except ImportError:
    EXCEL = False

try:
    from docx import Document
    DOCX = True
except ImportError:
    DOCX = False

console = Console() if RICH else None

# ════════════════════════════════════════════════════════════════
#  UTILITAIRES
# ════════════════════════════════════════════════════════════════

def clear():
    os.system('clear' if os.name != 'nt' else 'cls')

def pause():
    input(f"\n{Y}[ Appuie sur ENTRÉE pour continuer... ]{RS}")

def titre(texte):
    print(f"\n{C}{'━'*58}{RS}")
    print(f"{B}{W}  {texte}{RS}")
    print(f"{C}{'━'*58}{RS}\n")

def ok(msg):   print(f"{G}[✔] {msg}{RS}")
def err(msg):  print(f"{R}[✘] {msg}{RS}")
def info(msg): print(f"{C}[i] {msg}{RS}")
def warn(msg): print(f"{Y}[!] {msg}{RS}")

def spinner(msg, duree=2):
    frames = ["⠋","⠙","⠹","⠸","⠼","⠴","⠦","⠧","⠇","⠏"]
    end_time = time.time() + duree
    i = 0
    while time.time() < end_time:
        print(f"\r{C}{frames[i % len(frames)]} {msg}{RS}", end="", flush=True)
        time.sleep(0.1)
        i += 1
    print(f"\r{G}[✔] {msg} — Terminé !{RS}")

# ════════════════════════════════════════════════════════════════
#  BANNIÈRE
# ════════════════════════════════════════════════════════════════

def banniere():
    clear()
    print(f"{R}")
    if FIGLET:
        fig = pyfiglet.figlet_format("CID ERROR 404", font="banner3-D")
        print(fig)
    else:
        print("""
   ██████╗██╗██████╗     ███████╗██████╗ ██████╗  ██████╗ ██████╗     ██╗  ██╗ ██████╗ ██╗  ██╗
  ██╔════╝██║██╔══██╗    ██╔════╝██╔══██╗██╔══██╗██╔═══██╗██╔══██╗    ██║  ██║██╔═████╗██║  ██║
  ██║     ██║██║  ██║    █████╗  ██████╔╝██████╔╝██║   ██║██████╔╝    ███████║██║██╔██║███████║
  ██║     ██║██║  ██║    ██╔══╝  ██╔══██╗██╔══██╗██║   ██║██╔══██╗    ╚════██║████╔╝██║╚════██║
  ╚██████╗██║██████╔╝    ███████╗██║  ██║██║  ██║╚██████╔╝██║  ██║         ██║╚██████╔╝     ██║
   ╚═════╝╚═╝╚═════╝     ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝        ╚═╝ ╚═════╝      ╚═╝
""")
    print(f"{RS}", end="")
    print(f"{C}{'━'*70}{RS}")
    print(f"  {B}{W}[ PYTHON TOOLKIT PRO — Tous les outils en un seul endroit ]{RS}")
    print(f"  {M}Version 1.0  |  t.me/Cid_404lost  |  Prix : 7${RS}")
    print(f"  {Y}© 2026 @Cid_404lost — Tous droits réservés{RS}")
    print(f"{C}{'━'*70}{RS}\n")

# ════════════════════════════════════════════════════════════════
#  MENU PRINCIPAL
# ════════════════════════════════════════════════════════════════

def menu_principal():
    banniere()
    print(f"  {B}{W}MENU PRINCIPAL{RS}\n")
    menus = [
        ("1",  "🌐", "Réseau & Web"),
        ("2",  "🤖", "Automatisation"),
        ("3",  "📊", "Data & Analyse"),
        ("4",  "🔒", "Cryptographie & Sécurité"),
        ("5",  "🗄 ", "Bases de données"),
        ("6",  "🎨", "Interface & Affichage"),
        ("7",  "📱", "APIs & Messages"),
        ("8",  "📁", "Fichiers & Documents"),
        ("9",  "🖼 ", "Images & Médias"),
        ("10", "⚙️ ", "Système & Infos"),
        ("11", "🔍", "Recherche & Scraping"),
        ("12", "📡", "Scanner Réseau"),
        ("13", "🗜 ", "Archives & Compression"),
        ("14", "🧪", "Tests & Débogage"),
        ("15", "📅", "Planificateur de tâches"),
        ("16", "💰", "Acheter / Contacter"),
        ("0",  "🚪", "Quitter"),
    ]
    for num, emoji, nom in menus:
        couleur = R if num == "0" else G
        print(f"  {couleur}[{num}]{RS}  {emoji}  {nom}")

    print(f"\n{C}{'━'*70}{RS}")
    choix = input(f"  {Y}Ton choix : {RS}").strip()

    actions = {
        "1": menu_reseau,
        "2": menu_automatisation,
        "3": menu_data,
        "4": menu_crypto,
        "5": menu_database,
        "6": menu_interface,
        "7": menu_api,
        "8": menu_fichiers,
        "9": menu_images,
        "10": menu_systeme,
        "11": menu_scraping,
        "12": menu_scanner,
        "13": menu_archives,
        "14": menu_debug,
        "15": menu_scheduler,
        "16": menu_achat,
        "0": quitter,
    }

    if choix in actions:
        actions[choix]()
    else:
        err("Choix invalide !")
        time.sleep(1)
        menu_principal()

# ════════════════════════════════════════════════════════════════
#  1 — RÉSEAU & WEB
# ════════════════════════════════════════════════════════════════

def menu_reseau():
    banniere()
    titre("🌐 RÉSEAU & WEB")
    print(f"  {G}[1]{RS}  Faire une requête HTTP (GET/POST)")
    print(f"  {G}[2]{RS}  Vérifier si un site est en ligne")
    print(f"  {G}[3]{RS}  Obtenir les headers d'un site")
    print(f"  {G}[4]{RS}  Télécharger un fichier depuis une URL")
    print(f"  {G}[5]{RS}  Résolution DNS")
    print(f"  {G}[6]{RS}  Scanner les ports d'un hôte")
    print(f"  {G}[7]{RS}  Obtenir mon IP publique")
    print(f"  {G}[8]{RS}  Ping un hôte")
    print(f"  {G}[9]{RS}  Connexion FTP")
    print(f"  {G}[10]{RS} Tester une API REST")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        url = input(f"  {Y}URL : {RS}")
        methode = input(f"  {Y}Méthode (GET/POST) : {RS}").upper()
        try:
            spinner("Envoi de la requête", 1)
            if methode == "POST":
                data = input(f"  {Y}Données JSON (ex: {{\"key\":\"val\"}}) : {RS}")
                r = requests.post(url, json=json.loads(data), timeout=10)
            else:
                r = requests.get(url, timeout=10)
            ok(f"Status : {r.status_code}")
            info(f"Taille réponse : {len(r.content)} bytes")
            print(f"\n{C}Réponse (500 premiers caractères) :{RS}")
            print(r.text[:500])
        except Exception as e:
            err(f"Erreur : {e}")

    elif choix == "2":
        sites = input(f"  {Y}Sites à vérifier (séparés par virgule) : {RS}").split(",")
        for site in sites:
            site = site.strip()
            try:
                r = requests.get(f"http://{site}" if not site.startswith("http") else site, timeout=5)
                ok(f"{site} — EN LIGNE (Status: {r.status_code})")
            except:
                err(f"{site} — HORS LIGNE")

    elif choix == "3":
        url = input(f"  {Y}URL : {RS}")
        try:
            r = requests.head(url, timeout=10)
            titre("Headers du site")
            for k, v in r.headers.items():
                print(f"  {C}{k}{RS}: {v}")
        except Exception as e:
            err(str(e))

    elif choix == "4":
        url = input(f"  {Y}URL du fichier : {RS}")
        nom = input(f"  {Y}Nom de sauvegarde : {RS}")
        try:
            spinner("Téléchargement en cours", 2)
            r = requests.get(url, stream=True, timeout=30)
            with open(nom, 'wb') as f:
                for chunk in r.iter_content(chunk_size=8192):
                    f.write(chunk)
            ok(f"Fichier sauvegardé : {nom}")
        except Exception as e:
            err(str(e))

    elif choix == "5":
        domaine = input(f"  {Y}Domaine : {RS}")
        try:
            ip = socket.gethostbyname(domaine)
            ok(f"{domaine} → {ip}")
            infos = socket.getaddrinfo(domaine, None)
            for i in infos[:3]:
                info(f"Type: {i[0]}, IP: {i[4][0]}")
        except Exception as e:
            err(str(e))

    elif choix == "6":
        hote = input(f"  {Y}Hôte à scanner : {RS}")
        debut = int(input(f"  {Y}Port de début (ex: 1) : {RS}") or "1")
        fin = int(input(f"  {Y}Port de fin (ex: 1000) : {RS}") or "1000")
        print(f"\n{Y}Scan des ports {debut}-{fin} sur {hote}...{RS}")
        ouverts = []
        for port in range(debut, fin + 1):
            try:
                s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
                s.settimeout(0.5)
                if s.connect_ex((hote, port)) == 0:
                    ouverts.append(port)
                    ok(f"Port {port} OUVERT")
                s.close()
            except:
                pass
        if not ouverts:
            warn("Aucun port ouvert trouvé")
        else:
            ok(f"Ports ouverts : {ouverts}")

    elif choix == "7":
        try:
            spinner("Récupération de l'IP", 1)
            ip = requests.get("https://ifconfig.me", timeout=10).text.strip()
            ok(f"Ton IP publique : {ip}")
            geo = requests.get(f"https://ipapi.co/{ip}/json/", timeout=10).json()
            info(f"Pays : {geo.get('country_name', 'N/A')}")
            info(f"Ville : {geo.get('city', 'N/A')}")
            info(f"FAI : {geo.get('org', 'N/A')}")
        except Exception as e:
            err(str(e))

    elif choix == "8":
        hote = input(f"  {Y}Hôte à pinger : {RS}")
        spinner(f"Ping de {hote}", 1)
        r = os.system(f"ping -c 4 {hote}")
        ok("Ping terminé !") if r == 0 else err("Hôte inaccessible")

    elif choix == "9":
        hote = input(f"  {Y}Serveur FTP : {RS}")
        user = input(f"  {Y}Utilisateur : {RS}")
        pwd = input(f"  {Y}Mot de passe : {RS}")
        try:
            spinner("Connexion FTP", 1)
            ftp = ftplib.FTP(hote)
            ftp.login(user, pwd)
            ok("Connexion FTP réussie !")
            fichiers = ftp.nlst()
            titre("Fichiers sur le serveur")
            for f in fichiers:
                print(f"  {C}→{RS} {f}")
            ftp.quit()
        except Exception as e:
            err(str(e))

    elif choix == "10":
        url = input(f"  {Y}URL de l'API : {RS}")
        try:
            spinner("Test de l'API", 1)
            r = requests.get(url, timeout=10)
            ok(f"Status : {r.status_code}")
            try:
                data = r.json()
                print(f"\n{C}Réponse JSON :{RS}")
                print(json.dumps(data, indent=2, ensure_ascii=False)[:1000])
            except:
                print(r.text[:500])
        except Exception as e:
            err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_reseau()

# ════════════════════════════════════════════════════════════════
#  2 — AUTOMATISATION
# ════════════════════════════════════════════════════════════════

def menu_automatisation():
    banniere()
    titre("🤖 AUTOMATISATION")
    print(f"  {G}[1]{RS}  Exécuter une commande système")
    print(f"  {G}[2]{RS}  Lancer un script shell")
    print(f"  {G}[3]{RS}  Surveiller un dossier")
    print(f"  {G}[4]{RS}  Renommer des fichiers en masse")
    print(f"  {G}[5]{RS}  Copier des fichiers en masse")
    print(f"  {G}[6]{RS}  Créer un fichier de rapport automatique")
    print(f"  {G}[7]{RS}  Chercher du texte dans des fichiers")
    print(f"  {G}[8]{RS}  Remplacer du texte dans des fichiers")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        cmd = input(f"  {Y}Commande à exécuter : {RS}")
        spinner("Exécution", 1)
        result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
        print(f"\n{G}Sortie :{RS}")
        print(result.stdout or "(vide)")
        if result.stderr:
            print(f"\n{R}Erreurs :{RS}")
            print(result.stderr)

    elif choix == "2":
        script = input(f"  {Y}Chemin du script shell : {RS}")
        os.system(f"bash {script}")

    elif choix == "3":
        dossier = input(f"  {Y}Dossier à surveiller : {RS}")
        duree = int(input(f"  {Y}Durée en secondes (ex: 30) : {RS}") or "30")
        if os.path.exists(dossier):
            avant = set(os.listdir(dossier))
            info(f"Surveillance de {dossier} pendant {duree}s...")
            time.sleep(duree)
            apres = set(os.listdir(dossier))
            nouveaux = apres - avant
            supprimes = avant - apres
            if nouveaux:
                ok(f"Nouveaux fichiers : {nouveaux}")
            if supprimes:
                warn(f"Fichiers supprimés : {supprimes}")
            if not nouveaux and not supprimes:
                info("Aucun changement détecté")
        else:
            err("Dossier introuvable")

    elif choix == "4":
        dossier = input(f"  {Y}Dossier : {RS}")
        prefix = input(f"  {Y}Préfixe à ajouter : {RS}")
        if os.path.exists(dossier):
            count = 0
            for f in os.listdir(dossier):
                ancien = os.path.join(dossier, f)
                nouveau = os.path.join(dossier, prefix + f)
                os.rename(ancien, nouveau)
                count += 1
            ok(f"{count} fichiers renommés !")
        else:
            err("Dossier introuvable")

    elif choix == "5":
        source = input(f"  {Y}Dossier source : {RS}")
        dest = input(f"  {Y}Dossier destination : {RS}")
        try:
            spinner("Copie en cours", 2)
            shutil.copytree(source, dest)
            ok(f"Copie terminée : {source} → {dest}")
        except Exception as e:
            err(str(e))

    elif choix == "6":
        nom = input(f"  {Y}Nom du rapport (sans extension) : {RS}")
        spinner("Génération du rapport", 1)
        rapport = f"""
═══════════════════════════════════════
   RAPPORT — CID ERROR 404
   Généré le : {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}
   Système : {platform.system()} {platform.release()}
   Python : {sys.version.split()[0]}
═══════════════════════════════════════

Rapport généré automatiquement par CID ERROR 404
© @Cid_404lost — t.me/Cid_404lost
"""
        with open(f"{nom}.txt", "w") as f:
            f.write(rapport)
        ok(f"Rapport créé : {nom}.txt")

    elif choix == "7":
        dossier = input(f"  {Y}Dossier à chercher : {RS}")
        mot = input(f"  {Y}Texte à chercher : {RS}")
        resultats = []
        for root, dirs, files in os.walk(dossier):
            for fichier in files:
                chemin = os.path.join(root, fichier)
                try:
                    with open(chemin, 'r', errors='ignore') as f:
                        for i, ligne in enumerate(f, 1):
                            if mot.lower() in ligne.lower():
                                resultats.append((chemin, i, ligne.strip()))
                except:
                    pass
        if resultats:
            ok(f"{len(resultats)} occurrence(s) trouvée(s) :")
            for chemin, num, ligne in resultats[:20]:
                print(f"  {C}{chemin}:{num}{RS} → {ligne[:80]}")
        else:
            warn("Aucune occurrence trouvée")

    elif choix == "8":
        fichier = input(f"  {Y}Fichier à modifier : {RS}")
        avant = input(f"  {Y}Texte à remplacer : {RS}")
        apres = input(f"  {Y}Nouveau texte : {RS}")
        try:
            with open(fichier, 'r') as f:
                contenu = f.read()
            nouveau = contenu.replace(avant, apres)
            count = contenu.count(avant)
            with open(fichier, 'w') as f:
                f.write(nouveau)
            ok(f"{count} remplacement(s) effectué(s) !")
        except Exception as e:
            err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_automatisation()

# ════════════════════════════════════════════════════════════════
#  3 — DATA & ANALYSE
# ════════════════════════════════════════════════════════════════

def menu_data():
    banniere()
    titre("📊 DATA & ANALYSE")
    print(f"  {G}[1]{RS}  Analyser un fichier CSV")
    print(f"  {G}[2]{RS}  Statistiques d'un fichier texte")
    print(f"  {G}[3]{RS}  Convertir JSON → CSV")
    print(f"  {G}[4]{RS}  Convertir CSV → JSON")
    print(f"  {G}[5]{RS}  Trier des données")
    print(f"  {G}[6]{RS}  Filtrer des données")
    print(f"  {G}[7]{RS}  Calculatrice avancée")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        fichier = input(f"  {Y}Fichier CSV : {RS}")
        try:
            import csv
            with open(fichier, 'r') as f:
                reader = csv.DictReader(f)
                lignes = list(reader)
            ok(f"Lignes : {len(lignes)}")
            ok(f"Colonnes : {list(lignes[0].keys()) if lignes else 'N/A'}")
            print(f"\n{C}Aperçu (5 premières lignes) :{RS}")
            for ligne in lignes[:5]:
                print(f"  {ligne}")
        except Exception as e:
            err(str(e))

    elif choix == "2":
        fichier = input(f"  {Y}Fichier texte : {RS}")
        try:
            with open(fichier, 'r', errors='ignore') as f:
                contenu = f.read()
            mots = contenu.split()
            lignes = contenu.splitlines()
            titre("Statistiques")
            ok(f"Caractères : {len(contenu)}")
            ok(f"Mots : {len(mots)}")
            ok(f"Lignes : {len(lignes)}")
            ok(f"Lignes vides : {sum(1 for l in lignes if not l.strip())}")
            from collections import Counter
            top = Counter(mots).most_common(5)
            print(f"\n{C}Top 5 mots :{RS}")
            for mot, count in top:
                print(f"  '{mot}' → {count} fois")
        except Exception as e:
            err(str(e))

    elif choix == "3":
        fichier_json = input(f"  {Y}Fichier JSON : {RS}")
        fichier_csv = input(f"  {Y}Fichier CSV de sortie : {RS}")
        try:
            import csv
            with open(fichier_json, 'r') as f:
                data = json.load(f)
            if isinstance(data, list) and data:
                with open(fichier_csv, 'w', newline='') as f:
                    writer = csv.DictWriter(f, fieldnames=data[0].keys())
                    writer.writeheader()
                    writer.writerows(data)
                ok(f"Converti : {fichier_csv}")
        except Exception as e:
            err(str(e))

    elif choix == "4":
        fichier_csv = input(f"  {Y}Fichier CSV : {RS}")
        fichier_json = input(f"  {Y}Fichier JSON de sortie : {RS}")
        try:
            import csv
            with open(fichier_csv, 'r') as f:
                data = list(csv.DictReader(f))
            with open(fichier_json, 'w') as f:
                json.dump(data, f, indent=2, ensure_ascii=False)
            ok(f"Converti : {fichier_json}")
        except Exception as e:
            err(str(e))

    elif choix == "5":
        fichier = input(f"  {Y}Fichier texte (une valeur par ligne) : {RS}")
        try:
            with open(fichier, 'r') as f:
                lignes = f.readlines()
            lignes_triees = sorted(lignes)
            for l in lignes_triees:
                print(f"  {C}→{RS} {l.strip()}")
        except Exception as e:
            err(str(e))

    elif choix == "6":
        fichier = input(f"  {Y}Fichier texte : {RS}")
        mot = input(f"  {Y}Filtrer les lignes contenant : {RS}")
        try:
            with open(fichier, 'r') as f:
                for ligne in f:
                    if mot.lower() in ligne.lower():
                        print(f"  {G}→{RS} {ligne.strip()}")
        except Exception as e:
            err(str(e))

    elif choix == "7":
        titre("Calculatrice Avancée")
        print(f"  {C}Opérations : +, -, *, /, **, %, sqrt, abs{RS}")
        while True:
            expr = input(f"  {Y}Expression (ou 'quit') : {RS}")
            if expr.lower() == 'quit':
                break
            try:
                import math
                resultat = eval(expr, {"__builtins__": {}}, {
                    "sqrt": math.sqrt, "abs": abs,
                    "pi": math.pi, "e": math.e,
                    "sin": math.sin, "cos": math.cos,
                    "tan": math.tan, "log": math.log,
                    "round": round, "int": int, "float": float
                })
                ok(f"Résultat : {resultat}")
            except Exception as e:
                err(f"Erreur : {e}")

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_data()

# ════════════════════════════════════════════════════════════════
#  4 — CRYPTOGRAPHIE & SÉCURITÉ
# ════════════════════════════════════════════════════════════════

def menu_crypto():
    banniere()
    titre("🔒 CRYPTOGRAPHIE & SÉCURITÉ")
    print(f"  {G}[1]{RS}  Générer une clé de chiffrement")
    print(f"  {G}[2]{RS}  Chiffrer un texte")
    print(f"  {G}[3]{RS}  Déchiffrer un texte")
    print(f"  {G}[4]{RS}  Hash MD5 / SHA256 d'un texte")
    print(f"  {G}[5]{RS}  Hash d'un fichier")
    print(f"  {G}[6]{RS}  Générer un mot de passe fort")
    print(f"  {G}[7]{RS}  Vérifier la force d'un mot de passe")
    print(f"  {G}[8]{RS}  Encoder/Décoder Base64")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        if CRYPTO:
            cle = Fernet.generate_key()
            ok(f"Clé générée : {cle.decode()}")
            sauv = input(f"  {Y}Sauvegarder dans un fichier ? (o/n) : {RS}")
            if sauv.lower() == 'o':
                with open("cle_secrete.key", "wb") as f:
                    f.write(cle)
                ok("Clé sauvegardée dans cle_secrete.key")
        else:
            err("cryptography non installé")

    elif choix == "2":
        if CRYPTO:
            cle = input(f"  {Y}Clé (ou appuie Entrée pour en générer une) : {RS}")
            if not cle:
                cle = Fernet.generate_key()
                ok(f"Nouvelle clé : {cle.decode()}")
            else:
                cle = cle.encode()
            texte = input(f"  {Y}Texte à chiffrer : {RS}")
            try:
                f = Fernet(cle)
                chiffre = f.encrypt(texte.encode())
                ok(f"Texte chiffré : {chiffre.decode()}")
            except Exception as e:
                err(str(e))
        else:
            err("cryptography non installé")

    elif choix == "3":
        if CRYPTO:
            cle = input(f"  {Y}Clé : {RS}").encode()
            chiffre = input(f"  {Y}Texte chiffré : {RS}").encode()
            try:
                f = Fernet(cle)
                dechiffre = f.decrypt(chiffre)
                ok(f"Texte déchiffré : {dechiffre.decode()}")
            except Exception as e:
                err(str(e))
        else:
            err("cryptography non installé")

    elif choix == "4":
        texte = input(f"  {Y}Texte à hasher : {RS}")
        md5 = hashlib.md5(texte.encode()).hexdigest()
        sha256 = hashlib.sha256(texte.encode()).hexdigest()
        sha512 = hashlib.sha512(texte.encode()).hexdigest()
        ok(f"MD5    : {md5}")
        ok(f"SHA256 : {sha256}")
        ok(f"SHA512 : {sha512}")

    elif choix == "5":
        fichier = input(f"  {Y}Fichier : {RS}")
        try:
            spinner("Calcul du hash", 1)
            with open(fichier, 'rb') as f:
                contenu = f.read()
            ok(f"MD5    : {hashlib.md5(contenu).hexdigest()}")
            ok(f"SHA256 : {hashlib.sha256(contenu).hexdigest()}")
        except Exception as e:
            err(str(e))

    elif choix == "6":
        import random
        import string
        longueur = int(input(f"  {Y}Longueur du mot de passe (ex: 16) : {RS}") or "16")
        caracteres = string.ascii_letters + string.digits + "!@#$%^&*()_+-=[]{}|;:,.<>?"
        mdp = ''.join(random.choice(caracteres) for _ in range(longueur))
        ok(f"Mot de passe : {mdp}")

    elif choix == "7":
        mdp = input(f"  {Y}Mot de passe à vérifier : {RS}")
        score = 0
        if len(mdp) >= 8: score += 1
        if len(mdp) >= 12: score += 1
        if any(c.isupper() for c in mdp): score += 1
        if any(c.islower() for c in mdp): score += 1
        if any(c.isdigit() for c in mdp): score += 1
        if any(c in "!@#$%^&*" for c in mdp): score += 1
        niveaux = {0:"Très faible 🔴", 1:"Faible 🔴", 2:"Moyen 🟡",
                   3:"Bon 🟢", 4:"Fort 🟢", 5:"Très fort 💪", 6:"Excellent 🔥"}
        print(f"\n  Force : {niveaux.get(score, 'Excellent 🔥')}")
        print(f"  Score : {score}/6")

    elif choix == "8":
        print(f"  {G}[1]{RS} Encoder  {G}[2]{RS} Décoder")
        action = input(f"  {Y}Choix : {RS}")
        texte = input(f"  {Y}Texte : {RS}")
        if action == "1":
            encoded = base64.b64encode(texte.encode()).decode()
            ok(f"Encodé : {encoded}")
        else:
            try:
                decoded = base64.b64decode(texte.encode()).decode()
                ok(f"Décodé : {decoded}")
            except Exception as e:
                err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_crypto()

# ════════════════════════════════════════════════════════════════
#  5 — BASES DE DONNÉES
# ════════════════════════════════════════════════════════════════

def menu_database():
    banniere()
    titre("🗄 BASES DE DONNÉES SQLITE")
    print(f"  {G}[1]{RS}  Créer une base de données")
    print(f"  {G}[2]{RS}  Créer une table")
    print(f"  {G}[3]{RS}  Insérer des données")
    print(f"  {G}[4]{RS}  Afficher les données")
    print(f"  {G}[5]{RS}  Rechercher dans la base")
    print(f"  {G}[6]{RS}  Supprimer des données")
    print(f"  {G}[7]{RS}  Exporter en JSON")
    print(f"  {G}[8]{RS}  Exécuter une requête SQL")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()
    db_nom = input(f"  {Y}Nom de la base (ex: ma_base.db) : {RS}") if choix != "0" else ""

    if choix == "1":
        conn = sqlite3.connect(db_nom)
        conn.close()
        ok(f"Base créée : {db_nom}")

    elif choix == "2":
        table = input(f"  {Y}Nom de la table : {RS}")
        colonnes = input(f"  {Y}Colonnes (ex: id INTEGER PRIMARY KEY, nom TEXT, age INTEGER) : {RS}")
        try:
            conn = sqlite3.connect(db_nom)
            conn.execute(f"CREATE TABLE IF NOT EXISTS {table} ({colonnes})")
            conn.commit()
            conn.close()
            ok(f"Table '{table}' créée !")
        except Exception as e:
            err(str(e))

    elif choix == "3":
        table = input(f"  {Y}Table : {RS}")
        colonnes = input(f"  {Y}Colonnes (ex: nom, age) : {RS}")
        valeurs = input(f"  {Y}Valeurs (ex: 'Alice', 25) : {RS}")
        try:
            conn = sqlite3.connect(db_nom)
            conn.execute(f"INSERT INTO {table} ({colonnes}) VALUES ({valeurs})")
            conn.commit()
            conn.close()
            ok("Données insérées !")
        except Exception as e:
            err(str(e))

    elif choix == "4":
        table = input(f"  {Y}Table : {RS}")
        try:
            conn = sqlite3.connect(db_nom)
            cursor = conn.execute(f"SELECT * FROM {table}")
            lignes = cursor.fetchall()
            noms_col = [desc[0] for desc in cursor.description]
            titre(f"Données de {table}")
            print(f"  {C}{' | '.join(noms_col)}{RS}")
            print(f"  {'─'*50}")
            for ligne in lignes:
                print(f"  {' | '.join(str(v) for v in ligne)}")
            ok(f"Total : {len(lignes)} enregistrement(s)")
            conn.close()
        except Exception as e:
            err(str(e))

    elif choix == "5":
        table = input(f"  {Y}Table : {RS}")
        colonne = input(f"  {Y}Colonne à chercher : {RS}")
        valeur = input(f"  {Y}Valeur : {RS}")
        try:
            conn = sqlite3.connect(db_nom)
            cursor = conn.execute(f"SELECT * FROM {table} WHERE {colonne} LIKE ?", (f"%{valeur}%",))
            for ligne in cursor.fetchall():
                print(f"  {G}→{RS} {ligne}")
            conn.close()
        except Exception as e:
            err(str(e))

    elif choix == "6":
        table = input(f"  {Y}Table : {RS}")
        condition = input(f"  {Y}Condition (ex: id=1) : {RS}")
        try:
            conn = sqlite3.connect(db_nom)
            conn.execute(f"DELETE FROM {table} WHERE {condition}")
            conn.commit()
            conn.close()
            ok("Données supprimées !")
        except Exception as e:
            err(str(e))

    elif choix == "7":
        table = input(f"  {Y}Table : {RS}")
        sortie = input(f"  {Y}Fichier JSON de sortie : {RS}")
        try:
            conn = sqlite3.connect(db_nom)
            conn.row_factory = sqlite3.Row
            cursor = conn.execute(f"SELECT * FROM {table}")
            data = [dict(row) for row in cursor.fetchall()]
            with open(sortie, 'w') as f:
                json.dump(data, f, indent=2, ensure_ascii=False)
            ok(f"Exporté : {sortie}")
            conn.close()
        except Exception as e:
            err(str(e))

    elif choix == "8":
        sql = input(f"  {Y}Requête SQL : {RS}")
        try:
            conn = sqlite3.connect(db_nom)
            cursor = conn.execute(sql)
            resultats = cursor.fetchall()
            for r in resultats:
                print(f"  {C}→{RS} {r}")
            conn.commit()
            conn.close()
            ok(f"{len(resultats)} résultat(s)")
        except Exception as e:
            err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_database()

# ════════════════════════════════════════════════════════════════
#  6 — INTERFACE & AFFICHAGE
# ════════════════════════════════════════════════════════════════

def menu_interface():
    banniere()
    titre("🎨 INTERFACE & AFFICHAGE")
    print(f"  {G}[1]{RS}  Créer un texte ASCII art")
    print(f"  {G}[2]{RS}  Afficher un tableau coloré")
    print(f"  {G}[3]{RS}  Barre de progression")
    print(f"  {G}[4]{RS}  Créer un menu interactif")
    print(f"  {G}[5]{RS}  Afficher des couleurs disponibles")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        texte = input(f"  {Y}Texte à convertir en ASCII art : {RS}")
        if FIGLET:
            fonts = ["banner3-D", "slant", "3d_diagonal", "big", "block", "bubble"]
            print(f"\n  {C}Fonts disponibles : {', '.join(fonts)}{RS}")
            font = input(f"  {Y}Font (défaut: slant) : {RS}") or "slant"
            try:
                print(pyfiglet.figlet_format(texte, font=font))
            except:
                print(pyfiglet.figlet_format(texte))
        else:
            warn("pyfiglet non installé")

    elif choix == "2":
        titre("Exemple de tableau")
        colonnes = ["Nom", "Age", "Ville", "Score"]
        donnees = [
            ["Alice", "25", "Paris", "95"],
            ["Bob", "30", "Lyon", "87"],
            ["Charlie", "22", "Marseille", "92"],
        ]
        largeurs = [max(len(str(d[i])) for d in donnees + [colonnes]) for i in range(len(colonnes))]
        sep = "─" * (sum(largeurs) + len(colonnes) * 3 + 1)
        print(f"  {C}{sep}{RS}")
        entete = " | ".join(f"{C}{colonnes[i]:<{largeurs[i]}}{RS}" for i in range(len(colonnes)))
        print(f"  {entete}")
        print(f"  {C}{sep}{RS}")
        for ligne in donnees:
            row = " | ".join(f"{W}{ligne[i]:<{largeurs[i]}}{RS}" for i in range(len(ligne)))
            print(f"  {row}")
        print(f"  {C}{sep}{RS}")

    elif choix == "3":
        import time
        total = int(input(f"  {Y}Total d'étapes (ex: 20) : {RS}") or "20")
        label = input(f"  {Y}Label : {RS}") or "Traitement"
        print("")
        for i in range(total + 1):
            pct = int(i / total * 100)
            barre = "█" * (pct // 5) + "░" * (20 - pct // 5)
            print(f"\r  {G}[{barre}]{RS} {pct}% — {label}", end="", flush=True)
            time.sleep(0.1)
        print(f"\n  {G}[✔] Terminé !{RS}")

    elif choix == "4":
        print(f"\n  {C}Exemple de menu interactif :{RS}")
        options = ["Option 1", "Option 2", "Option 3", "Retour"]
        for i, opt in enumerate(options):
            print(f"  {G}[{i+1}]{RS} {opt}")
        sel = input(f"\n  {Y}Sélection : {RS}")
        ok(f"Tu as choisi : {options[int(sel)-1] if sel.isdigit() and 0 < int(sel) <= len(options) else 'Invalide'}")

    elif choix == "5":
        titre("Couleurs disponibles")
        couleurs = [
            (R, "Rouge"), (G, "Vert"), (Y, "Jaune"),
            (C, "Cyan"), (M, "Magenta"), (W, "Blanc")
        ]
        for col, nom in couleurs:
            print(f"  {col}████████{RS} — {nom}")

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_interface()

# ════════════════════════════════════════════════════════════════
#  7 — APIs & MESSAGES
# ════════════════════════════════════════════════════════════════

def menu_api():
    banniere()
    titre("📱 APIs & MESSAGES")
    print(f"  {G}[1]{RS}  Envoyer un email (SMTP)")
    print(f"  {G}[2]{RS}  Bot Telegram — envoyer un message")
    print(f"  {G}[3]{RS}  Webhook Discord")
    print(f"  {G}[4]{RS}  API Météo (OpenWeatherMap)")
    print(f"  {G}[5]{RS}  IP Geolocation")
    print(f"  {G}[6]{RS}  Générateur de QR Code (URL)")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        info("Configuration SMTP Gmail")
        expediteur = input(f"  {Y}Ton email Gmail : {RS}")
        mdp = input(f"  {Y}Mot de passe app Gmail : {RS}")
        destinataire = input(f"  {Y}Email destinataire : {RS}")
        sujet = input(f"  {Y}Sujet : {RS}")
        corps = input(f"  {Y}Message : {RS}")
        try:
            spinner("Envoi de l'email", 2)
            server = smtplib.SMTP_SSL('smtp.gmail.com', 465)
            server.login(expediteur, mdp)
            msg = f"Subject: {sujet}\n\n{corps}"
            server.sendmail(expediteur, destinataire, msg)
            server.quit()
            ok("Email envoyé avec succès !")
        except Exception as e:
            err(str(e))

    elif choix == "2":
        token = input(f"  {Y}Token du bot Telegram : {RS}")
        chat_id = input(f"  {Y}Chat ID : {RS}")
        message = input(f"  {Y}Message : {RS}")
        try:
            spinner("Envoi du message", 1)
            url = f"https://api.telegram.org/bot{token}/sendMessage"
            r = requests.post(url, json={"chat_id": chat_id, "text": message})
            if r.json().get("ok"):
                ok("Message Telegram envoyé !")
            else:
                err(f"Erreur : {r.json()}")
        except Exception as e:
            err(str(e))

    elif choix == "3":
        webhook = input(f"  {Y}URL du webhook Discord : {RS}")
        message = input(f"  {Y}Message : {RS}")
        try:
            spinner("Envoi Discord", 1)
            r = requests.post(webhook, json={"content": message})
            ok("Message Discord envoyé !") if r.status_code == 204 else err(f"Status: {r.status_code}")
        except Exception as e:
            err(str(e))

    elif choix == "4":
        cle = input(f"  {Y}Clé API OpenWeatherMap : {RS}")
        ville = input(f"  {Y}Ville : {RS}")
        try:
            spinner("Récupération météo", 1)
            url = f"http://api.openweathermap.org/data/2.5/weather?q={ville}&appid={cle}&units=metric&lang=fr"
            r = requests.get(url, timeout=10).json()
            if r.get("cod") == 200:
                ok(f"Ville : {r['name']}")
                ok(f"Température : {r['main']['temp']}°C")
                ok(f"Ressenti : {r['main']['feels_like']}°C")
                ok(f"Humidité : {r['main']['humidity']}%")
                ok(f"Météo : {r['weather'][0]['description']}")
            else:
                err(f"Erreur : {r.get('message')}")
        except Exception as e:
            err(str(e))

    elif choix == "5":
        ip = input(f"  {Y}IP à géolocaliser (vide = la tienne) : {RS}")
        try:
            spinner("Géolocalisation", 1)
            if not ip:
                ip = requests.get("https://ifconfig.me", timeout=5).text.strip()
            r = requests.get(f"https://ipapi.co/{ip}/json/", timeout=10).json()
            ok(f"IP : {ip}")
            ok(f"Pays : {r.get('country_name', 'N/A')}")
            ok(f"Région : {r.get('region', 'N/A')}")
            ok(f"Ville : {r.get('city', 'N/A')}")
            ok(f"FAI : {r.get('org', 'N/A')}")
            ok(f"Timezone : {r.get('timezone', 'N/A')}")
        except Exception as e:
            err(str(e))

    elif choix == "6":
        url = input(f"  {Y}URL ou texte pour le QR Code : {RS}")
        try:
            import qrcode
            qr = qrcode.make(url)
            nom = "qrcode.png"
            qr.save(nom)
            ok(f"QR Code sauvegardé : {nom}")
        except ImportError:
            warn("Installation de qrcode...")
            subprocess.run([sys.executable, "-m", "pip", "install", "qrcode[pil]", "-q"])
            ok("Relance cette option !")

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_api()

# ════════════════════════════════════════════════════════════════
#  8 — FICHIERS & DOCUMENTS
# ════════════════════════════════════════════════════════════════

def menu_fichiers():
    banniere()
    titre("📁 FICHIERS & DOCUMENTS")
    print(f"  {G}[1]{RS}  Créer un fichier texte")
    print(f"  {G}[2]{RS}  Lire un fichier")
    print(f"  {G}[3]{RS}  Créer un fichier Excel")
    print(f"  {G}[4]{RS}  Créer un fichier Word")
    print(f"  {G}[5]{RS}  Lister les fichiers d'un dossier")
    print(f"  {G}[6]{RS}  Infos détaillées d'un fichier")
    print(f"  {G}[7]{RS}  Supprimer un fichier")
    print(f"  {G}[8]{RS}  Dupliquer un fichier")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        nom = input(f"  {Y}Nom du fichier : {RS}")
        print(f"  {Y}Contenu (tape 'FIN' sur une ligne pour terminer) :{RS}")
        lignes = []
        while True:
            l = input()
            if l == "FIN":
                break
            lignes.append(l)
        with open(nom, 'w') as f:
            f.write('\n'.join(lignes))
        ok(f"Fichier créé : {nom}")

    elif choix == "2":
        nom = input(f"  {Y}Fichier à lire : {RS}")
        try:
            with open(nom, 'r', errors='ignore') as f:
                contenu = f.read()
            print(f"\n{C}{'─'*50}{RS}")
            print(contenu[:2000])
            print(f"{C}{'─'*50}{RS}")
        except Exception as e:
            err(str(e))

    elif choix == "3":
        if EXCEL:
            nom = input(f"  {Y}Nom du fichier Excel (sans .xlsx) : {RS}")
            wb = openpyxl.Workbook()
            ws = wb.active
            ws.title = "CID ERROR 404"
            ws.append(["Nom", "Valeur", "Date"])
            ws.append(["Exemple", "100", datetime.now().strftime('%Y-%m-%d')])
            wb.save(f"{nom}.xlsx")
            ok(f"Fichier Excel créé : {nom}.xlsx")
        else:
            err("openpyxl non installé")

    elif choix == "4":
        if DOCX:
            nom = input(f"  {Y}Nom du fichier Word (sans .docx) : {RS}")
            titre_doc = input(f"  {Y}Titre du document : {RS}")
            contenu = input(f"  {Y}Contenu : {RS}")
            doc = Document()
            doc.add_heading(titre_doc, 0)
            doc.add_paragraph(contenu)
            doc.add_paragraph(f"\n© @Cid_404lost — t.me/Cid_404lost")
            doc.save(f"{nom}.docx")
            ok(f"Fichier Word créé : {nom}.docx")
        else:
            err("python-docx non installé")

    elif choix == "5":
        dossier = input(f"  {Y}Dossier (. pour actuel) : {RS}") or "."
        try:
            for item in sorted(os.listdir(dossier)):
                chemin = os.path.join(dossier, item)
                if os.path.isdir(chemin):
                    print(f"  {C}📁 {item}/{RS}")
                else:
                    taille = os.path.getsize(chemin)
                    print(f"  {W}📄 {item}{RS} ({taille} bytes)")
        except Exception as e:
            err(str(e))

    elif choix == "6":
        fichier = input(f"  {Y}Fichier : {RS}")
        try:
            stat = os.stat(fichier)
            ok(f"Nom : {os.path.basename(fichier)}")
            ok(f"Taille : {stat.st_size} bytes")
            ok(f"Créé : {datetime.fromtimestamp(stat.st_ctime)}")
            ok(f"Modifié : {datetime.fromtimestamp(stat.st_mtime)}")
            ok(f"Extension : {Path(fichier).suffix}")
        except Exception as e:
            err(str(e))

    elif choix == "7":
        fichier = input(f"  {Y}Fichier à supprimer : {RS}")
        conf = input(f"  {R}Confirmer la suppression de '{fichier}' ? (o/n) : {RS}")
        if conf.lower() == 'o':
            try:
                os.remove(fichier)
                ok(f"'{fichier}' supprimé !")
            except Exception as e:
                err(str(e))

    elif choix == "8":
        source = input(f"  {Y}Fichier source : {RS}")
        dest = input(f"  {Y}Nom de la copie : {RS}")
        try:
            shutil.copy2(source, dest)
            ok(f"Copié : {source} → {dest}")
        except Exception as e:
            err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_fichiers()

# ════════════════════════════════════════════════════════════════
#  9 — IMAGES & MÉDIAS
# ════════════════════════════════════════════════════════════════

def menu_images():
    banniere()
    titre("🖼 IMAGES & MÉDIAS")
    print(f"  {G}[1]{RS}  Infos d'une image")
    print(f"  {G}[2]{RS}  Redimensionner une image")
    print(f"  {G}[3]{RS}  Convertir le format d'une image")
    print(f"  {G}[4]{RS}  Appliquer un filtre")
    print(f"  {G}[5]{RS}  Créer une miniature")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if not PIL_OK and choix != "0":
        warn("Pillow non installé. Installation...")
        subprocess.run([sys.executable, "-m", "pip", "install", "pillow", "-q"])
        ok("Relance cette option !")
        pause()
        menu_images()
        return

    if choix == "1":
        fichier = input(f"  {Y}Image : {RS}")
        try:
            img = Image.open(fichier)
            ok(f"Format : {img.format}")
            ok(f"Mode : {img.mode}")
            ok(f"Dimensions : {img.size[0]}x{img.size[1]} pixels")
            ok(f"Taille fichier : {os.path.getsize(fichier)} bytes")
        except Exception as e:
            err(str(e))

    elif choix == "2":
        fichier = input(f"  {Y}Image : {RS}")
        largeur = int(input(f"  {Y}Nouvelle largeur : {RS}"))
        hauteur = int(input(f"  {Y}Nouvelle hauteur : {RS}"))
        try:
            img = Image.open(fichier)
            img_resized = img.resize((largeur, hauteur))
            nom = f"resized_{os.path.basename(fichier)}"
            img_resized.save(nom)
            ok(f"Image redimensionnée : {nom}")
        except Exception as e:
            err(str(e))

    elif choix == "3":
        fichier = input(f"  {Y}Image source : {RS}")
        format_out = input(f"  {Y}Format de sortie (PNG/JPEG/BMP/GIF) : {RS}").upper()
        try:
            img = Image.open(fichier)
            nom = f"{Path(fichier).stem}.{format_out.lower()}"
            img.save(nom, format_out)
            ok(f"Converti : {nom}")
        except Exception as e:
            err(str(e))

    elif choix == "4":
        fichier = input(f"  {Y}Image : {RS}")
        print(f"  {G}[1]{RS} Noir & Blanc  {G}[2]{RS} Flou  {G}[3]{RS} Contours  {G}[4]{RS} Luminosité")
        filtre = input(f"  {Y}Filtre : {RS}")
        try:
            img = Image.open(fichier)
            filtres = {
                "1": ("L", None, "nb"),
                "2": (None, ImageFilter.BLUR, "blur"),
                "3": (None, ImageFilter.FIND_EDGES, "edges"),
            }
            if filtre == "1":
                img = img.convert("L")
            elif filtre == "2":
                img = img.filter(ImageFilter.BLUR)
            elif filtre == "3":
                img = img.filter(ImageFilter.FIND_EDGES)
            elif filtre == "4":
                val = float(input(f"  {Y}Niveau luminosité (0.5=sombre, 2=clair) : {RS}"))
                img = ImageEnhance.Brightness(img).enhance(val)
            nom = f"filtered_{os.path.basename(fichier)}"
            img.save(nom)
            ok(f"Filtre appliqué : {nom}")
        except Exception as e:
            err(str(e))

    elif choix == "5":
        fichier = input(f"  {Y}Image : {RS}")
        try:
            img = Image.open(fichier)
            img.thumbnail((128, 128))
            nom = f"thumb_{os.path.basename(fichier)}"
            img.save(nom)
            ok(f"Miniature créée : {nom}")
        except Exception as e:
            err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_images()

# ════════════════════════════════════════════════════════════════
#  10 — SYSTÈME & INFOS
# ════════════════════════════════════════════════════════════════

def menu_systeme():
    banniere()
    titre("⚙️ SYSTÈME & INFORMATIONS")
    print(f"\n  {C}OS :{RS}           {platform.system()} {platform.release()}")
    print(f"  {C}Architecture :{RS} {platform.machine()}")
    print(f"  {C}Python :{RS}       {sys.version.split()[0]}")
    print(f"  {C}Hostname :{RS}     {socket.gethostname()}")
    print(f"  {C}Date/Heure :{RS}   {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")

    try:
        ip_local = socket.gethostbyname(socket.gethostname())
        print(f"  {C}IP locale :{RS}    {ip_local}")
    except:
        pass

    print(f"\n  {B}{W}Répertoires importants :{RS}")
    print(f"  {C}Home :{RS}    {Path.home()}")
    print(f"  {C}Actuel :{RS}  {os.getcwd()}")

    print(f"\n  {B}{W}Paquets Python installés :{RS}")
    result = subprocess.run([sys.executable, "-m", "pip", "list", "--format=columns"],
                           capture_output=True, text=True)
    for ligne in result.stdout.splitlines()[:15]:
        print(f"  {G}→{RS} {ligne}")

    pause()
    menu_principal()

# ════════════════════════════════════════════════════════════════
#  11 — SCRAPING
# ════════════════════════════════════════════════════════════════

def menu_scraping():
    banniere()
    titre("🔍 RECHERCHE & SCRAPING")
    print(f"  {G}[1]{RS}  Extraire le titre d'un site")
    print(f"  {G}[2]{RS}  Extraire tous les liens d'un site")
    print(f"  {G}[3]{RS}  Extraire les images d'un site")
    print(f"  {G}[4]{RS}  Extraire le texte d'un site")
    print(f"  {G}[5]{RS}  Chercher un mot dans un site")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    try:
        from bs4 import BeautifulSoup
        BS4 = True
    except:
        BS4 = False
        warn("beautifulsoup4 non disponible")

    if choix in ["1","2","3","4","5"] and BS4:
        url = input(f"  {Y}URL du site : {RS}")
        try:
            spinner("Analyse du site", 2)
            headers = {'User-Agent': 'Mozilla/5.0'}
            r = requests.get(url, headers=headers, timeout=10)
            soup = BeautifulSoup(r.content, 'html.parser')

            if choix == "1":
                titre_site = soup.find('title')
                ok(f"Titre : {titre_site.text if titre_site else 'N/A'}")
                meta = soup.find('meta', attrs={'name': 'description'})
                if meta:
                    ok(f"Description : {meta.get('content', 'N/A')[:200]}")

            elif choix == "2":
                liens = soup.find_all('a', href=True)
                ok(f"{len(liens)} liens trouvés :")
                for lien in liens[:20]:
                    print(f"  {C}→{RS} {lien['href']}")

            elif choix == "3":
                images = soup.find_all('img', src=True)
                ok(f"{len(images)} images trouvées :")
                for img in images[:10]:
                    print(f"  {C}→{RS} {img['src']}")

            elif choix == "4":
                texte = soup.get_text(separator='\n', strip=True)
                print(f"\n{texte[:2000]}")

            elif choix == "5":
                mot = input(f"  {Y}Mot à chercher : {RS}")
                texte = soup.get_text()
                occurrences = texte.lower().count(mot.lower())
                ok(f"'{mot}' trouvé {occurrences} fois sur le site")

        except Exception as e:
            err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_scraping()

# ════════════════════════════════════════════════════════════════
#  12 — SCANNER RÉSEAU
# ════════════════════════════════════════════════════════════════

def menu_scanner():
    banniere()
    titre("📡 SCANNER RÉSEAU")
    print(f"  {G}[1]{RS}  Scanner les ports d'un hôte")
    print(f"  {G}[2]{RS}  Vérifier si un port est ouvert")
    print(f"  {G}[3]{RS}  Obtenir les infos d'une IP")
    print(f"  {G}[4]{RS}  Tracer la route vers un hôte")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        hote = input(f"  {Y}Hôte : {RS}")
        ports_communs = [21,22,23,25,53,80,110,143,443,445,3306,3389,5432,6379,8080,8443,27017]
        ok(f"Scan de {hote}...")
        ouverts = []
        for port in ports_communs:
            try:
                s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
                s.settimeout(0.5)
                if s.connect_ex((hote, port)) == 0:
                    services = {21:'FTP',22:'SSH',23:'Telnet',25:'SMTP',53:'DNS',
                               80:'HTTP',110:'POP3',143:'IMAP',443:'HTTPS',
                               445:'SMB',3306:'MySQL',3389:'RDP',5432:'PostgreSQL',
                               6379:'Redis',8080:'HTTP-Alt',27017:'MongoDB'}
                    service = services.get(port, 'Inconnu')
                    ok(f"Port {port} ({service}) — OUVERT")
                    ouverts.append(port)
                s.close()
            except:
                pass
        if not ouverts:
            warn("Aucun port commun ouvert")

    elif choix == "2":
        hote = input(f"  {Y}Hôte : {RS}")
        port = int(input(f"  {Y}Port : {RS}"))
        try:
            s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            s.settimeout(2)
            result = s.connect_ex((hote, port))
            s.close()
            ok(f"Port {port} OUVERT !") if result == 0 else err(f"Port {port} FERMÉ")
        except Exception as e:
            err(str(e))

    elif choix == "3":
        ip = input(f"  {Y}IP : {RS}")
        try:
            spinner("Récupération des infos", 1)
            r = requests.get(f"https://ipapi.co/{ip}/json/", timeout=10).json()
            ok(f"IP : {ip}")
            ok(f"Pays : {r.get('country_name', 'N/A')}")
            ok(f"Ville : {r.get('city', 'N/A')}")
            ok(f"FAI : {r.get('org', 'N/A')}")
            ok(f"ASN : {r.get('asn', 'N/A')}")
        except Exception as e:
            err(str(e))

    elif choix == "4":
        hote = input(f"  {Y}Hôte : {RS}")
        os.system(f"traceroute {hote} 2>/dev/null || tracert {hote}")

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_scanner()

# ════════════════════════════════════════════════════════════════
#  13 — ARCHIVES
# ════════════════════════════════════════════════════════════════

def menu_archives():
    banniere()
    titre("🗜 ARCHIVES & COMPRESSION")
    print(f"  {G}[1]{RS}  Créer une archive ZIP")
    print(f"  {G}[2]{RS}  Extraire une archive ZIP")
    print(f"  {G}[3]{RS}  Créer une archive TAR.GZ")
    print(f"  {G}[4]{RS}  Extraire une archive TAR.GZ")
    print(f"  {G}[5]{RS}  Lister le contenu d'une archive")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        source = input(f"  {Y}Dossier ou fichier à compresser : {RS}")
        sortie = input(f"  {Y}Nom de l'archive (sans .zip) : {RS}")
        try:
            spinner("Compression", 2)
            with zipfile.ZipFile(f"{sortie}.zip", 'w', zipfile.ZIP_DEFLATED) as zf:
                if os.path.isdir(source):
                    for root, dirs, files in os.walk(source):
                        for file in files:
                            zf.write(os.path.join(root, file))
                else:
                    zf.write(source)
            ok(f"Archive créée : {sortie}.zip")
        except Exception as e:
            err(str(e))

    elif choix == "2":
        archive = input(f"  {Y}Archive ZIP : {RS}")
        dest = input(f"  {Y}Dossier de destination : {RS}") or "."
        try:
            spinner("Extraction", 2)
            with zipfile.ZipFile(archive, 'r') as zf:
                zf.extractall(dest)
            ok(f"Extrait dans : {dest}")
        except Exception as e:
            err(str(e))

    elif choix == "3":
        source = input(f"  {Y}Dossier à compresser : {RS}")
        sortie = input(f"  {Y}Nom de l'archive (sans .tar.gz) : {RS}")
        try:
            spinner("Compression TAR", 2)
            with tarfile.open(f"{sortie}.tar.gz", "w:gz") as tf:
                tf.add(source)
            ok(f"Archive créée : {sortie}.tar.gz")
        except Exception as e:
            err(str(e))

    elif choix == "4":
        archive = input(f"  {Y}Archive TAR.GZ : {RS}")
        dest = input(f"  {Y}Dossier de destination : {RS}") or "."
        try:
            spinner("Extraction", 2)
            with tarfile.open(archive, "r:gz") as tf:
                tf.extractall(dest)
            ok(f"Extrait dans : {dest}")
        except Exception as e:
            err(str(e))

    elif choix == "5":
        archive = input(f"  {Y}Archive (ZIP ou TAR.GZ) : {RS}")
        try:
            if archive.endswith('.zip'):
                with zipfile.ZipFile(archive, 'r') as zf:
                    for nom in zf.namelist():
                        print(f"  {C}→{RS} {nom}")
            else:
                with tarfile.open(archive, "r:*") as tf:
                    for membre in tf.getnames():
                        print(f"  {C}→{RS} {membre}")
        except Exception as e:
            err(str(e))

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_archives()

# ════════════════════════════════════════════════════════════════
#  14 — TESTS & DÉBOGAGE
# ════════════════════════════════════════════════════════════════

def menu_debug():
    banniere()
    titre("🧪 TESTS & DÉBOGAGE")
    print(f"  {G}[1]{RS}  Tester une connexion internet")
    print(f"  {G}[2]{RS}  Vérifier les bibliothèques installées")
    print(f"  {G}[3]{RS}  Tester un fichier Python")
    print(f"  {G}[4]{RS}  Vérifier la syntaxe d'un JSON")
    print(f"  {G}[5]{RS}  Chronomètre de performance")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        spinner("Test de connexion", 1)
        try:
            requests.get("https://google.com", timeout=5)
            ok("Connexion internet : ACTIVE ✅")
        except:
            err("Connexion internet : INACTIVE ❌")

    elif choix == "2":
        libs_test = ["requests", "rich", "colorama", "bs4", "cryptography",
                     "paramiko", "sqlite3", "PIL", "openpyxl", "docx",
                     "pyfiglet", "schedule", "aiohttp"]
        titre("État des bibliothèques")
        for lib in libs_test:
            try:
                __import__(lib)
                ok(f"{lib}")
            except ImportError:
                err(f"{lib} — NON INSTALLÉ")

    elif choix == "3":
        fichier = input(f"  {Y}Fichier Python à tester : {RS}")
        result = subprocess.run([sys.executable, "-m", "py_compile", fichier],
                               capture_output=True, text=True)
        if result.returncode == 0:
            ok(f"Syntaxe valide : {fichier}")
        else:
            err(f"Erreur de syntaxe :")
            print(result.stderr)

    elif choix == "4":
        print(f"  {Y}Colle ton JSON (puis ENTRÉE deux fois) :{RS}")
        lignes = []
        while True:
            l = input()
            if not l:
                break
            lignes.append(l)
        try:
            data = json.loads('\n'.join(lignes))
            ok("JSON valide !")
            ok(f"Type : {type(data).__name__}")
            if isinstance(data, dict):
                ok(f"Clés : {list(data.keys())}")
            elif isinstance(data, list):
                ok(f"Éléments : {len(data)}")
        except json.JSONDecodeError as e:
            err(f"JSON invalide : {e}")

    elif choix == "5":
        cmd = input(f"  {Y}Commande à chronométrer : {RS}")
        debut = time.time()
        os.system(cmd)
        duree = time.time() - debut
        ok(f"Durée d'exécution : {duree:.3f} secondes")

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_debug()

# ════════════════════════════════════════════════════════════════
#  15 — PLANIFICATEUR
# ════════════════════════════════════════════════════════════════

def menu_scheduler():
    banniere()
    titre("📅 PLANIFICATEUR DE TÂCHES")
    print(f"  {G}[1]{RS}  Lancer une commande après X secondes")
    print(f"  {G}[2]{RS}  Répéter une commande toutes les X secondes")
    print(f"  {G}[3]{RS}  Compte à rebours")
    print(f"  {R}[0]{RS}  ← Retour")

    choix = input(f"\n  {Y}Ton choix : {RS}").strip()

    if choix == "1":
        cmd = input(f"  {Y}Commande : {RS}")
        delai = int(input(f"  {Y}Délai en secondes : {RS}"))
        info(f"Exécution dans {delai} secondes...")
        time.sleep(delai)
        os.system(cmd)
        ok("Commande exécutée !")

    elif choix == "2":
        cmd = input(f"  {Y}Commande : {RS}")
        intervalle = int(input(f"  {Y}Intervalle en secondes : {RS}"))
        repetitions = int(input(f"  {Y}Nombre de répétitions : {RS}"))
        for i in range(repetitions):
            info(f"Exécution {i+1}/{repetitions}...")
            os.system(cmd)
            if i < repetitions - 1:
                time.sleep(intervalle)
        ok("Toutes les répétitions effectuées !")

    elif choix == "3":
        duree = int(input(f"  {Y}Durée du compte à rebours (secondes) : {RS}"))
        for i in range(duree, 0, -1):
            print(f"\r  {Y}⏱ {i} secondes restantes...{RS}", end="", flush=True)
            time.sleep(1)
        print(f"\n  {R}🔔 TEMPS ÉCOULÉ !{RS}")

    elif choix == "0":
        menu_principal()
        return

    pause()
    menu_scheduler()

# ════════════════════════════════════════════════════════════════
#  16 — ACHAT / CONTACT
# ════════════════════════════════════════════════════════════════

def menu_achat():
    banniere()
    titre("💰 ACHETER CID ERROR 404 PRO")
    print(f"""
  {B}{W}CID ERROR 404 — Python Toolkit Pro{RS}

  {Y}Ce tool inclut :{RS}
  {G}✔{RS}  Réseau & Web complet
  {G}✔{RS}  Automatisation avancée
  {G}✔{RS}  Data & Analyse
  {G}✔{RS}  Cryptographie & Sécurité
  {G}✔{RS}  Bases de données SQLite
  {G}✔{RS}  Interface & Affichage pro
  {G}✔{RS}  APIs & Messages (Telegram, Discord, Email)
  {G}✔{RS}  Fichiers & Documents (Excel, Word, PDF)
  {G}✔{RS}  Images & Médias
  {G}✔{RS}  Scanner Réseau
  {G}✔{RS}  Archives & Compression
  {G}✔{RS}  Tests & Débogage
  {G}✔{RS}  Planificateur de tâches
  {G}✔{RS}  Mises à jour gratuites

  {C}{'━'*50}{RS}
  {B}{R}  💰 PRIX : 7${RS}
  {C}{'━'*50}{RS}

  {B}{M}  📱 Contact & Achat :{RS}
  {W}  Telegram : t.me/Cid_404lost{RS}
  {W}  Username : @Cid_404lost{RS}

  {Y}  Envoie un message sur Telegram pour acheter !{RS}
""")
    pause()
    menu_principal()

# ════════════════════════════════════════════════════════════════
#  QUITTER
# ════════════════════════════════════════════════════════════════

def quitter():
    banniere()
    print(f"""
  {M}{B}Merci d'avoir utilisé CID ERROR 404 !{RS}

  {C}« Le code est une arme, la connaissance est le pouvoir »{RS}

  {Y}Pour acheter la version complète :{RS}
  {W}  📱 t.me/Cid_404lost{RS}

  {G}  © 2026 @Cid_404lost — Tous droits réservés{RS}
""")
    print(f"{C}{'━'*70}{RS}\n")
    sys.exit(0)

# ════════════════════════════════════════════════════════════════
#  POINT D'ENTRÉE
# ════════════════════════════════════════════════════════════════

if __name__ == "__main__":
    try:
        menu_principal()
    except KeyboardInterrupt:
        print(f"\n\n  {Y}[!] Interruption détectée. À bientôt !{RS}\n")
        sys.exit(0)
