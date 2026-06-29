#!/data/data/com.termux/files/usr/bin/bash
# ============================================================
#   CID FSOCIETY — Termux Toolkit v1.0
#   Créé pour aider les débutants sous Termux
#   Usage : bash cid_fsociety.sh
# ============================================================

# ── Couleurs ────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
BOLD='\033[1m'
RESET='\033[0m'

# ── Utilitaires d'affichage ─────────────────────────────────
clear_screen() { clear; }

pause() {
    echo ""
    echo -e "${YELLOW}[ Appuie sur ENTRÉE pour continuer... ]${RESET}"
    read -r
}

print_line() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
}

print_success() { echo -e "${GREEN}[✔] $1${RESET}"; }
print_error()   { echo -e "${RED}[✘] $1${RESET}"; }
print_info()    { echo -e "${CYAN}[i] $1${RESET}"; }
print_warn()    { echo -e "${YELLOW}[!] $1${RESET}"; }

confirm() {
    echo -e "${YELLOW}Continuer ? (o/n) :${RESET} \c"
    read -r rep
    [[ "$rep" =~ ^[oOyY]$ ]]
}

# ── Bannière principale ──────────────────────────────────────
show_banner() {
    clear_screen
    echo -e "${RED}"
    echo "   ██████╗██╗██████╗     ███████╗███████╗ ██████╗  ██████╗██╗███████╗████████╗██╗   ██╗"
    echo "  ██╔════╝██║██╔══██╗    ██╔════╝██╔════╝██╔═══██╗██╔════╝██║██╔════╝╚══██╔══╝╚██╗ ██╔╝"
    echo "  ██║     ██║██║  ██║    █████╗  ███████╗██║   ██║██║     ██║█████╗     ██║    ╚████╔╝ "
    echo "  ██║     ██║██║  ██║    ██╔══╝  ╚════██║██║   ██║██║     ██║██╔══╝     ██║     ╚██╔╝  "
    echo "  ╚██████╗██║██████╔╝    ██║     ███████║╚██████╔╝╚██████╗██║███████╗   ██║      ██║   "
    echo "   ╚═════╝╚═╝╚═════╝     ╚═╝     ╚══════╝ ╚═════╝  ╚═════╝╚═╝╚══════╝   ╚═╝      ╚═╝  "
    echo -e "${RESET}"
    print_line
    echo -e "  ${WHITE}${BOLD}[ TERMUX TOOLKIT — Tous les outils en un seul endroit ]${RESET}"
    echo -e "  ${CYAN}Version 1.0  |  github.com/cid-fsociety  |  Termux Edition${RESET}"
    print_line
    echo ""
}

# ════════════════════════════════════════════════════════════
#  MENU PRINCIPAL
# ════════════════════════════════════════════════════════════
main_menu() {
    show_banner
    echo -e "  ${BOLD}${WHITE}MENU PRINCIPAL${RESET}"
    echo ""
    echo -e "  ${GREEN}[1]${RESET}  📦  Gestion de Termux (pkg, apt)"
    echo -e "  ${GREEN}[2]${RESET}  🐧  Commandes Linux essentielles"
    echo -e "  ${GREEN}[3]${RESET}  🐍  Python — installation & outils"
    echo -e "  ${GREEN}[4]${RESET}  🟢  Node.js — installation & outils"
    echo -e "  ${GREEN}[5]${RESET}  🦀  Rust — installation & outils"
    echo -e "  ${GREEN}[6]${RESET}  🐹  Go — installation & outils"
    echo -e "  ${GREEN}[7]${RESET}  ☕  Java — installation & outils"
    echo -e "  ${GREEN}[8]${RESET}  🐘  PHP — installation & outils"
    echo -e "  ${GREEN}[9]${RESET}  💎  Ruby — installation & outils"
    echo -e "  ${GREEN}[10]${RESET} ⚙️   Git & GitHub"
    echo -e "  ${GREEN}[11]${RESET} 🌐  Réseau & outils web"
    echo -e "  ${GREEN}[12]${RESET} 🗄   Bases de données"
    echo -e "  ${GREEN}[13]${RESET} 🔍  Rechercher une commande"
    echo -e "  ${GREEN}[14]${RESET} 🧹  Nettoyage du système"
    echo -e "  ${GREEN}[15]${RESET} 🔄  Mise à jour complète"
    echo -e "  ${GREEN}[16]${RESET} 📊  Informations système"
    echo -e "  ${GREEN}[17]${RESET} 📚  Aide & documentation"
    echo -e "  ${GREEN}[18]${RESET} ⚙️   Paramètres & configuration"
    echo -e "  ${RED}[0]${RESET}   🚪  Quitter"
    echo ""
    print_line
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r choice
    case "$choice" in
        1)  menu_termux ;;
        2)  menu_linux ;;
        3)  menu_python ;;
        4)  menu_nodejs ;;
        5)  menu_rust ;;
        6)  menu_go ;;
        7)  menu_java ;;
        8)  menu_php ;;
        9)  menu_ruby ;;
        10) menu_git ;;
        11) menu_reseau ;;
        12) menu_database ;;
        13) recherche_commande ;;
        14) menu_nettoyage ;;
        15) mise_a_jour_complete ;;
        16) info_systeme ;;
        17) menu_aide ;;
        18) menu_parametres ;;
        0)  quitter ;;
        *)  print_error "Choix invalide !"; sleep 1; main_menu ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  1 — GESTION TERMUX
# ════════════════════════════════════════════════════════════
menu_termux() {
    show_banner
    echo -e "  ${BOLD}${WHITE}📦 GESTION DE TERMUX${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Mettre à jour tous les paquets"
    echo -e "  ${GREEN}[2]${RESET}  Installer un paquet"
    echo -e "  ${GREEN}[3]${RESET}  Désinstaller un paquet"
    echo -e "  ${GREEN}[4]${RESET}  Rechercher un paquet"
    echo -e "  ${GREEN}[5]${RESET}  Lister les paquets installés"
    echo -e "  ${GREEN}[6]${RESET}  Installer les outils essentiels (tout-en-un)"
    echo -e "  ${GREEN}[7]${RESET}  Configurer le stockage Termux"
    echo -e "  ${GREEN}[8]${RESET}  Afficher les infos d'un paquet"
    echo -e "  ${GREEN}[9]${RESET}  Nettoyer le cache apt"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            print_info "Mise à jour des paquets..."
            pkg update -y && pkg upgrade -y
            print_success "Mise à jour terminée !"
            pause; menu_termux ;;
        2)
            echo -e "  ${YELLOW}Nom du paquet à installer :${RESET} \c"
            read -r pkg_name
            pkg install "$pkg_name" -y
            pause; menu_termux ;;
        3)
            echo -e "  ${YELLOW}Nom du paquet à désinstaller :${RESET} \c"
            read -r pkg_name
            pkg uninstall "$pkg_name" -y
            pause; menu_termux ;;
        4)
            echo -e "  ${YELLOW}Rechercher :${RESET} \c"
            read -r mot
            pkg search "$mot"
            pause; menu_termux ;;
        5)
            echo ""
            print_info "Paquets installés :"
            pkg list-installed
            pause; menu_termux ;;
        6)
            print_warn "Installation des outils essentiels..."
            if confirm; then
                pkg install -y curl wget git vim nano python nodejs ruby golang \
                    clang make cmake openssh nmap netcat-openbsd \
                    ffmpeg imagemagick zip unzip tar \
                    figlet toilet lolcat tput
                print_success "Outils essentiels installés !"
            fi
            pause; menu_termux ;;
        7)
            print_info "Configuration du stockage..."
            termux-setup-storage
            pause; menu_termux ;;
        8)
            echo -e "  ${YELLOW}Nom du paquet :${RESET} \c"
            read -r pkg_name
            pkg show "$pkg_name"
            pause; menu_termux ;;
        9)
            apt clean && apt autoclean
            print_success "Cache nettoyé !"
            pause; menu_termux ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_termux ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  2 — COMMANDES LINUX
