SPLIT = $(subst -, ,$@)
COMPONENT = $(word 2, $(SPLIT))
FILE = insert.scad
TARGET = gibberers-insert.zip

all: knowledge_cards lvl_3_4_5 lvl_1_2 card_board paper_box token_box
	@echo Done!

box: box-knowledge_cards box-lvl_3_4_5 box-lvl_1_2 box-card_board box-paper_box box-token_box
	@echo Done!

zip: clean all
	zip $(TARGET) dist/*.stl

knowledge_cards: box-knowledge_cards 
lvl_3_4_5: box-lvl_3_4_5 
lvl_1_2: box-lvl_1_2 
card_board: box-card_board lid-card_board
paper_box: box-optional_paper_box lid-optional_paper_box
token_box: box-token_box lid-token_box

dist: 
	mkdir -p dist

lid-%: dist
	openscad -D "g_isolated_print_box=\"$(COMPONENT)\"" -D "g_b_print_lid=true" -D "g_b_print_box=false" -o dist/$(COMPONENT)-lid.stl $(FILE)
	openscad -D "g_isolated_print_box=\"$(COMPONENT)\"" -D "g_b_print_lid=true" -D "g_b_print_box=false" -D "g_lid_solid_b=true" -o dist/$(COMPONENT)-lid-solid.stl $(FILE)

box-%: dist
	openscad -D "g_isolated_print_box=\"$(COMPONENT)\"" -D "g_b_print_lid=false" -D "g_b_print_box=true" -o dist/$(COMPONENT)-box.stl $(FILE)

clean:
	rm -f dist/*.stl $(TARGET)