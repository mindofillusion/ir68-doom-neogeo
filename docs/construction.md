# Construire une ROM Neo Geo

[Accueil](../README.md) · [Moteur](moteur.md) · [Mesures](mesures.md)

Les deux versions utilisent le même programme 68000, la même police et les mêmes bruitages. Seules les données de jeu changent.

## Prérequis

- Python 3.10 ou plus récent, sans paquet supplémentaire.
- Une copie du dépôt avec `program.zip` et `alphabet.zip`. Laisser les deux archives compressées.
- Uniquement pour E1M1, le [PWAD compatible](#e1m1).

Lancer les commandes à la racine du dépôt. Sous Windows, remplacer `python3` par `py -3` si nécessaire. Choisir un nom de sortie libre. Le script refuse d’écraser un fichier existant et exige que les assertions Python soient actives.

## Galerie 68

```sh
python3 -B build.py --output Galerie.neo
```

[La démo précompilée](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r23/Galerie-R23.neo) fonctionne sans WAD. Les salles, les textures et les drones sont définis dans [arena.py](../arena.py).

## E1M1

La R23 prend en charge **un seul PWAD de 36 cartes**. Le fichier porte le nom `doom1.wad`, comme celui de la version shareware. Le WAD shareware standard est incompatible.

| Fichier accepté | Valeur |
|---|---|
| Type | PWAD |
| Taille | 14 445 628 octets |
| SHA-256 | `77cd3852b5f7114ec64a07a1b1ef1f734736a13bbd186477c9111a7dd8c55f82` |

Sous Linux, vérifier le fichier avec `sha256sum doom1.wad`. Sous PowerShell, utiliser `Get-FileHash .\doom1.wad -Algorithm SHA256`.

```sh
python3 -B build.py --wad "/chemin/vers/doom1.wad" --output IR68-E1M1-R23.neo
```

[build.py](../build.py) lit uniquement la carte E1M1 et les ressources nécessaires au jeu. Il convertit les textures et les animations, puis les intègre à la ROM. Les numéros de secteur utilisés pour les portes et le monte-charge dépendent de la carte. La répartition des textures entre les banques dépend aussi du contenu du WAD. [classic.py](../classic.py) vérifie donc l’empreinte avant la conversion.

## Lancement

Charger le fichier `.neo` dans Geolith en mode MVS avec son propre BIOS. Le WAD ne sert plus après la construction. Voir les [commandes](../README.md#commandes).

## Vérification

Le script affiche l’empreinte SHA-256 du résultat. Les deux cartouches de référence font chacune 11 800 576 octets.

| Cartouche | SHA-256 |
|---|---|
| Galerie 68 | `7e696eb01c5b795ca39042507e78878385149b98056e7cd4be5150d0cbc4b2ee` |
| E1M1 | `b341051644fc51c449fdb91e6580b535f10cdcc158af3a53039f944d688ad2a5` |

## Fichiers du projet

| Entrée | Contenu |
|---|---|
| program.zip | Viewer.neo, programme de base, police FIX et effets Z80, sans niveau |
| alphabet.zip | C.bin, alphabet de rendu de 2 Mio réutilisé par tous les niveaux |
| arena.py | Génération des salles, murs, drones et arme de Galerie 68 |
| classic.py | Lecture locale des ressources du PWAD décrit ci-dessus |
| geometry.py | Conversion des secteurs, directions, textures, collisions et arêtes |
| level.py et links.py | Positions, portes et deux états du monte-charge du niveau importé |
| planes.py et axes.py | Coefficients et corrections de projection |
| actors.py | Répartition des poses animées entre deux banques |

## Réassemblage du programme

Le réassemblage nécessite Bash, Python et les outils suivants.

| Outil | Commande par défaut | Variable |
|---|---|---|
| GNU binutils pour m68k | Préfixe `m68k-linux-gnu-` | `CROSS_COMPILE` |
| vasm, syntaxe Motorola | `vasmm68k_mot` | `VASM` |
| Pasmo pour le Z80 | `pasmo` | `PASMO` |

Le répertoire `../objets-r23` doit être neuf.

```sh
bash src/rebuild.sh ../objets-r23
python3 -B build.py --program ../objets-r23/Viewer.neo --output Galerie-source.neo
```

[rebuild.sh](../src/rebuild.sh) assemble [view.s](../src/view.s) et [ratio.s](../src/ratio.s) avec le plan mémoire [map.ld](../src/map.ld). Il récupère les points d’entrée dans la table des symboles avant d’assembler [le démarrage](../src/startup.s) et [les bruitages](../src/effects.asm).

`Viewer.neo` ne contient aucun niveau. L’option `--program` remplace le programme de `program.zip` par ce binaire. Elle peut se combiner avec `--wad`.

## Sources Rust

La boucle de jeu en Rust `no_std` se trouve dans [view.rs](../src/view.rs). La version publique se réassemble depuis [view.s](../src/view.s). Pour régénérer ce fichier après avoir modifié le Rust, il faut la chaîne m68k complète de l’atelier IR68, avec ses corrections de registres d’adresse et d’indicateurs de condition. Le [compilateur public](https://github.com/mindofillusion/ir68) ne couvre pour l’instant qu’une partie de cette chaîne.

Pour vérifier les types avec les fonctions autonomes de [portable.rs](../src/portable.rs), utiliser par exemple rustc 1.85.1. Cette commande produit uniquement les métadonnées Rust.

```sh
rustc --edition 2021 --crate-type lib --cfg 'feature="standalone"' -C panic=abort -O --emit=metadata src/view.rs -o view.rmeta
```

## Données de jeu

Le dépôt ne fournit ni BIOS ni WAD. Le [dépôt d’id Software](https://github.com/id-Software/DOOM) distingue le code de DOOM des données nécessaires au jeu. Conserver le WAD et les cartouches qui en reprennent le contenu hors des publications du projet.

Projet indépendant, sans affiliation avec id Software ou SNK. Aucune licence générale de réutilisation n’a été ajoutée au dépôt.
