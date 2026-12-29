# Construire la ROM et lire les sources

[Accueil](../README.md) · [Moteur](moteur.md) · [Banc de mesure](mesures.md)

## Depuis les fichiers prêts à assembler

Python 3.10+ avec la bibliothèque standard suffit pour réunir les fichiers. Utiliser un dossier de sortie hors du dépôt. Les commandes suivantes partent de la racine du dépôt sous Linux.

```sh
mkdir -p ../sorties
python3 -B build.py --output ../sorties/Galerie.neo
```

Le script refuse de remplacer un fichier existant et demande que les assertions Python soient actives. Les deux archives fournies ont des rôles différents.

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

La voie locale est volontairement limitée à un fichier précis. Toutes les valeurs spécifiques aux mécanismes de cette carte sont liées à cet ordre de secteurs. Le constructeur ne sert pas de lecteur de fichiers inconnus. Le WAD et les cartouches locales doivent rester en dehors du dépôt.

## Depuis les sources assembleur

Il faut Bash, Python 3, GNU binutils pour m68k, l’assembleur vasm en syntaxe Motorola et Pasmo pour le Z80. Les outils externes ne sont pas inclus. Si les noms d’exécutables diffèrent, définir les variables `CROSS_COMPILE` (préfixe, avec tiret final), `VASM` et `PASMO`.

```sh
bash src/rebuild.sh ../objets-r23
python3 -B build.py --program ../objets-r23/Viewer.neo --output ../sorties/Galerie-source.neo
```

Le premier argument de rebuild.sh doit être un dossier qui n’existe pas. Le script y assemble view.s et ratio.s, applique le plan mémoire map.ld, déduit les points d’entrée de la table des symboles puis assemble le démarrage et le pilote Z80. Le programme autonome obtenu est encore dépourvu de niveau. L’option `--program` l’injecte dans la même chaîne que le programme fourni.

Le script de construction n’exécute aucun émulateur.

## Où intervient Rust ?

Le code d’origine est dans [view.rs](../src/view.rs). Il repose sur les fonctions d’entrée, de couverture et d’arithmétique fixe de l’atelier IR68. Le programme cible utilise la sortie du compilateur et les noyaux 68000 spécialisés. Les inclusions assembleur sont livrées pour que la reconstruction soit possible sans accès à l’atelier privé.

Pour vérifier les types et produire les métadonnées Rust avec les fonctions autonomes de [portable.rs](../src/portable.rs), utiliser une version récente de rustc, par exemple 1.85.1.

```sh
rustc --edition 2021 --crate-type lib --cfg 'feature="standalone"' -C panic=abort -O --emit=metadata src/view.rs -o ../sorties/view.rmeta
```

Cette commande ne génère pas une cartouche. La version publique reproduit le programme à partir de l’assembleur exporté. Les modifications de view.rs ne se répercutent pas automatiquement sur view.s. Régénérer ce dernier depuis le Rust demande le backend m68k de l’atelier, ses corrections des registres d’adresse et des indicateurs de condition, puis les spécialisations IR68. Le [compilateur public IR68](https://github.com/mindofillusion/ir68) illustre la compilation de routines isolées. Cette version ne constitue pas à elle seule la chaîne complète du POC.

## Pourquoi cette organisation ?

Le jeu tient dans les banques de la console grâce à des choix effectués au moment de la construction. Le constructeur compte les matériaux possibles, tient compte de la hauteur des sols, encode des colonnes de texture cycliques et vérifie les limites. Il ne consulte aucun enregistrement des parties. Le moteur peut choisir une autre trajectoire à chaque exécution.

Pour modifier seulement la démonstration publique, travailler sur arena.py et générer un nouveau fichier. Pour modifier le noyau de rendu, partir de src/ratio.s puis réassembler. Le script d’édition de liens impose les bornes du code et rejette les données modifiables inattendues.
