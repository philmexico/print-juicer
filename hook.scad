include<dimensions.scad>

module negative_ring() {
    difference() {
        cylinder(h = height, r = outer_radius * 2);
        cylinder(h = height, r = inner_radius);
    }
}

module hook_positive() {
//    translate([-.5 * hook_side_length, inner_radius - thickness, 0])cube([hook_side_length, thickness, 5]);
    translate([0, inner_radius - .5 * hook_side_length * sqrt(2), 0])rotate([0, 0, 45])cube([hook_side_length * sqrt(2), hook_side_length * sqrt(2), 5]);
}

module hook() {
    difference() {
        hook_positive();
        negative_ring();
    }
}