# ════════════════════════════════════════════════════════════
menu_linux() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🐧 COMMANDES LINUX ESSENTIELLES${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Navigation fichiers (ls, cd, pwd, mkdir...)"
    echo -e "  ${GREEN}[2]${RESET}  Gestion fichiers (cp, mv, rm, find...)"
    echo -e "  ${GREEN}[3]${RESET}  Affichage texte (cat, grep, head, tail...)"
    echo -e "  ${GREEN}[4]${RESET}  Permissions (chmod, chown)"
    echo -e "  ${GREEN}[5]${RESET}  Processus (ps, kill, top, htop)"
    echo -e "  ${GREEN}[6]${RESET}  Archives (tar, zip, unzip)"
    echo -e "  ${GREEN}[7]${RESET}  Variables d'environnement"
    echo -e "  ${GREEN}[8]${RESET}  Éditeurs de texte (nano, vim)"
    echo -e "  ${GREEN}[9]${RESET}  Commandes pratiques Termux spéciales"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1) aide_navigation; pause; menu_linux ;;
        2) aide_fichiers; pause; menu_linux ;;
        3) aide_texte; pause; menu_linux ;;
        4) aide_permissions; pause; menu_linux ;;
        5) aide_processus; pause; menu_linux ;;
        6) aide_archives; pause; menu_linux ;;
        7) aide_env; pause; menu_linux ;;
        8) aide_editeurs; pause; menu_linux ;;
        9) aide_termux_special; pause; menu_linux ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_linux ;;
    esac
}

aide_navigation() {
    print_line
    echo -e "${BOLD}${WHITE}  📁 NAVIGATION FICHIERS${RESET}"
    print_line
    echo -e "${CYAN}  pwd${RESET}               → Affiche le dossier actuel"
    echo -e "  ${YELLOW}Exemple :${RESET} pwd  →  /data/data/com.termux/files/home"
    echo ""
    echo -e "${CYAN}  ls${RESET}                → Liste les fichiers"
    echo -e "  ${YELLOW}Exemple :${RESET} ls -la  (liste détaillée avec cachés)"
    echo ""
    echo -e "${CYAN}  cd [dossier]${RESET}      → Changer de dossier"
    echo -e "  ${YELLOW}Exemple :${RESET} cd Downloads  /  cd ..  /  cd ~"
    echo ""
    echo -e "${CYAN}  mkdir [nom]${RESET}       → Créer un dossier"
    echo -e "  ${YELLOW}Exemple :${RESET} mkdir MonProjet"
    echo ""
    echo -e "${CYAN}  rmdir [nom]${RESET}       → Supprimer dossier vide"
    echo -e "${CYAN}  tree${RESET}              → Afficher l'arborescence (pkg install tree)"
    echo -e "${CYAN}  du -sh *${RESET}          → Taille de chaque élément du dossier"
    echo -e "${CYAN}  df -h${RESET}             → Espace disque disponible"
}

aide_fichiers() {
    print_line
    echo -e "${BOLD}${WHITE}  📄 GESTION DES FICHIERS${RESET}"
    print_line
    echo -e "${CYAN}  cp source dest${RESET}    → Copier un fichier"
    echo -e "  ${YELLOW}Exemple :${RESET} cp fichier.txt copie.txt"
    echo ""
    echo -e "${CYAN}  mv source dest${RESET}    → Déplacer / renommer"
    echo -e "  ${YELLOW}Exemple :${RESET} mv vieux.txt nouveau.txt"
    echo ""
    echo -e "${CYAN}  rm [fichier]${RESET}      → Supprimer"
    echo -e "  ${YELLOW}Exemple :${RESET} rm fichier.txt  /  rm -rf MonDossier"
    echo ""
    echo -e "${CYAN}  touch [nom]${RESET}       → Créer un fichier vide"
    echo -e "${CYAN}  find . -name '*.py'${RESET} → Chercher des fichiers"
    echo -e "${CYAN}  wc -l fichier${RESET}     → Compter les lignes"
    echo -e "${CYAN}  diff f1 f2${RESET}        → Comparer deux fichiers"
    echo -e "${CYAN}  ln -s cible lien${RESET}  → Créer un lien symbolique"
}

aide_texte() {
    print_line
    echo -e "${BOLD}${WHITE}  📝 AFFICHAGE & TRAITEMENT TEXTE${RESET}"
    print_line
    echo -e "${CYAN}  cat fichier${RESET}       → Afficher le contenu"
    echo -e "${CYAN}  less fichier${RESET}      → Afficher page par page"
    echo -e "${CYAN}  head -n 10 f${RESET}      → 10 premières lignes"
    echo -e "${CYAN}  tail -n 10 f${RESET}      → 10 dernières lignes"
    echo -e "${CYAN}  tail -f f${RESET}         → Suivi en temps réel (logs)"
    echo ""
    echo -e "${CYAN}  grep 'mot' f${RESET}      → Chercher dans un fichier"
    echo -e "  ${YELLOW}Exemple :${RESET} grep -r 'erreur' /var/log"
    echo ""
    echo -e "${CYAN}  sed 's/a/b/g' f${RESET}  → Remplacer texte"
    echo -e "  ${YELLOW}Exemple :${RESET} sed 's/hello/bonjour/g' fichier.txt"
    echo ""
    echo -e "${CYAN}  awk '{print \$1}' f${RESET} → Extraire une colonne"
    echo -e "${CYAN}  sort f${RESET}            → Trier les lignes"
    echo -e "${CYAN}  uniq f${RESET}            → Supprimer les doublons"
    echo -e "${CYAN}  cut -d: -f1 f${RESET}    → Couper par délimiteur"
}

aide_permissions() {
    print_line
    echo -e "${BOLD}${WHITE}  🔒 PERMISSIONS${RESET}"
    print_line
    echo -e "${CYAN}  chmod 755 f${RESET}       → Permissions (rwxr-xr-x)"
    echo -e "  ${YELLOW}Lecture=4, Écriture=2, Exécution=1${RESET}"
    echo -e "  777 → tous les droits | 644 → fichier normal | 755 → exécutable"
    echo ""
    echo -e "${CYAN}  chmod +x script.sh${RESET} → Rendre exécutable"
    echo -e "${CYAN}  ls -l${RESET}             → Voir les permissions"
    echo -e "${CYAN}  stat fichier${RESET}       → Infos détaillées"
}

aide_processus() {
    print_line
    echo -e "${BOLD}${WHITE}  ⚙️ PROCESSUS${RESET}"
    print_line
    echo -e "${CYAN}  ps aux${RESET}            → Lister tous les processus"
    echo -e "${CYAN}  top${RESET}               → Moniteur temps réel"
    echo -e "${CYAN}  htop${RESET}              → Moniteur amélioré (pkg install htop)"
    echo ""
    echo -e "${CYAN}  kill [PID]${RESET}        → Arrêter un processus"
    echo -e "${CYAN}  kill -9 [PID]${RESET}     → Forcer l'arrêt"
    echo -e "${CYAN}  pkill nom${RESET}         → Tuer par nom"
    echo ""
    echo -e "${CYAN}  commande &${RESET}        → Lancer en arrière-plan"
    echo -e "${CYAN}  jobs${RESET}              → Voir les tâches en fond"
    echo -e "${CYAN}  fg %1${RESET}             → Ramener au premier plan"
    echo -e "${CYAN}  nohup cmd &${RESET}       → Continuer après fermeture"
}

aide_archives() {
    print_line
    echo -e "${BOLD}${WHITE}  📦 ARCHIVES${RESET}"
    print_line
    echo -e "${CYAN}  tar -czf archive.tar.gz dossier/${RESET}  → Créer archive"
    echo -e "${CYAN}  tar -xzf archive.tar.gz${RESET}           → Extraire"
    echo -e "${CYAN}  tar -tzf archive.tar.gz${RESET}           → Lister contenu"
    echo ""
    echo -e "${CYAN}  zip -r archive.zip dossier/${RESET}       → Créer zip"
    echo -e "${CYAN}  unzip archive.zip${RESET}                 → Extraire zip"
    echo -e "${CYAN}  unzip -l archive.zip${RESET}              → Lister zip"
}

