$fa = 1;
$fs = 0.4;

u = 44.45;
w = 450.85;
p = w / 10;

rail_offset = 6.35;

linear_extrude(height = 2) {
  difference() {
    square(size = [ 3 * p, 2 * u ]);
    translate([ p / 2, u / 2 ]) circle(r = 3.5);
    translate([ p + p / 2, u / 2 ]) circle(r = 3.5);
    translate([ 2 * p + p / 2, u / 2 ]) circle(r = 3.5);
    translate([ p / 2, u + u / 2 ]) circle(r = 3.5);
    translate([ p + p / 2, u + u / 2 ]) circle(r = 3.5);
    translate([ 2 * p + p / 2, u + u / 2 ]) circle(r = 3.5);

    translate([ rail_offset, rail_offset ]) circle(r = 2);
    translate([ 3 * p - rail_offset, rail_offset ]) circle(r = 2);
    translate([ rail_offset, 2 * u - rail_offset ]) circle(r = 2);
    translate([ 3 * p - rail_offset, 2 * u - rail_offset ]) circle(r = 2);
  }
}