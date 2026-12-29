# Construire sa cartouche Neo Geo

[Accueil](../README.md) · [Moteur](moteur.md) · [Mesures](mesures.md)

## Essayer le moteur avec Python

Si vous voulez simplement jouer, vous pouvez [télécharger Galerie 68](https://github.com/mindofillusion/ir68-doom-neogeo/releases/download/r23/Galerie-R23.neo). Pour fabriquer la ROM vous-même, récupérez le dépôt avec ses deux archives, `program.zip` et `alphabet.zip`. Laissez-les telles quelles. Python 3.10 ou plus récent suffit, sans paquet supplémentaire, connexion réseau ou BIOS.

Placez-vous à la racine du dépôt. Sous Linux, lancez ces commandes.

```sh
mkdir -p ../sorties
python3 -B build.py --output ../sorties/Galerie.neo
```

Sous Windows, vous pouvez créer le dossier `sorties` à côté du dépôt et remplacer `python3` par `py -3`. Choisissez un nom de sortie libre et laissez les assertions Python actives. Le script refuse d’écraser une cartouche existante.

## Intégrer E1M1 directement dans la ROM

Si votre WAD correspond à [l’empreinte indiquée dans le README](../README.md), utilisez le même programme avec l’option `--wad`.

```sh
python3 -B build.py --wad "/chemin/vers/doom1.wad" --output ../sorties/IR68-E1M1-R23.neo
```

Le constructeur lit E1M1, convertit les textures et les animations, puis range les données dans les banques de la cartouche. **Le WAD peut rester sur l’ordinateur.** À partir de là, seul le fichier `.neo` est à charger dans l’émulateur avec votre BIOS.

Le nom du WAD ne suffit pas pour savoir si l’import fonctionnera. Les numéros de secteur utilisés par les portes et le monte-charge, ainsi que la place disponible pour les textures, dépendent du fichier étudié. Un autre WAD, même celui de la version shareware, demandera une adaptation du constructeur. Conservez le WAD et les ROM qui en reprennent le contenu hors du dépôt.

Le script affiche l’empreinte SHA-256 du résultat. Les deux cartouches de référence font chacune 11 800 576 octets.

| Cartouche | SHA-256 |
|---|---|
| Galerie 68 | `7e696eb01c5b795ca39042507e78878385149b98056e7cd4be5150d0cbc4b2ee` |
| E1M1 | `b341051644fc51c449fdb91e6580b535f10cdcc158af3a53039f944d688ad2a5` |

## Quel fichier modifier ?

| Entrée | Contenu |
|---|---|
| program.zip | Viewer.neo, programme de base, police FIX et effets Z80, sans niveau |
| alphabet.zip | C.bin, alphabet de rendu de 2 Mio réutilisé par tous les niveaux |
| arena.py | Génération des salles, murs, drones et arme de Galerie 68 |
| classic.py | Lecture locale des ressources du PWAD identifié dans le README |
| geometry.py | Conversion des secteurs, directions, textures, collisions et arêtes |
| level.py et links.py | Positions, portes et deux états du monte-charge du niveau importé |
| planes.py et axes.py | Coefficients et corrections de projection |
| actors.py | Répartition des poses animées entre deux banques |

Pour déplacer une salle ou modifier les drones de Galerie 68, éditez [arena.py](../arena.py) et relancez la première commande avec un nouveau nom de fichier. Pour modifier le rendu, commencez par [ratio.s](../src/ratio.s) et réassemblez le programme.

## Réassembler le programme 68000 et le pilote Z80

Il vous faut Bash, Python 3, GNU binutils pour m68k, vasm en syntaxe Motorola et Pasmo pour le Z80. Si vos exécutables portent d’autres noms, adaptez les variables `CROSS_COMPILE` (préfixe avec le tiret final), `VASM` et `PASMO`. Le dossier de sortie du script de réassemblage doit être neuf.

```sh
bash src/rebuild.sh ../objets-r23
python3 -B build.py --program ../objets-r23/Viewer.neo --output ../sorties/Galerie-source.neo
```

[rebuild.sh](../src/rebuild.sh) assemble `view.s` et `ratio.s`, puis utilise [map.ld](../src/map.ld) pour placer le code en mémoire. L’éditeur de liens contrôle les limites et rejette les données modifiables inattendues. Le script retrouve ensuite les points d’entrée dans la table des symboles et assemble le démarrage et le pilote Z80.

À ce stade, `Viewer.neo` ne contient encore aucun niveau. L’option `--program` permet à `build.py` de l’utiliser à la place du programme fourni. Vous pouvez la combiner avec `--wad` pour construire E1M1. Ces commandes ne lancent aucun émulateur.

## Que se passe-t-il si je modifie le Rust ?

La boucle de jeu est écrite en Rust `no_std` dans [view.rs](../src/view.rs). Elle utilise les fonctions de gestion des entrées, de couverture et d’arithmétique fixe d’IR68. Vous pouvez en vérifier les types et générer les métadonnées avec [portable.rs](../src/portable.rs) et une version récente de rustc, par exemple 1.85.1.

```sh
rustc --edition 2021 --crate-type lib --cfg 'feature="standalone"' -C panic=abort -O --emit=metadata src/view.rs -o ../sorties/view.rmeta
```

**Modifier `view.rs` ne met pas à jour `view.s`.** La reconstruction publique part de la sortie assembleur fournie. Pour la régénérer depuis Rust, il faut la chaîne m68k de l’atelier, ses corrections des registres d’adresse et des indicateurs de condition, puis les spécialisations IR68. Le [compilateur public IR68](https://github.com/mindofillusion/ir68) permet d’étudier la compilation de routines isolées. La chaîne complète utilisée pour la R23 reste nécessaire pour cette dernière étape.
