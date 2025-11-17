include <bit/boardgame_insert_toolkit_lib.3.scad>;

// determines whether lids are output.
g_b_print_lid = true;

// determines whether boxes are output.
g_b_print_box = true; 

// Focus on one box
g_isolated_print_box = ""; 

// Used to visualize how all of the boxes fit together. 
g_b_visualization = f;          
        
// this is the outer wall thickness. 
//Default = 1.5mm
g_wall_thickness = 1.5;
g_wall_thickness_x2 = g_wall_thickness * 2;
g_wiggle_room = 1;
// The tolerance value is extra space put between planes of the lid and box that fit together.
// Increase the tolerance to loosen the fit and decrease it to tighten it.
//
// Note that the tolerance is applied exclusively to the lid.
// So if the lid is too tight or too loose, change this value ( up for looser fit, down for tighter fit ) and 
// you only need to reprint the lid.
// 
// The exception is the stackable box, where the bottom of the box is the lid of the box below,
// in which case the tolerance also affects that box bottom.
//
g_tolerance = 0.15;

// This adjusts the position of the lid detents downward. 
// The larger the value, the bigger the gap between the lid and the box.
g_tolerance_detents_pos = 0.1;

g_lid_solid_b = false;
g_lid_label_b = true;
box_w = 123;
box_h = 173;
box_depth = 34;

card_w = 60 + g_wiggle_room;
card_h = 92 + g_wiggle_room;
big_card_h = card_w *2  + g_wiggle_room;

knowledge_card_thick = 5.5 + g_wiggle_room;
card_thick = 7.5 + g_wiggle_room;
cardboards_thick = 5.5 + g_wiggle_room;

papers_w = box_w - card_h - 5 * g_wall_thickness;
papers_h = big_card_h;

token_w = box_h - big_card_h - 5 * g_wall_thickness;
token_h = box_w - 2* g_wall_thickness_x2;

// 40 / 35, 26
small_token = 27;
large_token = 36;
echo(papers_w); 
function getLidAttributes(txt, rotation = 0, size = 7, solid=g_lid_solid_b) = (g_lid_label_b) ? [
    [ LABEL,
        [
            [ LBL_TEXT,    txt],
            [ LBL_SIZE,    size ],
            [ LBL_FONT,    "Ubuntu:style=bold" ],
            [ ROTATION,    rotation],
        ]
     ],
] : [[ LID_SOLID_B, solid]];