aide_env() {
    print_line
    echo -e "${BOLD}${WHITE}  🌿 VARIABLES D'ENVIRONNEMENT${RESET}"
    print_line
    echo -e "${CYAN}  echo \$HOME${RESET}        → Afficher une variable"
    echo -e "${CYAN}  echo \$PATH${RESET}        → Chemin des exécutables"
    echo -e "${CYAN}  env${RESET}               → Voir toutes les variables"
    echo -e "${CYAN}  export MA_VAR=valeur${RESET} → Créer une variable"
    echo ""
    echo -e "  ${YELLOW}Pour rendre permanent → ajouter dans ~/.bashrc :${RESET}"
    echo -e "  ${WHITE}echo 'export MA_VAR=valeur' >> ~/.bashrc${RESET}"
    echo -e "  ${WHITE}source ~/.bashrc${RESET}"
}

aide_editeurs() {
    print_line
    echo -e "${BOLD}${WHITE}  📝 ÉDITEURS DE TEXTE${RESET}"
    print_line
    echo -e "${YELLOW}  NANO (facile pour débutants) :${RESET}"
    echo -e "  nano fichier.txt → ouvrir"
    echo -e "  Ctrl+O → sauvegarder | Ctrl+X → quitter | Ctrl+K → couper ligne"
    echo ""
    echo -e "${YELLOW}  VIM (plus puissant) :${RESET}"
    echo -e "  vim fichier.txt → ouvrir"
    echo -e "  i → mode insertion | Echap → mode normal"
    echo -e "  :w → sauvegarder | :q → quitter | :wq → sauvegarder+quitter"
    echo -e "  /mot → chercher | dd → supprimer ligne | yy → copier ligne | p → coller"
}

aide_termux_special() {
    print_line
    echo -e "${BOLD}${WHITE}  📱 COMMANDES SPÉCIALES TERMUX${RESET}"
    print_line
    echo -e "${CYAN}  termux-setup-storage${RESET}     → Accès au stockage Android"
    echo -e "${CYAN}  termux-clipboard-get${RESET}     → Lire le presse-papier"
    echo -e "${CYAN}  termux-clipboard-set 'txt'${RESET} → Écrire dans le presse-papier"
    echo -e "${CYAN}  termux-vibrate${RESET}           → Faire vibrer le téléphone"
    echo -e "${CYAN}  termux-battery-status${RESET}    → Infos batterie"
    echo -e "${CYAN}  termux-location${RESET}          → Position GPS"
    echo -e "${CYAN}  termux-camera-photo img.jpg${RESET} → Prendre une photo"
    echo -e "${CYAN}  termux-share fichier${RESET}     → Partager un fichier Android"
    echo -e "${CYAN}  termux-notification -t 'Titre' -c 'Corps'${RESET} → Notification"
    echo -e "${CYAN}  termux-open-url https://...${RESET} → Ouvrir URL dans le navigateur"
    echo -e "${CYAN}  termux-tts-speak 'texte'${RESET} → Synthèse vocale"
}

# ════════════════════════════════════════════════════════════
#  3 — PYTHON
# ════════════════════════════════════════════════════════════
menu_python() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🐍 PYTHON${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer Python"
    echo -e "  ${GREEN}[2]${RESET}  Installer pip & mettre à jour"
    echo -e "  ${GREEN}[3]${RESET}  Installer bibliothèques populaires"
    echo -e "  ${GREEN}[4]${RESET}  Créer un environnement virtuel"
    echo -e "  ${GREEN}[5]${RESET}  Lancer un script Python"
    echo -e "  ${GREEN}[6]${RESET}  Lister les paquets pip installés"
    echo -e "  ${GREEN}[7]${RESET}  Aide commandes Python"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install python -y
            print_success "Python installé !"
            python --version
            pause; menu_python ;;
        2)
            pip install --upgrade pip
            print_success "pip mis à jour !"
            pause; menu_python ;;
        3)
            echo -e "${BOLD}Bibliothèques disponibles :${RESET}"
            echo "[1] requests   [2] numpy      [3] flask"
            echo "[4] django     [5] pandas     [6] selenium"
            echo "[7] beautifulsoup4  [8] pillow [9] matplotlib"
            echo "[10] fastapi   [11] sqlalchemy [12] cryptography"
            echo "[13] pwntools  [14] scapy     [15] paramiko"
            echo "[16] TOUT installer"
            echo -e "${YELLOW}Ton choix :${RESET} \c"
            read -r lib
            case "$lib" in
                1)  pip install requests ;;
                2)  pip install numpy ;;
                3)  pip install flask ;;
                4)  pip install django ;;
                5)  pip install pandas ;;
                6)  pip install selenium ;;
                7)  pip install beautifulsoup4 ;;
                8)  pip install pillow ;;
                9)  pip install matplotlib ;;
                10) pip install fastapi uvicorn ;;
                11) pip install sqlalchemy ;;
                12) pip install cryptography ;;
                13) pip install pwntools ;;
                14) pip install scapy ;;
                15) pip install paramiko ;;
                16)
                    pip install requests numpy flask django pandas \
                        beautifulsoup4 pillow matplotlib fastapi uvicorn \
                        sqlalchemy cryptography paramiko
                    ;;
            esac
            print_success "Installation terminée !"
            pause; menu_python ;;
        4)
            echo -e "${YELLOW}Nom de l'environnement :${RESET} \c"
            read -r env_name
            python -m venv "$env_name"
            print_success "Environnement '$env_name' créé !"
            echo -e "  ${CYAN}Pour l'activer :${RESET} source $env_name/bin/activate"
            echo -e "  ${CYAN}Pour quitter :${RESET}   deactivate"
            pause; menu_python ;;
        5)
            echo -e "${YELLOW}Chemin du script :${RESET} \c"
            read -r script
            python "$script"
            pause; menu_python ;;
        6)
            pip list
            pause; menu_python ;;
        7)
            print_line
            echo -e "${CYAN}  python --version${RESET}          → Version Python"
            echo -e "${CYAN}  python script.py${RESET}          → Lancer un script"
            echo -e "${CYAN}  python -m http.server 8080${RESET} → Serveur web local"
            echo -e "${CYAN}  python -c 'print(\"hello\")'${RESET} → Code rapide"
            echo -e "${CYAN}  pip install nom${RESET}            → Installer une lib"
            echo -e "${CYAN}  pip freeze > req.txt${RESET}       → Exporter les dépendances"
            echo -e "${CYAN}  pip install -r req.txt${RESET}     → Installer depuis fichier"
            pause; menu_python ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_python ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  4 — NODE.JS
