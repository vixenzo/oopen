# Hiboutik + TPE dans le navigateur

Objectif : brancher le TPE, lancer un script, et avoir Hiboutik en plein écran
avec le bouton « Envoyer au TPE » qui fonctionne.

## Comment ça marche

Hiboutik tourne dans le navigateur (site web), mais le navigateur ne peut pas
parler tout seul au TPE. C'est le petit programme **HibouLink** (fourni par
Hiboutik, gratuit) qui fait le lien : il tourne en arrière-plan sur le PC,
écoute sur `http://127.0.0.1:40009`, et envoie le montant à encaisser au TPE.
Il gère aussi l'imprimante tickets.

Le TPE doit être **en réseau** (Ethernet ou Wifi, même box que le PC) et parler
le protocole **Concert / Caisse V3**. C'est le cas des Ingenico DESK 5000,
MOVE 5000, Verifone E285, V200c, et de certains Pax. Un TPE branché
uniquement en USB ne suffit pas pour Hiboutik.

## Étapes (à faire une seule fois)

1. **Brancher le TPE au réseau** (câble Ethernet sur la box, ou Wifi du magasin).
2. **Activer la connexion caisse sur le TPE**
   - DESK 5000 / MOVE 5000 : `Panneau de contrôle` > `Connexion caisse` >
     activer la connexion caisse en IP (`IP/Eth`).
   - Autres modèles : activer le protocole caisse « Concert ».
3. **Noter l'adresse IP du TPE**
   - Sur le TPE : `Panneau de contrôle` > `Paramètres terminal` >
     `Moyens de communication` > `Ethernet`.
   - Ou dans l'interface de la box, liste des appareils connectés.
   - Conseil : fixer cette IP dans la box (bail DHCP fixe) pour qu'elle ne
     change pas au redémarrage.
4. **Installer HibouLink sur le PC de caisse**
   - Dans Hiboutik : `Paramètres` > `Impression` > `HibouLink`, télécharger la
     version Windows (ou Mac / Linux) et l'installer.
   - Lien direct Windows : https://www.hiboutik.com/docs/hiboulink/HibouLink-installer.exe
   - Vérifier qu'il tourne : ouvrir http://127.0.0.1:40009/config/ dans le navigateur.
   - Le mettre au démarrage de Windows (raccourci dans
     `shell:startup`) pour ne plus y penser.
5. **Déclarer le TPE dans Hiboutik**
   - `Paramètres` > `Points de vente et emplacement stock`.
   - Champ `TPE` : l'IP du TPE suivie de `:8888`, ex. `192.168.1.15:8888`.
   - Enregistrer.
6. **Configurer le script de lancement**
   - Ouvrir `lancer-hiboutik.bat` (Windows) ou `lancer-hiboutik.sh` (Linux)
     et remplacer `moncompte` par le nom de votre compte Hiboutik
     (l'adresse que vous tapez pour vous connecter, `xxx.hiboutik.com`).
   - Windows : mettre un raccourci du `.bat` dans le dossier `shell:startup`
     pour que la caisse s'ouvre toute seule à l'allumage.

## Utilisation au quotidien

- Allumer le PC et le TPE. Le script lance HibouLink si besoin, puis Chrome
  en plein écran sur Hiboutik.
- Lors d'une vente, paiement CB > bouton **« Envoyer au TPE »** : le montant
  s'affiche sur le terminal, le client tape sa carte, la vente se valide.
- Quitter le mode plein écran : `Alt + F4` (Windows) ou fermer la fenêtre.

## Si ça ne marche pas

| Symptôme | À vérifier |
|---|---|
| Pas de bouton « Envoyer au TPE » | Champ `TPE` vide dans Paramètres > Points de vente |
| Le montant n'arrive pas sur le TPE | HibouLink lancé ? http://127.0.0.1:40009/config/ répond ? IP du TPE encore la même ? |
| Le TPE ne répond pas | Connexion caisse IP activée sur le TPE, TPE et PC sur le même réseau |
| Pare-feu / antivirus | Autoriser HibouLink (port 40009 local, port 8888 vers le TPE) |

## Sources officielles Hiboutik

- Terminal via Concert (Caisse V3) : https://faq.hiboutik.com/fr/materiel/terminal-de-paiement-via-concert-france-caisse-v3
- Connecteur HibouLink : https://faq.hiboutik.com/fr/materiel/connecteur-hiboulink
- Téléchargements : https://www.hiboutik.com/fr/telechargements/
- Terminal Pax via Nepting : https://faq.hiboutik.com/fr/materiel/terminal-de-paiement-pax-via-nepting-france