data =
[
    [ "knowledge_cards", [ //A simple box, it is a bit bigger than the cards, to match the other card boxes, it can hold 5 ancestors card and 5 charachter cards
            [ BOX_SIZE_XYZ, [big_card_h+g_wall_thickness_x2, card_h+g_wall_thickness_x2, knowledge_card_thick+g_wall_thickness] ],
            [ BOX_NO_LID_B, true],
            [ BOX_STACKABLE_B, true],
            [ BOX_COMPONENT,
                [
                    [ CMP_NUM_COMPARTMENTS_XY, [1, 1] ],
                    [ CMP_COMPARTMENT_SIZE_XYZ, [ big_card_h, card_h, knowledge_card_thick] ],
                    [ CMP_CUTOUT_SIDES_4B, [ f, f, t, t ] ],
                    [LABEL,               
                        [
                            [ LBL_PLACEMENT, CENTER],
                            [ LBL_TEXT,     "Knowledge Cards"],
                            [ LBL_SIZE,      6],
                            [ LBL_DEPTH,    0.5],
                            [ ROTATION, 90 ]
                        ]
                    ]
                ]
            ]
        ]
    ],
    [ "lvl_3_4_5", [ // Holds both level 3 and 3,4. the level 4,5 are in the same compartment
            [ BOX_SIZE_XYZ, [big_card_h+g_wall_thickness_x2, card_h+g_wall_thickness_x2, card_thick+g_wall_thickness] ],
            [ BOX_NO_LID_B, true],
            [ BOX_STACKABLE_B, true],
            [ BOX_COMPONENT,
                [
                    [ CMP_NUM_COMPARTMENTS_XY, [2, 1] ],
                    [ CMP_COMPARTMENT_SIZE_XYZ, [ card_w, card_h, card_thick] ],
                    [ CMP_CUTOUT_SIDES_4B, [[ f, f, t, f ],[ f, f, t, f ]] ],
                    [LABEL,               
                        [
                            [ LBL_PLACEMENT, CENTER],
                            [ LBL_TEXT,     [[], ["Level 4-5", "Level 3"]]],
                            [ LBL_SIZE,      6],
                            [ LBL_DEPTH,    0.5],
                        ]
                    ]
                ]
            ]
        ]
    ],
    [ "lvl_1_2", [ // holds level 1 and level 2 cards
            [ BOX_SIZE_XYZ, [big_card_h+g_wall_thickness_x2, card_h+g_wall_thickness_x2, card_thick+g_wall_thickness] ],
            [ BOX_NO_LID_B, true],
            [ BOX_STACKABLE_B, true],
            [ BOX_COMPONENT,
                [
                    [ CMP_NUM_COMPARTMENTS_XY, [2, 1] ],
                    [ CMP_COMPARTMENT_SIZE_XYZ, [ card_w, card_h, card_thick] ],
                    [ CMP_CUTOUT_SIDES_4B, [[ f, f, t, f ],[ f, f, t, f ]] ],
                    [LABEL,               
                        [
                            [ LBL_PLACEMENT, CENTER],
                            [ LBL_TEXT,     [[], ["Level 2", "Level 1"]]],
                            [ LBL_SIZE,      6],
                            [ LBL_DEPTH,    0.5],
                        ]
                    ]
                ]
            ]
        ]
    ],
    [ "card_board", [ // holds almost all the card boards. the dictionary indices, and the current player marker, it can fit the 3 board pieces but they can 
                        // be on top, it goes on top and has a lid (two versions, solid and hex shape)
            [ BOX_SIZE_XYZ, [big_card_h+g_wall_thickness_x2, card_h+g_wall_thickness_x2, cardboards_thick+g_wall_thickness] ],
            [ BOX_NO_LID_B, false],
            [ BOX_STACKABLE_B, false],
            [ BOX_LID,
                getLidAttributes(txt="Cards and Cardboards"),
            ],            
            [ BOX_COMPONENT,
                [
                    [ CMP_NUM_COMPARTMENTS_XY, [1, 1] ],
                    [ CMP_COMPARTMENT_SIZE_XYZ, [ big_card_h, card_h, cardboards_thick] ],
                    [LABEL,               
                        [
                            [ LBL_PLACEMENT, CENTER],
                            [ LBL_TEXT,     "Cardboard Pieces"],
                            [ LBL_SIZE,      6],
                            [ LBL_DEPTH,    0.5],
                            [ ROTATION, 90 ]
                        ]
                    ]
                ]
            ]
        ]
    ],
    [ "optional_paper_box", [ // an optionalpart that holds the papers (a little bit smaller then the papers width so you have to put most of them stand up, but one should be placed on top, I used one already so it fits)
            [ BOX_SIZE_XYZ, [papers_w+g_wall_thickness_x2, papers_h+g_wall_thickness_x2, box_depth] ],
            [ BOX_NO_LID_B, false],
            [ BOX_STACKABLE_B, false],
            [ BOX_LID,
                getLidAttributes(txt="Papers", rotation=90),
            ],            
            [ BOX_COMPONENT,
                [
                    [ CMP_NUM_COMPARTMENTS_XY, [1, 1] ],
                    [ CMP_COMPARTMENT_SIZE_XYZ, [ papers_w, papers_h, box_depth-g_wall_thickness] ],
                    [LABEL,               
                        [
                            [ LBL_PLACEMENT, CENTER],
                            [ LBL_TEXT,     "Pen & Paper"],
                            [ LBL_SIZE,      6],
                            [ LBL_DEPTH,    0.5],
                            [ ROTATION, 90 ]
                        ]
                    ]
                ]
            ]
        ]
    ],
    [ "token_box", [ // place for all tokens. one compartment is bigger than the other three, to hold the bigger pieces
            [ BOX_SIZE_XYZ, [token_w+g_wall_thickness_x2, box_w, box_depth] ],
            [ BOX_NO_LID_B, false],
            [ BOX_STACKABLE_B, false],
            [ BOX_LID,
                getLidAttributes(txt="Tokens", rotation=90),
            ],            
            [ BOX_COMPONENT,
                [
                    [ CMP_NUM_COMPARTMENTS_XY, [1,3] ],
                    [POSITION_XY,                   [CENTER,0]],
                    [ CMP_COMPARTMENT_SIZE_XYZ, [ token_w, small_token, box_depth-g_wall_thickness],[ token_w, 20, box_depth-g_wall_thickness] ],
                    [ CMP_CUTOUT_SIDES_4B, [ f, f, f, t ] ],
                ],
            ],            
            [ BOX_COMPONENT,
                [
                    [ CMP_NUM_COMPARTMENTS_XY, [1,1] ],
                    [POSITION_XY,                   [CENTER,3*small_token+2 * g_wall_thickness]],
                    [ CMP_COMPARTMENT_SIZE_XYZ, [ token_w, large_token, box_depth-g_wall_thickness],[ token_w, 20, box_depth-g_wall_thickness] ],
                    [ CMP_CUTOUT_SIDES_4B, [ f, f, f, t ] ],
                ]

            ]
        ]
    ],    
];


MakeAll();