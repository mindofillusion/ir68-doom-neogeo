"""Galerie 68 uniquement. Fusil à pompe original. Coordonnées dans la grille de rendu 80 × 84."""

# Demi-profil du guidon, du canon et de la culasse, du centre vers le bord.
# Les chiffres désignent l'intensité de l'acier. Le point est transparent.
STEEL = (
    "r", "r", "10", "20", "120", "230", "220", "210", "310",
    "3210", "3210", "3210", "3210", "1100", "2210", "32100",
    "32110", "32110", "22110", "22110", "11100", "00000",
    "222310", "211210", "111210", "111210", "000000",
    "2223310", "1112210", "1112210", "0112210", "0112210", "0112210",
)
# Main et garde-main vus par le tireur.
GRIP = (
    "......kkk", ".....klllk", "....kmlkkk", "...kmmkwwk",
    "..kmmmlkkk", "..klmmkwwk", ".kllmlkwwk", ".klmmmlkkk",
    "kllmmlkwwk", "klllllkwwk", "klllkllkkk", "kkklllllkk",
    "..kklllllk", "...kkllllk", "....kklllk", ".....kkllk",
)
FLASH = (
    "...........y..........", ".....o.....y..........",
    "......y...oyo....o....", "......oy..oyo...y.....",
    "...o...yyoyyo..yy.....", "....yyoyy***yoyy...y..",
    ".....oy*****yy*yyyy...", "..oyyy*********y......",
    ".....oy*******yyyyo...", "....oyyy*****yy.......",
    "...yy...oy**yyoyy.....", "..o....yyoyyo....o....",
    "......yo..yy..........", "..........o...........",
)


def poses():
    steel = 0x30
    wood = 0x20
    hand = 0xa0
    gold = 0x50
    ink = {str(i): steel + i for i in range(4)}
    ink.update(k=0, w=wood+1, l=hand+1, m=hand+2, r=wood+3, o=wood+2, y=gold+3)
    ink["*"] = 3

    def draw(firing):
        pixels = {}

        def stamp(rows, x, y):
            for j, line in enumerate(rows):
                for i, char in enumerate(line):
                    if char != "." and 0 <= y+j < 84:
                        pixels[x+i, y+j] = ink[char]

        # Le recul remonte le canon de quatre lignes pendant le tir.
        top = 47 if firing else 51
        stamp(GRIP, 25, top+17)
        for j, half in enumerate(STEEL):
            # La culasse reste au bas de l'écran lorsque le canon se relève.
            y = top + j + (j // 8 if firing else 0)
            end = top + j + 1 + ((j+1) // 8 if firing else 0)
            stamp([half[::-1] + half] * (end-y), 40-len(half), y)
        if firing:
            stamp(FLASH, 29, top-9)
        return pixels

    return draw(False), draw(True)