# ════════════════════════════════════════════════════════════
menu_nodejs() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🟢 NODE.JS${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer Node.js & npm"
    echo -e "  ${GREEN}[2]${RESET}  Mettre à jour npm"
    echo -e "  ${GREEN}[3]${RESET}  Installer paquets npm populaires"
    echo -e "  ${GREEN}[4]${RESET}  Créer un projet Node.js"
    echo -e "  ${GREEN}[5]${RESET}  Lancer un fichier JS"
    echo -e "  ${GREEN}[6]${RESET}  Aide commandes Node/npm"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install nodejs -y
            print_success "Node.js installé !"
            node --version && npm --version
            pause; menu_nodejs ;;
        2)
            npm install -g npm@latest
            print_success "npm mis à jour !"
            pause; menu_nodejs ;;
        3)
            echo "[1] express  [2] axios  [3] nodemon  [4] typescript"
            echo "[5] react (create-react-app)  [6] socket.io  [7] jest"
            echo "[8] mongoose  [9] dotenv  [10] pm2"
            echo -e "${YELLOW}Ton choix :${RESET} \c"
            read -r lib
            case "$lib" in
                1)  npm install -g express ;;
                2)  npm install -g axios ;;
                3)  npm install -g nodemon ;;
                4)  npm install -g typescript ;;
                5)  npm install -g create-react-app ;;
                6)  npm install -g socket.io ;;
                7)  npm install -g jest ;;
                8)  npm install -g mongoose ;;
                9)  npm install -g dotenv ;;
                10) npm install -g pm2 ;;
            esac
            print_success "Paquet installé !"
            pause; menu_nodejs ;;
        4)
            echo -e "${YELLOW}Nom du projet :${RESET} \c"
            read -r pname
            mkdir -p "$pname" && cd "$pname" && npm init -y
            print_success "Projet '$pname' créé !"
            pause; menu_nodejs ;;
        5)
            echo -e "${YELLOW}Fichier JS à exécuter :${RESET} \c"
            read -r f
            node "$f"
            pause; menu_nodejs ;;
        6)
            print_line
            echo -e "${CYAN}  node fichier.js${RESET}           → Exécuter"
            echo -e "${CYAN}  npm init -y${RESET}               → Nouveau projet"
            echo -e "${CYAN}  npm install [paquet]${RESET}       → Installer"
            echo -e "${CYAN}  npm install -g [paquet]${RESET}    → Installer globalement"
            echo -e "${CYAN}  npm start / npm run dev${RESET}    → Lancer le projet"
            echo -e "${CYAN}  npm list${RESET}                   → Paquets installés"
            echo -e "${CYAN}  npx [commande]${RESET}             → Exécuter sans installer"
            pause; menu_nodejs ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_nodejs ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  5 — RUST
# ════════════════════════════════════════════════════════════
menu_rust() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🦀 RUST${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer Rust (rustup)"
    echo -e "  ${GREEN}[2]${RESET}  Mettre à jour Rust"
    echo -e "  ${GREEN}[3]${RESET}  Créer un projet Rust"
    echo -e "  ${GREEN}[4]${RESET}  Compiler et lancer un projet"
    echo -e "  ${GREEN}[5]${RESET}  Aide commandes Cargo/Rust"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install rust -y
            print_success "Rust installé !"
            rustc --version && cargo --version
            pause; menu_rust ;;
        2)
            rustup update
            pause; menu_rust ;;
        3)
            echo -e "${YELLOW}Nom du projet :${RESET} \c"
            read -r pname
            cargo new "$pname"
            print_success "Projet '$pname' créé !"
            pause; menu_rust ;;
        4)
            echo -e "${YELLOW}Dossier du projet :${RESET} \c"
            read -r pdir
            cd "$pdir" && cargo run
            pause; menu_rust ;;
        5)
            print_line
            echo -e "${CYAN}  rustc fichier.rs${RESET}   → Compiler un fichier"
            echo -e "${CYAN}  cargo new nom${RESET}       → Nouveau projet"
            echo -e "${CYAN}  cargo build${RESET}         → Compiler"
            echo -e "${CYAN}  cargo run${RESET}           → Compiler et exécuter"
            echo -e "${CYAN}  cargo test${RESET}          → Lancer les tests"
            echo -e "${CYAN}  cargo add [crate]${RESET}   → Ajouter une dépendance"
            echo -e "${CYAN}  cargo update${RESET}        → Mettre à jour les deps"
            pause; menu_rust ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_rust ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  6 — GO
# ════════════════════════════════════════════════════════════
menu_go() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🐹 GO (GOLANG)${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer Go"
    echo -e "  ${GREEN}[2]${RESET}  Créer un projet Go"
    echo -e "  ${GREEN}[3]${RESET}  Compiler et lancer"
    echo -e "  ${GREEN}[4]${RESET}  Aide commandes Go"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install golang -y
            print_success "Go installé !"
            go version
            pause; menu_go ;;
        2)
            echo -e "${YELLOW}Nom du module :${RESET} \c"
            read -r mod
            mkdir -p "$mod" && cd "$mod"
            go mod init "$mod"
            cat > main.go << 'GOEOF'
package main
import "fmt"
func main() {
    fmt.Println("Bonjour depuis Go!")
}
GOEOF
            print_success "Projet '$mod' créé !"
            pause; menu_go ;;
        3)
            echo -e "${YELLOW}Dossier du projet :${RESET} \c"
            read -r pdir
            cd "$pdir" && go run main.go
            pause; menu_go ;;
        4)
            print_line
            echo -e "${CYAN}  go run main.go${RESET}     → Exécuter"
            echo -e "${CYAN}  go build${RESET}           → Compiler"
            echo -e "${CYAN}  go mod init nom${RESET}    → Nouveau module"
            echo -e "${CYAN}  go get [paquet]${RESET}    → Installer une dépendance"
            echo -e "${CYAN}  go test ./...${RESET}      → Lancer les tests"
            echo -e "${CYAN}  go fmt .${RESET}           → Formater le code"
            pause; menu_go ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_go ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  7 — JAVA
# ════════════════════════════════════════════════════════════
menu_java() {
    show_banner
    echo -e "  ${BOLD}${WHITE}☕ JAVA${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer Java (OpenJDK)"
    echo -e "  ${GREEN}[2]${RESET}  Compiler un fichier Java"
    echo -e "  ${GREEN}[3]${RESET}  Exécuter un programme Java"
    echo -e "  ${GREEN}[4]${RESET}  Aide commandes Java"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install openjdk-21 -y
            print_success "Java installé !"
            java --version
            pause; menu_java ;;
        2)
            echo -e "${YELLOW}Fichier .java à compiler :${RESET} \c"
            read -r f
            javac "$f"
            print_success "Compilation terminée !"
            pause; menu_java ;;
        3)
            echo -e "${YELLOW}Nom de la classe (sans .class) :${RESET} \c"
            read -r cls
            java "$cls"
            pause; menu_java ;;
        4)
            print_line
            echo -e "${CYAN}  javac Fichier.java${RESET}  → Compiler"
            echo -e "${CYAN}  java NomClasse${RESET}      → Exécuter"
            echo -e "${CYAN}  java --version${RESET}      → Version Java"
            echo -e "${CYAN}  jar cf app.jar *.class${RESET} → Créer un JAR"
            echo -e "${CYAN}  java -jar app.jar${RESET}   → Exécuter un JAR"
            pause; menu_java ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_java ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  8 — PHP
# ════════════════════════════════════════════════════════════
menu_php() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🐘 PHP${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer PHP"
    echo -e "  ${GREEN}[2]${RESET}  Lancer un serveur PHP local"
    echo -e "  ${GREEN}[3]${RESET}  Installer Composer"
    echo -e "  ${GREEN}[4]${RESET}  Exécuter un fichier PHP"
    echo -e "  ${GREEN}[5]${RESET}  Aide commandes PHP"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install php -y
            print_success "PHP installé !"
            php --version
            pause; menu_php ;;
        2)
            echo -e "${YELLOW}Dossier du projet (. pour actuel) :${RESET} \c"
            read -r d
            echo -e "${CYAN}Serveur lancé sur http://localhost:8080${RESET}"
            php -S 0.0.0.0:8080 -t "${d:-.}"
            pause; menu_php ;;
        3)
            curl -sS https://getcomposer.org/installer | php
            mv composer.phar "$PREFIX/bin/composer"
            print_success "Composer installé !"
            pause; menu_php ;;
        4)
            echo -e "${YELLOW}Fichier PHP :${RESET} \c"
            read -r f
            php "$f"
            pause; menu_php ;;
        5)
            print_line
            echo -e "${CYAN}  php fichier.php${RESET}          → Exécuter"
            echo -e "${CYAN}  php -S localhost:8080${RESET}    → Serveur local"
            echo -e "${CYAN}  composer init${RESET}            → Nouveau projet"
            echo -e "${CYAN}  composer require [paquet]${RESET} → Installer"
            echo -e "${CYAN}  composer install${RESET}         → Installer deps"
            pause; menu_php ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_php ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  9 — RUBY
