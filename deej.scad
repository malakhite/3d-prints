include <gridfinity/gridfinity_modules.scad>

$fa = 1;
$fs = 0.4;

l = gridfinity_pitch * 3;
w = gridfinity_pitch * 3;
h = gridfinity_zpitch * 20;
sidewalls = 2;

intersection() {
  translate([ gridfinity_pitch / 2, gridfinity_pitch / 2, 0 ])
      grid_block(3, 3, 1);

  cube([ l, w, 7 + 0.001 ]);
}

translate([ 0, 0, gridfinity_zpitch ]) {
  rotate([ 90, 0, 90 ]) {
    linear_extrude(height = w) {
      difference() {
        polygon([ [ 0, 0 ], [ w, 0 ], [ w, h ] ]);

        polygon([ [ 5, 2 ], [ w - 2, 2 ], [ w - 2, h - 5 ] ]);
      }

      translate([ 8.4, 3.5, 0 ]) {
        difference() {
          circle(3.5);
          circle(1.5);
        }
      }
      translate([ w - 3.5, 3.5, 0 ]) {
        difference() {
          circle(3.5);
          circle(1.5);
        }
      }

      translate([ w - 3.5, h - 9.2, 0 ]) {
        difference() {
          circle(3.5);
          circle(1.5);
        }
      }
    }
  }
}