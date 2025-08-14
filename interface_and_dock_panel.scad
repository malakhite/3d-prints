Width_HP = 37;

include <front_panel_common.scad>

panel_width = x1;
panel_height = z1;
interface_height = 45;
interface_width = 170;
interface_depth = 100.5;
interface_corner_radius = 8;
interface_base_square_height = interface_height - 2 * interface_corner_radius;
interface_base_square_width = interface_width - 2 * interface_corner_radius;

dock_width = 142.5;
dock_height = 42;
dock_depth = 107;

bottom_margin = 10;
gap = (panel_height - interface_height - dock_height) / 3;

difference()
{
    union()
    {
        // all the positive stuff
        make_face_plate();

        // Audio Interface Support
        translate([
            (interface_corner_radius + x1 - interface_width) / 2 + 2, 0,
            interface_height - interface_corner_radius + gap + 1
        ]) rotate([ -90, 0, 0 ]) linear_extrude(interface_depth + 2)
            resize([ interface_width + 4, interface_height + 4, 0 ]) minkowski()
        {
            square([ interface_base_square_width, interface_base_square_height ]);
            circle(interface_corner_radius);
        }
        translate([ 25, 75, gap ]) rotate([ 0, 90, 180 ]) linear_extrude(5) polygon([[gap, 0], [0, 0], [0, gap]]);
        translate([ panel_width - 20, 75, gap ]) rotate([ 0, 90, 180 ]) linear_extrude(5)
            polygon([[gap, 0], [0, 0], [0, gap]]);

        // Docking Station Support
        translate([ (x1 - dock_width - 4) / 2, 0, gap * 2 + interface_height + dock_height + 2 ]) rotate([ -90, 0, 0 ])
            resize([ dock_width + 4, dock_height + 4, 0 ]) linear_extrude(dock_depth)
                square([ dock_width, dock_height ]);
        translate([ 35, 75, gap * 2 + interface_height ]) rotate([ 0, 90, 180 ]) linear_extrude(5)
            polygon([[gap, 0], [0, 0], [0, gap]]);
        translate([ panel_width - 30, 75, gap * 2 + interface_height ]) rotate([ 0, 90, 180 ]) linear_extrude(5)
            polygon([[gap, 0], [0, 0], [0, gap]]);
    }

    // Mounting Hole Cutouts
    make_right_slot_pair();
    make_slot_pair();

    // Audio Interface Cutout
    translate([
        (interface_corner_radius * 2 + x1 - interface_width) / 2, -1, interface_height - interface_corner_radius +
        gap
    ]) rotate([ -90, 0, 0 ]) linear_extrude(interface_depth + 1) minkowski()
    {
        square([ interface_base_square_width, interface_base_square_height ]);
        circle(interface_corner_radius);
    }
    translate([ (x1 - interface_width - 6) / 2, 2, gap + 25 ])
        cube([ interface_width + 6, interface_depth + 1, interface_height - 25 ]);
    translate([ (x1 - interface_width) / 2, 2, gap + 7 ])
        cube([ interface_width, interface_depth + 1, interface_height - 5 ]);

    // Docking Station Cutout
    translate([ (x1 - dock_width) / 2, -1, gap * 2 + interface_height + dock_height ]) rotate([ -90, 0, 0 ])
        linear_extrude(dock_depth - 1) square([ dock_width, dock_height ]);
    translate([ (x1 - dock_width) / 2, 2, gap * 2 + interface_height + dock_height + 4.5 ]) rotate([ -90, 0, 0 ])
        linear_extrude(dock_depth + 2) square([ dock_width, dock_height ]);
    translate([ (x1 - dock_width - 6) / 2, 2, gap * 2 + interface_height + dock_height + dock_height / 2 ])
        rotate([ -90, 0, 0 ]) linear_extrude(dock_depth + 2) square([ dock_width + 6, dock_height ]);
}

/**
    Creates a support for a panel module.
      a: [x, y, z] location to place support
      l: length to make the main support
      s: [h, d] how tall to make the lower support and how far back to place it.
    */
module support(a, l, s)
{
    thickness = 2;
    width = 10;
    total_length = l + thickness;

    translate(a)
    {
        linear_extrude(thickness) square([ width, total_length + 1 ]);
        translate([ 0, total_length, 0 ]) linear_extrude(5) square([ width, thickness ]);
        translate([ 0, s[1], -s[0] + thickness ]) linear_extrude(s[0]) square([ width, thickness ]);
        translate([ (width + thickness) / 2, s[1] + 1, thickness ]) rotate([ 0, 90, 180 ]) linear_extrude(thickness)
            polygon(points = [ [ 0, 0 ], [ s[0], 0 ], [ 0, s[0] ] ]);
        translate([ (width - thickness) / 2, 0, 1 ]) rotate([ 0, 90, 0 ]) linear_extrude(thickness)
            square([ s[0] - 10, total_length + thickness ]);
    }
};