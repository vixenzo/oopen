# Hiboutik sur le TPE Feitian F20

Le F20 est un terminal Android (Android 10) sans Google Play. Pour avoir
Hiboutik dessus, on installe un navigateur (Firefox, APK officiel Mozilla)
par câble USB depuis un PC, puis on ouvre l'adresse de la caisse. Le script
`installer-f20.bat` fait tout ça : il télécharge ADB et Firefox, installe
Firefox sur le F20 et ouvre Hiboutik.

## 1. Sur le F20 : activer le débogage USB (une seule fois)

Procédure officielle Feitian :

1. `Paramètres` > `À propos du téléphone` > appuyer 6 ou 7 fois de suite sur
   `Numéro de build` jusqu'au message « Vous êtes maintenant développeur ».
2. `Paramètres` > `Système` > `Avancé` > `Options pour les développeurs` >
   activer `Débogage USB`.

Si ça bloque :

- **Mot de passe demandé pour entrer dans les Paramètres** : c'est celui du
  fournisseur du terminal (Feitian, la banque ou le revendeur). Il faut le leur demander.
- **Pas de `Numéro de build`, ou rien ne se passe en tapant dessus** : les
  Paramètres sont bridés par le fournisseur. Passer par la clé USB (section
  « Sans PC » ci-dessous), qui ne demande pas le débogage.
- **`Débogage USB` grisé** : le terminal est géré à distance (plateforme
  STORM de Feitian). Seul le fournisseur peut le débloquer. Clé USB aussi.
- **Le PC ne voit rien une fois activé** : sur le F20, tirer la barre de
  notifications, toucher « Chargement de cet appareil via USB » et choisir
  « Transfert de fichiers ». Changer de câble si besoin.

## 2. Sur le PC : lancer le script

