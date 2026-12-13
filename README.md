# Windows et NVDA dans un conteneur

Un Windows 11 en français, avec le lecteur d'écran NVDA déjà installé, qui tourne dans Docker. Il sert à tester les pages au lecteur d'écran pendant le cours d'accessibilité.

Le conteneur utilise [dockur/windows](https://github.com/dockur/windows) : au premier lancement, il télécharge Windows chez Microsoft et l'installe tout seul, puis installe NVDA.

> **À faire avant le cours.** Le premier lancement télécharge environ 6 Go et prend de 20 à 40 minutes (22 minutes sur une machine récente avec une bonne connexion).

## Prérequis

- Linux, avec la virtualisation activée : `ls /dev/kvm` doit afficher le fichier.
- Docker Engine et le plugin Compose (`docker compose version`). **Pas Docker Desktop**, qui ne donne pas accès à KVM.
- Votre utilisateur dans le groupe `docker`.
- 4 Go de RAM libres et environ 25 Go d'espace disque.

Sur Ubuntu ou Debian :

```bash
sudo apt install -y docker.io docker-compose-v2
sudo usermod -aG docker $USER   # then log out and back in
```

## Lancer Windows

```bash
docker compose up -d
```

Ouvrez http://localhost:8006 dans votre navigateur pour suivre l'installation. Windows redémarre plusieurs fois : c'est normal. C'est fini quand le bureau s'affiche.

Les fois suivantes, `docker compose up -d` démarre Windows en une minute.

## Utiliser NVDA

1. Activez le son, sinon NVDA parle mais vous n'entendez rien. Dans la page http://localhost:8006 :
   - cliquez sur le petit rectangle gris collé au bord gauche de la page, à mi-hauteur : une colonne d'icônes s'ouvre ;
   - cliquez sur l'engrenage (avant-dernière icône) ;
   - dans le panneau, dépliez **Advanced** et cochez **Audio**, tout en bas ;
   - cliquez une fois dans Windows : le navigateur bloque le son tant qu'on n'a pas cliqué dans la page.
2. Lancez NVDA avec **Ctrl+Alt+N**, ou depuis le menu Démarrer.
3. **Ctrl** coupe la parole. La touche NVDA est **Inser**. Sans touche Inser sur votre clavier, choisissez la disposition « ordinateur portable » dans les préférences de NVDA : la touche NVDA devient **Verr. Maj**.

Mettez un casque ou des écouteurs.

Pour une image plus fluide, vous pouvez aussi passer par le bureau à distance :

```bash
xfreerdp /v:localhost /u:Docker /p:admin /sound /cert:ignore
```

Sur le bureau, le raccourci **Demo accessibilite** ouvre la page de démo : la même page en version inaccessible et accessible, à comparer avec NVDA.

## Ouvrir le starter depuis Windows

Lancez le starter sur votre machine en l'ouvrant au réseau :

```bash
npm run dev -- --host
```

Dans Edge, sous Windows, ouvrez l'adresse « Network » affichée par Vite (par exemple `http://192.168.1.20:5173`).

## Arrêter et supprimer

```bash
docker compose stop      # stop Windows, keep it installed
docker compose down      # remove the container, keep the disk
rm -rf windows/          # delete the Windows disk for good
```

Le compte Windows est `Docker`, mot de passe `admin`.
