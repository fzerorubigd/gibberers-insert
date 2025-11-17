# Gibberer's Insert

This is a 3D printable insert for the board game [Gibberer's: The Word Game of Language](https://boardgamegeek.com/boardgame/380109/esuperaizeshiyon-gibberers-the-word-game-of-langua).

It is designed to hold all the components of the base game.

<!-- Add images here later -->

## Releases

You can find the latest `.stl` files for this insert on the [releases page](https://github.com/fzerorubigd/gibberers-insert/releases).

## Parts to Print

This insert consists of the following parts:

*   **knowledge_cards:** A box to hold the knowledge cards.
*   **lvl_3_4_5:** A box to hold the level 3, 4, and 5 cards.
*   **lvl_1_2:** A box to hold the level 1 and 2 cards.
*   **card_board:** A box to hold the cardboards. This part has a lid.
*   **paper_box:** An optional box to hold the papers. This part has a lid.
*   **token_box:** A box to hold the tokens. This part has a lid.

For the `card_board`, `paper_box`, and `token_box`, you can choose between two lid versions: a solid one or one with a hexagonal pattern.

## Notes on Assembly and Storage

*   The `paper_box` is optional. If skipped, the papers can be stored in any empty space within the main box.
*   The result papers are generally not essential for gameplay and can be stored on top of the insert, alongside the rulebooks.
*   One of the three board pieces fits within the `card_board` section, while the remaining two should be placed on top of the insert.
*   The card slots are designed for unsleeved cards. Sleeved cards will not fit.
*   Two lid versions are available for some boxes (e.g., `card_board`, `paper_box`, `token_box`): a solid lid and one with a hexagonal pattern. Choose the version you prefer.

## Development

This project uses [OpenSCAD](https://openscad.org/) and the [Boardgame Insert Toolkit](https://github.com/IdoMagal/boardgame_insert_toolkit) to generate the `.stl` files.

To get started, you will need to have [OpenSCAD](https://openscad.org/) installed.

Then, you can use the `Makefile` to build the `.stl` files:

```bash
# Build all the .stl files
make all

# Build a specific component
make token_box

# Clean up the build files
make clean

# Create a zip file with all the .stl files
make zip
```