1. Ouvrir `installer-f20.bat` avec le Bloc-notes et remplacer `moncompte` par
   le nom de votre compte Hiboutik (l'adresse `xxx.hiboutik.com`). Enregistrer.
2. Brancher le F20 en USB sur le PC.
3. Double-cliquer sur `installer-f20.bat`.
4. Sur l'écran du F20, une fenêtre « Autoriser le débogage USB ? » apparaît :
   cocher « Toujours autoriser », puis OK.
5. Attendre le message `OK : Hiboutik est ouvert dans Firefox sur le F20`.

Sur Linux ou Mac, même chose avec `installer-f20.sh` (adb doit être installé).

Si Windows ne voit pas le F20 (le script attend indéfiniment) : essayer un
autre câble USB (certains ne font que la charge), un autre port, ou installer
le pilote USB Android de Feitian fourni avec le terminal.

## 3. Sur le F20 : finir l'installation

1. Dans Firefox, se connecter à Hiboutik avec vos identifiants.
2. Menu Firefox (3 points en bas à droite) > `Ajouter à l'écran d'accueil`.
   Une icône Hiboutik apparaît sur l'accueil du F20, en plein écran.
3. Optionnel, pour ne pas ressaisir le mot de passe : dans Firefox,
   `Paramètres` > `Connexions et mots de passe` > enregistrer.

## Sans PC : installation par clé USB

Le F20 accepte aussi un APK depuis une clé USB (adaptateur OTG) ou une carte SD :
télécharger le fichier APK Firefox ci-dessous sur n'importe quel ordinateur
(ou depuis un téléphone), le copier sur la clé, brancher la clé au F20, ouvrir
le gestionnaire de fichiers du F20 (ou `Paramètres` > `Stockage` > la clé) et
toucher le fichier pour l'installer. Si le F20 refuse avec « installation
d'applications inconnues », accepter la demande d'autorisation pour le
gestionnaire de fichiers. Une fois Firefox installé, taper l'adresse Hiboutik
et faire « Ajouter à l'écran d'accueil ». Aucun débogage USB nécessaire.

- Firefox arm64 : https://ftp.mozilla.org/pub/fenix/releases/155.0/android/fenix-155.0-android-arm64-v8a/fenix-155.0.multi.android-arm64-v8a.apk
- Firefox armv7 (si le premier refuse de s'installer) : https://ftp.mozilla.org/pub/fenix/releases/155.0/android/fenix-155.0-android-armeabi-v7a/fenix-155.0.multi.android-armeabi-v7a.apk

## Sans clé USB : câble en mode « transfert de fichiers » ou Bluetooth

Aucune de ces deux méthodes ne demande le débogage USB.

**Par le câble USB (PC)**

1. Télécharger l'APK Firefox (lien ci-dessus) sur le PC.
2. Brancher le F20 au PC. Sur le F20, tirer la barre de notifications,
   toucher « Chargement de cet appareil via USB » et choisir
   « Transfert de fichiers ».
3. Sur le PC, le F20 apparaît dans l'Explorateur comme un téléphone.
   Copier l'APK dans son dossier `Download`.
4. Sur le F20 : `Paramètres` > `Stockage` > `Fichiers` (ou l'application
   « Fichiers » / « Téléchargements ») > `Download` > toucher l'APK > Installer.
   Accepter « installation d'applications inconnues » si demandé.

**Par Bluetooth (depuis un téléphone Android)**

1. Sur le téléphone, télécharger l'APK Firefox avec le lien ci-dessus
   (il arrive dans `Téléchargements`).
2. Sur le F20 : `Paramètres` > `Appareils connectés` > `Bluetooth` activé,
   rester sur cet écran pour que le F20 soit visible. Appairer les deux appareils.
3. Sur le téléphone : ouvrir `Fichiers` > `Téléchargements`, appui long sur
   l'APK > `Partager` > `Bluetooth` > choisir le F20. Accepter la réception sur le F20.
4. Sur le F20 : notification « Fichier reçu », ou `Paramètres` > `Stockage` >
   `Fichiers` > dossier `Bluetooth` ou `Download` > toucher l'APK > Installer.

## Terminal « de production » : ce que dit Feitian

La FAQ officielle Feitian distingue deux cas :

- **Terminal de développement** (échantillon) : débogage USB activable,
  `adb install` ou clé OTG fonctionnent.
- **Terminal de production** (livré par une banque ou un prestataire de
  paiement) : « Can third party app be installed to production version? »
  Réponse Feitian : envoyer l'APK à Feitian pour signature et préinstallation,
  ou le déployer via la plateforme STORM, ou obtenir une clé de signature.
  Le fournisseur peut aussi avoir mis un mot de passe sur les Paramètres.

Autrement dit, si le F20 vient d'un prestataire de paiement, c'est lui qui
doit installer Firefox (ou n'importe quelle appli) via STORM. Demander
« pouvez-vous déployer un navigateur, Firefox ou Chrome, sur mon F20 via
STORM, pour utiliser ma caisse Hiboutik ». Certains prestataires ont déjà un
navigateur dans leur catalogue d'applications.

Feitian mentionne aussi le débogage par réseau (`adb connect <IP du F20>`)
quand le port USB est occupé, mais il faut de toute façon que le débogage
soit activé sur le terminal.

## Si le F20 reste verrouillé : autres solutions

**1. Inverser les rôles (marche tout de suite, rien à installer sur le F20)**

Hiboutik tourne sur le téléphone Android (appli gratuite « Hiboutik logiciel
de caisse » sur le Play Store), une tablette ou un PC. Le F20 sert uniquement
à encaisser la carte : on lit le total dans Hiboutik, on le tape sur le F20.
C'est exactement le mode de fonctionnement que Hiboutik décrit avec Yavin,
SumUp ou Payplug : la caisse sur un appareil, le TPE à côté.

**2. Lien automatique caisse → F20 selon l'appli de paiement du F20**

Regarder quelle appli de paiement est installée sur le F20 (Yavin, Payplug,
SumUp, Viva, banque...). Si ce prestataire est dans `Paramètres` > `Apps`
d'Hiboutik (Yavin, SumUp, Payplug, Pax/Nepting...), l'activer avec les
identifiants du terminal : le montant part alors tout seul d'Hiboutik vers le
F20, sans navigateur sur le F20.

**3. Demander au prestataire de pousser un navigateur via STORM**

Seule façon d'avoir Hiboutik affiché sur l'écran du F20 lui-même.

**4. Changer de terminal**

Des revendeurs (ex. e-monetique.com) vendent des TPE avec l'intégration
Hiboutik déjà prête, et les TPE Yavin ou SumUp s'intègrent nativement.

**5. Bricolage, non fiable** : sur un Android verrouillé, un Wi-Fi avec
portail captif ouvre un mini-navigateur (l'écran de connexion Wi-Fi) depuis
lequel on peut suivre un lien vers Hiboutik. Ça se referme dès que le réseau
est validé et ça demande un routeur configuré exprès. À oublier pour une
caisse au quotidien.

## À savoir

- **Paiement CB** : Hiboutik dans le navigateur ne déclenche pas le paiement
  sur le F20 lui-même. Vous encaissez la vente dans Hiboutik, puis vous tapez
  le montant dans l'application de paiement bancaire du F20. Le lien
  automatique caisse/TPE (protocole Concert) ne concerne que les terminaux
  Ingenico/Verifone/Pax en réseau, voir `../pc/README.md`.
- **Impression** : l'imprimante intégrée du F20 n'est pas pilotée par le
  navigateur. Hiboutik propose une application Android d'impression (Himp,
  APK sur https://www.hiboutik.com/fr/telechargements/) qui gère les
  imprimantes Bluetooth ou réseau, pas garantie sur l'imprimante interne du F20.
- **Signature / STORM** : en production, Feitian recommande de faire signer
  l'APK ou de le déployer via leur plateforme STORM. L'installation ADB
  fonctionne tant que le débogage USB est disponible sur votre terminal.

## Sources

- FAQ Feitian (débogage USB, adb install, clé OTG) : https://www.ftsafe.com/payment/faq/
- Firefox pour Android, dépôt officiel Mozilla : https://ftp.mozilla.org/pub/fenix/releases/
- ADB (platform-tools) officiel Google : https://dl.google.com/android/repository/platform-tools-latest-windows.zip
