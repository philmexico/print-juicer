include<dimensions.scad>

module ring() {
    difference() {
        cylinder(h = height, r = outer_radius);
        cylinder(h = height, r = inner_radius);
    }
}
