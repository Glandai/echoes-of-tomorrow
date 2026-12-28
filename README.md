# ZarbZorb

![La page d'accueil du jeu, avec la petite planète](images/accueil.jpg)

Un petit village peint à la main, posé au bord de la mer sur une toute petite planète. On s'y promène, on nage, on conduit, on vole un avion, on part sur la Lune en fusée. Et on y sème le chaos.

**Seul, ou jusqu'à 4 joueurs en ligne.**

> Jeu très violent malgré son air mignon (sang, démembrement). Pour adultes.

![L'avion au-dessus de la mer, la ville au loin](images/avion.jpg)

## Télécharger

Les fichiers sont sur la page [Releases](../../releases/latest).

| Ordinateur | Fichier | Comment l'installer |
|---|---|---|
| Windows 10 ou 11 (64 bits) | `ZarbZorb-0.4.0-windows.exe` | L'ouvrir et suivre les étapes. Le jeu se désinstalle depuis les Paramètres de Windows |
| Mac (puce Apple ou Intel) | `ZarbZorb-0.4.0-mac.dmg` | L'ouvrir, puis glisser le jeu dans Applications |

Le jeu n'est pas signé auprès de Microsoft ni d'Apple : les deux systèmes l'indiquent à la première ouverture.

Il faut une carte graphique compatible Vulkan sur Windows, Metal sur Mac.

Ensuite, plus besoin de revenir ici : quand une nouvelle version existe, un bouton **Mettre à jour** apparaît sur la page d'accueil du jeu. Un clic, et il se remplace puis se rouvre tout seul. (Les versions 0.2.1 et plus anciennes n'ont pas ce bouton : il faut télécharger la dernière une fois à la main.)

## Jouer à plusieurs

1. L'hôte clique sur **Jouer**, puis **Créer un lobby** : un code de 5 lettres et chiffres s'affiche. Il le donne à ses amis.
2. Les autres cliquent sur **Jouer**, puis **Rejoindre un lobby**, et écrivent le code (ou le collent).
3. En attendant les autres, **Mon perso** permet de s'habiller. L'hôte lance la partie quand il veut.

Le jeu passe par Internet : chacun joue de chez soi. Aucun port à ouvrir, aucun serveur à louer. Pour que le code reste court, l'adresse de la partie est déposée sur [ntfy.sh](https://ntfy.sh), un service public et gratuit ; rien d'autre n'y est écrit. L'hôte choisit si les joueurs peuvent se blesser entre eux. Tout le monde doit avoir la même version du jeu.

## Les touches

Toutes se changent dans le jeu : **Options**, puis **Touches**.

| À pied | |
|---|---|
| Z Q S D | Marcher |
| Maj, Espace | Courir, sauter |
| E | Monter, descendre, ouvrir |
| Tab (maintenue) | Choisir une arme |
| L | Recharger |
| B (maintenue) | Choisir une émote |
| R | Se laisser tomber |
| M | Faire venir un véhicule |
| Échap | Pause, options, carte |

| Avion | |
|---|---|
| Espace, Maj | Accélérer, freiner |
| Z, S | Baisser, lever le nez |
| Q, D | Tourner |
| R | À l'arrêt : remettre droit et réparer |

| Fusée et vaisseaux | |
|---|---|
| Espace, Maj | Monter, descendre |
| Z Q S D | Aller où regarde la caméra |
| Rien | Rester sur place |
| R | À l'arrêt : remettre droit et réparer |

Vers la Lune, prends de la hauteur, regarde-la et garde Z : la fusée y va tout droit et ralentit en arrivant. Maj pour se poser.

## Fait avec

[Godot Engine](https://godotengine.org) et [godot-iroh](https://github.com/tipragot/godot-iroh). Leurs licences sont dans [LICENCES.txt](LICENCES.txt).

Le jeu, ses modèles, ses images et ses sons ne sont pas libres de droits.
