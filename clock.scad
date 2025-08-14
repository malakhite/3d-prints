Width_HP = 37;
include <front_panel_common.scad>

panel_width = x1;
panel_height = z1;
display_height = 14;
display_width = 30;
board_width = 42;
board_height = 23.5;
label_height = 3;

make_face_plate();

translate([ 10, 3, z1 / 4 * 3 ]) rotate([ 90, 0, 0 ]) linear_extrude(5)
{
    translate([ display_width / 2, board_height / 2 + 10 ]) text("UTC", size = label_height, halign = "center");
    square([ display_width, display_height ]);
}
translate([ 10 + board_width + 5, 3, z1 / 4 * 3 ]) rotate([ 90, 0, 0 ]) linear_extrude(5)
{
    translate([ display_width / 2, board_height / 2 + 10 ]) text("LOCAL", size = label_height, halign = "center");
    square([ display_width, display_height ]);
}

make_slot_pair();
make_right_slot_pair();

translate([ 10, 0, z1 / 4 * 3 + 1 ]) rotate([ 90, 0, 0 ]) linear_extrude(10)
    translate([ display_width / 2, board_height / 2 + 10 ]) difference()
{
    label_width = 20;
    square([ label_width + 10, label_height + 10 ], center = true);
    square([ label_width + 4, label_height + 4 ], center = true);
}