# ════════════════════════════════════════════════════════════
menu_ruby() {
    show_banner
    echo -e "  ${BOLD}${WHITE}💎 RUBY${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer Ruby"
    echo -e "  ${GREEN}[2]${RESET}  Installer des gems"
    echo -e "  ${GREEN}[3]${RESET}  Exécuter un fichier Ruby"
    echo -e "  ${GREEN}[4]${RESET}  Aide commandes Ruby"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install ruby -y
            print_success "Ruby installé !"
            ruby --version
            pause; menu_ruby ;;
        2)
            echo "[1] rails  [2] sinatra  [3] nokogiri  [4] httparty  [5] pry"
            echo -e "${YELLOW}Ton choix :${RESET} \c"
            read -r gem
            case "$gem" in
                1) gem install rails ;;
                2) gem install sinatra ;;
                3) gem install nokogiri ;;
                4) gem install httparty ;;
                5) gem install pry ;;
            esac
            pause; menu_ruby ;;
        3)
            echo -e "${YELLOW}Fichier Ruby :${RESET} \c"
            read -r f
            ruby "$f"
            pause; menu_ruby ;;
        4)
            print_line
            echo -e "${CYAN}  ruby fichier.rb${RESET}     → Exécuter"
            echo -e "${CYAN}  irb${RESET}                 → Console Ruby interactive"
            echo -e "${CYAN}  gem install nom${RESET}     → Installer une gem"
            echo -e "${CYAN}  gem list${RESET}            → Gems installées"
            echo -e "${CYAN}  bundle install${RESET}      → Installer depuis Gemfile"
            pause; menu_ruby ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_ruby ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  10 — GIT & GITHUB
# ════════════════════════════════════════════════════════════
menu_git() {
    show_banner
    echo -e "  ${BOLD}${WHITE}⚙️ GIT & GITHUB${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Installer Git"
    echo -e "  ${GREEN}[2]${RESET}  Configurer Git (nom & email)"
    echo -e "  ${GREEN}[3]${RESET}  Initialiser un dépôt"
    echo -e "  ${GREEN}[4]${RESET}  Cloner un dépôt"
    echo -e "  ${GREEN}[5]${RESET}  Commandes du quotidien (add, commit, push)"
    echo -e "  ${GREEN}[6]${RESET}  Gestion des branches"
    echo -e "  ${GREEN}[7]${RESET}  Voir l'historique"
    echo -e "  ${GREEN}[8]${RESET}  Aide Git complète"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install git -y
            print_success "Git installé !"
            git --version
            pause; menu_git ;;
        2)
            echo -e "${YELLOW}Ton nom :${RESET} \c"; read -r gname
            echo -e "${YELLOW}Ton email :${RESET} \c"; read -r gemail
            git config --global user.name "$gname"
            git config --global user.email "$gemail"
            git config --global init.defaultBranch main
            print_success "Git configuré !"
            pause; menu_git ;;
        3)
            echo -e "${YELLOW}Dossier du projet :${RESET} \c"; read -r pdir
            mkdir -p "$pdir" && cd "$pdir"
            git init
            print_success "Dépôt initialisé dans $pdir"
            pause; menu_git ;;
        4)
            echo -e "${YELLOW}URL du dépôt à cloner :${RESET} \c"; read -r url
            git clone "$url"
            print_success "Clonage terminé !"
            pause; menu_git ;;
        5)
            echo -e "${YELLOW}Dossier du projet :${RESET} \c"; read -r pdir
            cd "$pdir"
            echo -e "${YELLOW}Message de commit :${RESET} \c"; read -r msg
            git add -A
            git commit -m "$msg"
            echo -e "${YELLOW}Pousser sur GitHub ? (o/n) :${RESET} \c"; read -r push
            if [[ "$push" =~ ^[oOyY]$ ]]; then
                git push
            fi
            pause; menu_git ;;
        6)
            echo -e "${YELLOW}Dossier du projet :${RESET} \c"; read -r pdir
            cd "$pdir"
            echo -e "${BOLD}[1] Créer branche  [2] Changer branche  [3] Lister  [4] Fusionner  [5] Supprimer${RESET}"
            echo -e "${YELLOW}Ton choix :${RESET} \c"; read -r bc
            case "$bc" in
                1) echo -e "${YELLOW}Nom de la branche :${RESET} \c"; read -r bn; git checkout -b "$bn" ;;
                2) echo -e "${YELLOW}Nom de la branche :${RESET} \c"; read -r bn; git checkout "$bn" ;;
                3) git branch -a ;;
                4) echo -e "${YELLOW}Branche à fusionner :${RESET} \c"; read -r bn; git merge "$bn" ;;
                5) echo -e "${YELLOW}Branche à supprimer :${RESET} \c"; read -r bn; git branch -d "$bn" ;;
            esac
            pause; menu_git ;;
        7)
            echo -e "${YELLOW}Dossier du projet :${RESET} \c"; read -r pdir
            cd "$pdir"
            git log --oneline --graph --all
            pause; menu_git ;;
        8)
            print_line
            echo -e "${CYAN}  git status${RESET}             → État du dépôt"
            echo -e "${CYAN}  git diff${RESET}               → Voir les changements"
            echo -e "${CYAN}  git stash${RESET}              → Mettre de côté les modifs"
            echo -e "${CYAN}  git stash pop${RESET}          → Récupérer le stash"
            echo -e "${CYAN}  git pull${RESET}               → Récupérer les mises à jour"
            echo -e "${CYAN}  git revert [commit]${RESET}    → Annuler un commit"
            echo -e "${CYAN}  git reset --hard HEAD${RESET}  → Annuler toutes les modifs"
            echo -e "${CYAN}  git tag v1.0${RESET}           → Créer un tag"
            echo -e "${CYAN}  git remote -v${RESET}          → Voir les remotes"
            echo -e "${CYAN}  git remote add origin URL${RESET} → Lier un remote"
            pause; menu_git ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_git ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  11 — RÉSEAU
# ════════════════════════════════════════════════════════════
menu_reseau() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🌐 RÉSEAU & OUTILS WEB${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Infos réseau (IP, interfaces)"
    echo -e "  ${GREEN}[2]${RESET}  Ping un hôte"
    echo -e "  ${GREEN}[3]${RESET}  Télécharger un fichier (wget/curl)"
    echo -e "  ${GREEN}[4]${RESET}  Tester un port (netcat)"
    echo -e "  ${GREEN}[5]${RESET}  Scanner réseau (nmap)"
    echo -e "  ${GREEN}[6]${RESET}  Serveur HTTP rapide"
    echo -e "  ${GREEN}[7]${RESET}  DNS & whois"
    echo -e "  ${GREEN}[8]${RESET}  SSH — connexion distante"
    echo -e "  ${GREEN}[9]${RESET}  Installer outils réseau"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            echo ""
            print_info "Interfaces réseau :"
            ip addr show 2>/dev/null || ifconfig
            echo ""
            print_info "IP publique :"
            curl -s ifconfig.me && echo ""
            pause; menu_reseau ;;
        2)
            echo -e "${YELLOW}Hôte à pinger :${RESET} \c"; read -r host
            ping -c 4 "$host"
            pause; menu_reseau ;;
        3)
            echo -e "${YELLOW}URL à télécharger :${RESET} \c"; read -r url
            echo -e "${YELLOW}Nom du fichier de sortie :${RESET} \c"; read -r fname
            wget -O "$fname" "$url" || curl -L -o "$fname" "$url"
            print_success "Téléchargement terminé : $fname"
            pause; menu_reseau ;;
        4)
            echo -e "${YELLOW}Hôte :${RESET} \c"; read -r host
            echo -e "${YELLOW}Port :${RESET} \c"; read -r port
            nc -zv "$host" "$port" 2>&1 && print_success "Port $port ouvert !" || print_error "Port $port fermé"
            pause; menu_reseau ;;
        5)
            echo -e "${YELLOW}Cible (IP ou domaine) :${RESET} \c"; read -r target
            echo -e "${BOLD}[1] Scan rapide  [2] Scan ports communs  [3] Détection OS & version${RESET}"
            echo -e "${YELLOW}Type de scan :${RESET} \c"; read -r stype
            case "$stype" in
                1) nmap -F "$target" ;;
                2) nmap --top-ports 100 "$target" ;;
                3) nmap -A "$target" ;;
            esac
            pause; menu_reseau ;;
        6)
            echo -e "${YELLOW}Port (ex: 8080) :${RESET} \c"; read -r port
            print_info "Serveur HTTP lancé sur port $port..."
            python -m http.server "$port"
            pause; menu_reseau ;;
        7)
            echo -e "${YELLOW}Domaine :${RESET} \c"; read -r domain
            echo -e "${BOLD}Résolution DNS :${RESET}"
            nslookup "$domain" 2>/dev/null || host "$domain"
            echo -e "${BOLD}Whois :${RESET}"
            whois "$domain" 2>/dev/null | head -30 || print_warn "whois non disponible (pkg install whois)"
            pause; menu_reseau ;;
        8)
            echo -e "${YELLOW}Utilisateur@hôte :${RESET} \c"; read -r dest
            echo -e "${YELLOW}Port SSH (défaut 22) :${RESET} \c"; read -r sshport
            ssh -p "${sshport:-22}" "$dest"
            pause; menu_reseau ;;
        9)
            pkg install -y nmap netcat-openbsd wget curl openssh whois
            print_success "Outils réseau installés !"
            pause; menu_reseau ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_reseau ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  12 — BASES DE DONNÉES
