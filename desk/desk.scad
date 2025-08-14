desktopX = 80;
desktopY = 30;
thickness = 0.75;
rack_width = 19;
rack_depth = 10;
one_u = 1.75;
shelf_height = 48 - one_u * 4;

union()
{
    translate([ desktopY, 0, 0 ]) linear_extrude(thickness) square([ desktopX + 0.1, desktopY ]);
    linear_extrude(thickness) square([ desktopY, desktopX ]);
}

translate([ desktopY + 0.125, 0, thickness ])
{
    translate([ thickness, 0, one_u * 4 ]) linear_extrude(thickness) square([ rack_width, rack_depth ]);
    translate([ 0, 0, one_u * 4 + thickness + shelf_height ]) rotate([ 0, 90, 0 ]) linear_extrude(thickness)
        square([ one_u * 4 + thickness + shelf_height, rack_depth ]);
    translate([ rack_width + thickness, 0, one_u * 4 + thickness ]) rotate([ 0, 90, 0 ]) linear_extrude(thickness)
        square([ one_u * 4 + thickness, rack_depth ]);

    translate([ rack_width + thickness, 0, 0 ])
    {
        translate([ thickness, 0, one_u * 4 ]) linear_extrude(thickness) square([ rack_width, rack_depth ]);
        translate([ 0, 0, one_u * 4 + thickness ]) rotate([ 0, 90, 0 ]) linear_extrude(thickness)
            square([ one_u * 4 + thickness, rack_depth ]);
        translate([ rack_width + thickness, 0, one_u * 4 + thickness ]) rotate([ 0, 90, 0 ]) linear_extrude(thickness)
            square([ one_u * 4 + thickness, rack_depth ]);

        translate([ rack_width + thickness, 0, 0 ])
        {
            translate([ thickness, 0, one_u * 4 ]) linear_extrude(thickness) square([ rack_width, rack_depth ]);
            translate([ 0, 0, one_u * 4 + thickness ]) rotate([ 0, 90, 0 ]) linear_extrude(thickness)
                square([ one_u * 4 + thickness, rack_depth ]);
            translate([ rack_width + thickness, 0, one_u * 4 + thickness ]) rotate([ 0, 90, 0 ])
                linear_extrude(thickness) square([ one_u * 4 + thickness, rack_depth ]);

            translate([ rack_width + thickness, 0, 0 ])
            {
                translate([ thickness, 0, one_u * 4 ]) linear_extrude(thickness) square([ rack_width, rack_depth ]);
                translate([ 0, 0, one_u * 4 + thickness ]) rotate([ 0, 90, 0 ]) linear_extrude(thickness)
                    square([ one_u * 4 + thickness, rack_depth ]);
                translate([ rack_width + thickness, 0, one_u * 4 + thickness + shelf_height ]) rotate([ 0, 90, 0 ])
                    linear_extrude(thickness) square([ one_u * 4 + thickness + shelf_height, rack_depth ]);
            }
        }
    }
}