# ════════════════════════════════════════════════════════════
menu_database() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🗄 BASES DE DONNÉES${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  SQLite — installation & utilisation"
    echo -e "  ${GREEN}[2]${RESET}  MariaDB (MySQL) — installation"
    echo -e "  ${GREEN}[3]${RESET}  Redis — installation"
    echo -e "  ${GREEN}[4]${RESET}  MongoDB — installation"
    echo -e "  ${GREEN}[5]${RESET}  Aide commandes SQL de base"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            pkg install sqlite -y
            print_success "SQLite installé !"
            echo -e "${CYAN}Utilisation : sqlite3 ma_base.db${RESET}"
            pause; menu_database ;;
        2)
            pkg install mariadb -y
            print_success "MariaDB installé !"
            echo -e "${CYAN}Démarrer : mysqld_safe &"
            echo -e "Connexion : mysql -u root${RESET}"
            pause; menu_database ;;
        3)
            pkg install redis -y
            print_success "Redis installé !"
            echo -e "${CYAN}Démarrer : redis-server &"
            echo -e "Connexion : redis-cli${RESET}"
            pause; menu_database ;;
        4)
            pkg install mongodb -y
            print_success "MongoDB installé !"
            echo -e "${CYAN}Démarrer : mongod --dbpath ~/mongodb &"
            echo -e "Connexion : mongosh${RESET}"
            pause; menu_database ;;
        5)
            print_line
            echo -e "${BOLD}  COMMANDES SQL ESSENTIELLES${RESET}"
            echo -e "${CYAN}  CREATE TABLE users (id INTEGER PRIMARY KEY, nom TEXT);${RESET}"
            echo -e "${CYAN}  INSERT INTO users VALUES (1, 'Alice');${RESET}"
            echo -e "${CYAN}  SELECT * FROM users;${RESET}"
            echo -e "${CYAN}  UPDATE users SET nom='Bob' WHERE id=1;${RESET}"
            echo -e "${CYAN}  DELETE FROM users WHERE id=1;${RESET}"
            echo -e "${CYAN}  DROP TABLE users;${RESET}"
            echo -e "${CYAN}  SELECT * FROM users WHERE nom LIKE 'A%';${RESET}"
            echo -e "${CYAN}  SELECT COUNT(*) FROM users;${RESET}"
            pause; menu_database ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_database ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  13 — RECHERCHE DE COMMANDES
# ════════════════════════════════════════════════════════════
recherche_commande() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🔍 RECHERCHER UNE COMMANDE${RESET}"
    print_line
    echo -e "  ${YELLOW}Entrez un mot-clé :${RESET} \c"
    read -r mot

    found=0

    declare -A commandes=(
        ["ls"]="Lister les fichiers d'un dossier | Usage: ls -la"
        ["cd"]="Changer de répertoire | Usage: cd MonDossier"
        ["pwd"]="Afficher le chemin actuel | Usage: pwd"
        ["mkdir"]="Créer un dossier | Usage: mkdir NomDossier"
        ["rm"]="Supprimer fichier ou dossier | Usage: rm fichier.txt / rm -rf dossier"
        ["cp"]="Copier un fichier | Usage: cp source.txt dest.txt"
        ["mv"]="Déplacer/renommer un fichier | Usage: mv vieux.txt nouveau.txt"
        ["cat"]="Afficher le contenu d'un fichier | Usage: cat fichier.txt"
        ["grep"]="Chercher du texte dans un fichier | Usage: grep 'mot' fichier"
        ["chmod"]="Modifier les permissions | Usage: chmod 755 script.sh"
        ["curl"]="Télécharger une URL | Usage: curl -o fichier.zip URL"
        ["wget"]="Télécharger un fichier | Usage: wget URL"
        ["git"]="Gestion de versions | Usage: git init / git clone URL"
        ["pip"]="Gestionnaire de paquets Python | Usage: pip install requests"
        ["npm"]="Gestionnaire de paquets Node.js | Usage: npm install express"
        ["pkg"]="Gestionnaire de paquets Termux | Usage: pkg install python"
        ["ssh"]="Connexion sécurisée distante | Usage: ssh user@hôte"
        ["nmap"]="Scanner réseau | Usage: nmap -F 192.168.1.1"
        ["ping"]="Tester la connectivité | Usage: ping google.com"
        ["tar"]="Archiver/extraire des fichiers | Usage: tar -czf arch.tar.gz dossier/"
        ["zip"]="Créer une archive ZIP | Usage: zip -r arch.zip dossier/"
        ["python"]="Lancer Python | Usage: python script.py"
        ["node"]="Lancer Node.js | Usage: node script.js"
        ["nano"]="Éditeur de texte simple | Usage: nano fichier.txt"
        ["vim"]="Éditeur de texte avancé | Usage: vim fichier.txt"
        ["ps"]="Lister les processus | Usage: ps aux"
        ["kill"]="Arrêter un processus | Usage: kill -9 PID"
        ["top"]="Moniteur de processus | Usage: top"
        ["find"]="Chercher des fichiers | Usage: find . -name '*.py'"
        ["sed"]="Modifier du texte | Usage: sed 's/avant/après/g' fichier"
        ["awk"]="Traitement de colonnes | Usage: awk '{print \$1}' fichier"
        ["sort"]="Trier des lignes | Usage: sort fichier.txt"
        ["diff"]="Comparer deux fichiers | Usage: diff fichier1 fichier2"
        ["nc"]="Netcat — communication réseau | Usage: nc -zv hôte port"
        ["sqlite3"]="Base de données SQLite | Usage: sqlite3 base.db"
        ["cargo"]="Gestionnaire Rust | Usage: cargo new projet"
        ["go"]="Exécuter du Go | Usage: go run main.go"
        ["ruby"]="Lancer Ruby | Usage: ruby script.rb"
        ["java"]="Exécuter Java | Usage: java NomClasse"
        ["php"]="Exécuter PHP | Usage: php script.php"
        ["figlet"]="Texte ASCII art | Usage: figlet 'CID Fsociety'"
        ["du"]="Taille des fichiers | Usage: du -sh *"
        ["df"]="Espace disque | Usage: df -h"
        ["htop"]="Moniteur avancé | Usage: htop"
        ["ifconfig"]="Infos réseau | Usage: ifconfig"
        ["nslookup"]="Résolution DNS | Usage: nslookup google.com"
        ["whois"]="Infos sur un domaine | Usage: whois google.com"
    )

    echo ""
    for cmd in "${!commandes[@]}"; do
        if [[ "$cmd" == *"$mot"* ]] || [[ "${commandes[$cmd]}" == *"$mot"* ]]; then
            echo -e "  ${GREEN}${BOLD}$cmd${RESET} — ${commandes[$cmd]}"
            found=1
        fi
    done

    if [[ $found -eq 0 ]]; then
        print_warn "Aucune commande trouvée pour '$mot'"
        print_info "Essaie : man $mot  ou  $mot --help"
    fi

    pause; main_menu
}

# ════════════════════════════════════════════════════════════
#  14 — NETTOYAGE
# ════════════════════════════════════════════════════════════
menu_nettoyage() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🧹 NETTOYAGE DU SYSTÈME${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Nettoyer le cache apt"
    echo -e "  ${GREEN}[2]${RESET}  Supprimer les paquets inutilisés"
    echo -e "  ${GREEN}[3]${RESET}  Vider le dossier /tmp"
    echo -e "  ${GREEN}[4]${RESET}  Afficher les gros fichiers"
    echo -e "  ${GREEN}[5]${RESET}  Nettoyage complet (tout en un)"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            apt clean && apt autoclean
            print_success "Cache nettoyé !"
            pause; menu_nettoyage ;;
        2)
            apt autoremove -y
            print_success "Paquets inutiles supprimés !"
            pause; menu_nettoyage ;;
        3)
            rm -rf /tmp/* 2>/dev/null
            print_success "/tmp vidé !"
            pause; menu_nettoyage ;;
        4)
            echo ""
            print_info "Gros fichiers dans $HOME :"
            find "$HOME" -type f -size +10M -exec ls -lh {} \; 2>/dev/null | sort -k5 -rh | head -20
            pause; menu_nettoyage ;;
        5)
            print_warn "Nettoyage complet en cours..."
            apt clean && apt autoclean && apt autoremove -y
            rm -rf /tmp/* 2>/dev/null
            pip cache purge 2>/dev/null
            npm cache clean --force 2>/dev/null
            print_success "Nettoyage complet terminé !"
            pause; menu_nettoyage ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_nettoyage ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  15 — MISE À JOUR COMPLÈTE
# ════════════════════════════════════════════════════════════
mise_a_jour_complete() {
    show_banner
    echo -e "  ${BOLD}${WHITE}🔄 MISE À JOUR COMPLÈTE${RESET}"
    print_line
    print_warn "Ceci va mettre à jour :"
    echo "  • Paquets Termux (pkg)"
    echo "  • pip Python"
    echo "  • npm Node.js"
    echo ""
    if confirm; then
        print_info "Mise à jour Termux..."
        pkg update -y && pkg upgrade -y
        print_success "Termux mis à jour !"

        if command -v pip &>/dev/null; then
            print_info "Mise à jour pip..."
            pip install --upgrade pip
            print_success "pip mis à jour !"
        fi

        if command -v npm &>/dev/null; then
            print_info "Mise à jour npm..."
            npm update -g
            print_success "npm mis à jour !"
        fi

        if command -v rustup &>/dev/null; then
            print_info "Mise à jour Rust..."
            rustup update
            print_success "Rust mis à jour !"
        fi

        print_success "🎉 Tout est à jour !"
    fi
    pause; main_menu
}

# ════════════════════════════════════════════════════════════
#  16 — INFORMATIONS SYSTÈME
# ════════════════════════════════════════════════════════════
info_systeme() {
    show_banner
    echo -e "  ${BOLD}${WHITE}📊 INFORMATIONS SYSTÈME${RESET}"
    print_line
    echo -e "  ${CYAN}OS :${RESET}            $(uname -o 2>/dev/null || uname -s)"
    echo -e "  ${CYAN}Kernel :${RESET}        $(uname -r)"
    echo -e "  ${CYAN}Architecture :${RESET}  $(uname -m)"
    echo -e "  ${CYAN}Hostname :${RESET}      $(hostname)"
    echo -e "  ${CYAN}Utilisateur :${RESET}   $(whoami)"
    echo -e "  ${CYAN}Uptime :${RESET}        $(uptime -p 2>/dev/null || uptime)"
    echo ""
    print_line
    echo -e "  ${BOLD}💾 STOCKAGE${RESET}"
    df -h | grep -v tmpfs | grep -v devtmpfs
    echo ""
    print_line
    echo -e "  ${BOLD}🧠 MÉMOIRE${RESET}"
    free -h 2>/dev/null || cat /proc/meminfo | head -5
    echo ""
    print_line
    echo -e "  ${BOLD}🔧 LANGAGES INSTALLÉS${RESET}"
    command -v python  &>/dev/null && echo -e "  ${GREEN}✔${RESET} Python  : $(python --version 2>&1)"
    command -v python3 &>/dev/null && echo -e "  ${GREEN}✔${RESET} Python3 : $(python3 --version 2>&1)"
    command -v node    &>/dev/null && echo -e "  ${GREEN}✔${RESET} Node.js : $(node --version)"
    command -v npm     &>/dev/null && echo -e "  ${GREEN}✔${RESET} npm     : $(npm --version)"
    command -v rustc   &>/dev/null && echo -e "  ${GREEN}✔${RESET} Rust    : $(rustc --version)"
    command -v go      &>/dev/null && echo -e "  ${GREEN}✔${RESET} Go      : $(go version)"
    command -v java    &>/dev/null && echo -e "  ${GREEN}✔${RESET} Java    : $(java --version 2>&1 | head -1)"
    command -v php     &>/dev/null && echo -e "  ${GREEN}✔${RESET} PHP     : $(php --version | head -1)"
    command -v ruby    &>/dev/null && echo -e "  ${GREEN}✔${RESET} Ruby    : $(ruby --version)"
    command -v git     &>/dev/null && echo -e "  ${GREEN}✔${RESET} Git     : $(git --version)"
    command -v sqlite3 &>/dev/null && echo -e "  ${GREEN}✔${RESET} SQLite  : $(sqlite3 --version)"

    pause; main_menu
}

# ════════════════════════════════════════════════════════════
#  17 — AIDE & DOCUMENTATION
# ════════════════════════════════════════════════════════════
menu_aide() {
    show_banner
    echo -e "  ${BOLD}${WHITE}📚 AIDE & DOCUMENTATION${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Guide débutant Termux (première utilisation)"
    echo -e "  ${GREEN}[2]${RESET}  Raccourcis clavier utiles"
    echo -e "  ${GREEN}[3]${RESET}  Astuces et conseils"
    echo -e "  ${GREEN}[4]${RESET}  À propos de CID Fsociety"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            print_line
            echo -e "${BOLD}${WHITE}  🚀 GUIDE DÉBUTANT TERMUX${RESET}"
            print_line
            echo -e "${YELLOW}  1. Première mise à jour :${RESET}"
            echo "     pkg update && pkg upgrade"
            echo ""
            echo -e "${YELLOW}  2. Accéder au stockage Android :${RESET}"
            echo "     termux-setup-storage"
            echo "     → Le dossier ~/storage/shared sera créé"
            echo ""
            echo -e "${YELLOW}  3. Installer les essentiels :${RESET}"
            echo "     pkg install python git curl wget nano"
            echo ""
            echo -e "${YELLOW}  4. Ton dossier personnel :${RESET}"
            echo "     /data/data/com.termux/files/home"
            echo "     Raccourci : ~"
            echo ""
            echo -e "${YELLOW}  5. Astuces rapides :${RESET}"
            echo "     • Glisse vers la gauche → volet de contrôle"
            echo "     • Appui long → copier/coller"
            echo "     • Volume bas + Q → Tab auto-complétion"
            echo "     • Ctrl+C → annuler la commande en cours"
            echo "     • Ctrl+D ou exit → quitter Termux"
            pause; menu_aide ;;
        2)
            print_line
            echo -e "${BOLD}${WHITE}  ⌨️ RACCOURCIS CLAVIER TERMUX${RESET}"
            print_line
            echo -e "${CYAN}  Ctrl+C${RESET}    → Annuler / arrêter la commande"
            echo -e "${CYAN}  Ctrl+D${RESET}    → Fermer le terminal"
            echo -e "${CYAN}  Ctrl+L${RESET}    → Effacer l'écran (= clear)"
            echo -e "${CYAN}  Ctrl+Z${RESET}    → Mettre en pause (puis: fg pour reprendre)"
            echo -e "${CYAN}  Tab${RESET}       → Auto-complétion"
            echo -e "${CYAN}  ↑ / ↓${RESET}    → Historique des commandes"
            echo -e "${CYAN}  Ctrl+A${RESET}    → Début de la ligne"
            echo -e "${CYAN}  Ctrl+E${RESET}    → Fin de la ligne"
            echo -e "${CYAN}  Ctrl+R${RESET}    → Recherche dans l'historique"
            echo -e "${CYAN}  !!${RESET}        → Répéter la dernière commande"
            echo -e "${CYAN}  !git${RESET}      → Répéter la dernière commande git..."
            pause; menu_aide ;;
        3)
            print_line
            echo -e "${BOLD}${WHITE}  💡 ASTUCES & CONSEILS${RESET}"
            print_line
            echo -e "${YELLOW}  • Alias utiles à ajouter dans ~/.bashrc :${RESET}"
            echo "    alias ll='ls -la'"
            echo "    alias cls='clear'"
            echo "    alias update='pkg update && pkg upgrade -y'"
            echo "    alias py='python'"
            echo ""
            echo -e "${YELLOW}  • Relancer .bashrc sans redémarrer :${RESET}"
            echo "    source ~/.bashrc"
            echo ""
            echo -e "${YELLOW}  • Voir les 10 dernières commandes :${RESET}"
            echo "    history | tail"
            echo ""
            echo -e "${YELLOW}  • Rediriger la sortie dans un fichier :${RESET}"
            echo "    commande > sortie.txt"
            echo "    commande >> sortie.txt  (ajouter sans écraser)"
            echo ""
            echo -e "${YELLOW}  • Enchainer des commandes :${RESET}"
            echo "    cmd1 && cmd2  (si cmd1 réussit)"
            echo "    cmd1 || cmd2  (si cmd1 échoue)"
            echo "    cmd1 ; cmd2   (toujours)"
            echo "    cmd1 | cmd2   (pipe : sortie → entrée)"
            pause; menu_aide ;;
        4)
            print_line
            echo -e "${BOLD}${WHITE}  ℹ️ À PROPOS${RESET}"
            print_line
            echo -e "  ${MAGENTA}CID FSOCIETY Termux Toolkit v1.0${RESET}"
            echo ""
            echo "  Un outil tout-en-un créé pour les débutants sous Termux."
            echo "  Chaque menu explique les commandes avec des exemples."
            echo ""
            echo -e "  ${CYAN}Fonctionnalités :${RESET}"
            echo "  • Gestion complète de Termux"
            echo "  • Support de 7 langages de programmation"
            echo "  • Outils réseau et sécurité"
            echo "  • Bases de données"
            echo "  • Recherche de commandes"
            echo "  • Documentation intégrée"
            echo ""
            echo -e "  ${YELLOW}Pour signaler un bug ou contribuer :${RESET}"
            echo "  github.com/cid-fsociety"
            pause; menu_aide ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_aide ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  18 — PARAMÈTRES
# ════════════════════════════════════════════════════════════
menu_parametres() {
    show_banner
    echo -e "  ${BOLD}${WHITE}⚙️ PARAMÈTRES & CONFIGURATION${RESET}"
    print_line
    echo -e "  ${GREEN}[1]${RESET}  Changer la police Termux"
    echo -e "  ${GREEN}[2]${RESET}  Configurer .bashrc (alias utiles)"
    echo -e "  ${GREEN}[3]${RESET}  Changer l'interpréteur de shell"
    echo -e "  ${GREEN}[4]${RESET}  Configurer SSH (clé publique)"
    echo -e "  ${GREEN}[5]${RESET}  Sauvegarder la liste des paquets installés"
    echo -e "  ${GREEN}[6]${RESET}  Restaurer les paquets depuis une sauvegarde"
    echo -e "  ${RED}[0]${RESET}   ← Retour"
    echo ""
    echo -e "  ${YELLOW}Ton choix :${RESET} \c"
    read -r c
    case "$c" in
        1)
            print_info "Pour changer la police :"
            echo "  1. Télécharge une police .ttf"
            echo "  2. Copie-la dans ~/.termux/font.ttf"
            echo "  3. Lance : termux-reload-settings"
            echo ""
            print_info "Polices recommandées : FiraCode, JetBrainsMono, Hack"
            echo "  wget -O ~/.termux/font.ttf https://github.com/tonsky/FiraCode/..."
            pause; menu_parametres ;;
        2)
            print_info "Ajout des alias utiles dans ~/.bashrc..."
            cat >> ~/.bashrc << 'BASHEOF'

# === CID FSOCIETY ALIASES ===
alias ll='ls -la --color=auto'
alias cls='clear'
alias update='pkg update -y && pkg upgrade -y'
alias py='python'
alias py3='python3'
alias please='sudo'
alias h='history | tail -20'
alias myip='curl -s ifconfig.me && echo'
alias ports='netstat -tuln 2>/dev/null || ss -tuln'
alias sizeof='du -sh'
alias mkcd='function _mkcd(){ mkdir -p "$1" && cd "$1"; }; _mkcd'
# ============================
BASHEOF
            source ~/.bashrc 2>/dev/null
            print_success "Alias ajoutés ! Relance ~/.bashrc avec : source ~/.bashrc"
            pause; menu_parametres ;;
        3)
            echo -e "${YELLOW}Shells disponibles :${RESET}"
            cat /etc/shells 2>/dev/null || ls "$PREFIX/bin"/*sh 2>/dev/null
            echo ""
            echo -e "${YELLOW}Installer zsh ? (o/n) :${RESET} \c"; read -r zsh_inst
            if [[ "$zsh_inst" =~ ^[oOyY]$ ]]; then
                pkg install zsh -y
                chsh -s zsh
                print_success "zsh installé ! Redémarre Termux pour l'activer."
            fi
            pause; menu_parametres ;;
        4)
            print_info "Génération d'une clé SSH..."
            ssh-keygen -t ed25519 -C "cid-fsociety"
            print_success "Clé générée dans ~/.ssh/"
            echo -e "${CYAN}Clé publique (à copier sur le serveur) :${RESET}"
            cat ~/.ssh/id_ed25519.pub 2>/dev/null
            pause; menu_parametres ;;
        5)
            backup_file="$HOME/termux_packages_$(date +%Y%m%d).txt"
            pkg list-installed | awk '{print $1}' > "$backup_file"
            print_success "Liste sauvegardée dans : $backup_file"
            pause; menu_parametres ;;
        6)
            echo -e "${YELLOW}Chemin du fichier de sauvegarde :${RESET} \c"; read -r bfile
            if [[ -f "$bfile" ]]; then
                while read -r p; do
                    pkg install "$p" -y 2>/dev/null
                done < "$bfile"
                print_success "Paquets restaurés !"
            else
                print_error "Fichier introuvable : $bfile"
            fi
            pause; menu_parametres ;;
        0) main_menu ;;
        *) print_error "Choix invalide"; sleep 1; menu_parametres ;;
    esac
}

# ════════════════════════════════════════════════════════════
#  QUITTER
# ════════════════════════════════════════════════════════════
quitter() {
    show_banner
    echo -e "  ${MAGENTA}${BOLD}Merci d'avoir utilisé CID FSOCIETY Toolkit !${RESET}"
    echo ""
    echo -e "  ${CYAN}« Le savoir est la seule arme qui grandit quand on la partage »${RESET}"
    echo ""
    print_line
    echo ""
    exit 0
}

# ════════════════════════════════════════════════════════════
#  POINT D'ENTRÉE
# ════════════════════════════════════════════════════════════
main_menu
