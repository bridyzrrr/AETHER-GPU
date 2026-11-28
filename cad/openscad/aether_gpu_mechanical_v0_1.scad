// AETHER-GPU Mechanical Concept v0.1
// Editable OpenSCAD source. All dimensions are millimetres.
// IMPORTANT: visual/mechanical envelope only; NOT a manufacturing-ready PCB or package.

$fn = 64;

// --------------------------- Parameters ---------------------------
board_x = 180;
board_y = 100;
board_t = 1.6;
corner_r = 4;

bracket_t = 2.0;
bracket_h = 100;
bracket_lip = 12;

gpu_pkg_x = 28;
gpu_pkg_y = 28;
gpu_pkg_h = 3.2;
gpu_x = 88;
gpu_y = 50;

fan_d = 58;
fan_h = 9;
fan_centres = [[48, 50], [132, 50]];

show_board = true;
show_components = true;
show_cooler = true;
show_backplate = false;
exploded = false;
explode_gap = 16;

// --------------------------- Helpers ---------------------------
module rounded_box(x, y, z, r) {
    linear_extrude(height=z)
        offset(r=r)
            square([x-2*r, y-2*r], center=true);
}

module mounting_hole(x, y, d=3.2) {
    translate([x,y,-0.2]) cylinder(h=board_t+0.4, d=d);
}

module board_outline() {
    difference() {
        rounded_box(board_x, board_y, board_t, corner_r);
        for (p = [[8,8], [board_x-8,8], [8,board_y-8], [board_x-8,board_y-8]])
            translate([p[0]-board_x/2, p[1]-board_y/2, -0.2])
                cylinder(h=board_t+0.4, d=3.2);
    }
}

module pcie_edge() {
    // Simplified visual edge-contact strip; connector geometry is not to scale.
    translate([0, -board_y/2-0.1, 0.2])
        color([0.72,0.52,0.22])
            cube([82, 4, 0.35], center=true);
    for (i=[0:17])
        translate([-39+i*4.5, -board_y/2-0.1, 0.56])
            color([0.88,0.72,0.38])
                cube([2.2, 4, 0.12], center=true);
}

module rear_bracket() {
    // Simplified two-slot I/O bracket at the board's rear edge.
    translate([-board_x/2-1.2, 0, bracket_h/2])
        color([0.62,0.64,0.68])
            cube([bracket_t, board_y, bracket_h], center=true);
    translate([-board_x/2-1.2, 0, bracket_h-1.5])
        color([0.72,0.73,0.76])
            cube([bracket_t+5, board_y, 3], center=true);
    for (yy=[-25, 25])
        translate([-board_x/2-2.4, yy, bracket_h/2])
            color([0.12,0.13,0.15])
                cube([0.8, 34, 38], center=true);
}

module package_body() {
    translate([gpu_x-board_x/2, gpu_y-board_y/2, board_t])
        color([0.16,0.17,0.19])
            cube([gpu_pkg_x, gpu_pkg_y, gpu_pkg_h], center=true);
    translate([gpu_x-board_x/2, gpu_y-board_y/2, board_t+gpu_pkg_h/2+0.12])
        color([0.32,0.33,0.36])
            cube([gpu_pkg_x-3, gpu_pkg_y-3, 0.25], center=true);
    // Decorative lid mark, not a real die or BGA representation.
    translate([gpu_x-board_x/2, gpu_y-board_y/2, board_t+gpu_pkg_h/2+0.27])
        color([0.48,0.32,0.72])
            linear_extrude(height=0.08)
                polygon(points=[[-4,-5],[0,5],[4,-5],[0,-2]]);
}

module memory_blocks() {
    for (p = [[54,25],[122,25],[54,75],[122,75]])
        translate([p[0]-board_x/2,p[1]-board_y/2,board_t+1.1])
            color([0.10,0.11,0.13])
                cube([12,9,2.2], center=true);
}

module vrm_blocks() {
    for (i=[0:5])
        translate([25+i*11-board_x/2, 50-board_y/2, board_t+1.3])
            color([0.23,0.24,0.26])
                cube([7,8,2.6], center=true);
    for (i=[0:5])
        translate([155-board_x/2, 22+i*11-board_y/2, board_t+1.3])
            color([0.23,0.24,0.26])
                cube([8,7,2.6], center=true);
}

module small_components() {
    for (x=[18:12:162], y=[12:12:88])
        if (abs(x-gpu_x)>20 || abs(y-gpu_y)>20)
            translate([x-board_x/2,y-board_y/2,board_t+0.65])
                color([0.32,0.33,0.35])
                    cube([3.2,2.4,1.3], center=true);
}

module fan_unit(cx, cy, z0) {
    translate([cx-board_x/2,cy-board_y/2,z0]) {
        color([0.07,0.08,0.10])
            difference() {
                cylinder(h=fan_h,d=fan_d);
                translate([0,0,-0.1]) cylinder(h=fan_h+0.2,d=fan_d-5);
            }
        color([0.15,0.16,0.19])
            cylinder(h=fan_h+0.5,d=18);
        for (a=[0:45:315])
            rotate([0,0,a])
                translate([15,0,fan_h/2])
                    rotate([0,0,18])
                        color([0.24,0.25,0.28])
                            hull() {
                                cylinder(h=1.8,d=7,center=true);
                                translate([8,2,0]) cylinder(h=1.8,d=5,center=true);
                            }
    }
}

module heatsink() {
    translate([gpu_x-board_x/2,gpu_y-board_y/2,board_t+gpu_pkg_h+2])
        color([0.55,0.57,0.60])
            cube([78,48,4],center=true);
    for (i=[-18:3:18])
        translate([gpu_x-board_x/2+i,gpu_y-board_y/2,board_t+gpu_pkg_h+6])
            color([0.62,0.64,0.67])
                cube([1.1,46,12],center=true);
}

module shroud() {
    translate([0,0,board_t+gpu_pkg_h+20])
        color([0.10,0.10,0.13,0.96])
            difference() {
                rounded_box(170,88,4,8);
                translate([fan_centres[0][0]-board_x/2,fan_centres[0][1]-board_y/2,-0.2])
                    cylinder(h=4.4,d=fan_d+2);
                translate([fan_centres[1][0]-board_x/2,fan_centres[1][1]-board_y/2,-0.2])
                    cylinder(h=4.4,d=fan_d+2);
            }
    for (p=fan_centres)
        fan_unit(p[0],p[1],board_t+gpu_pkg_h+11);
}

module backplate() {
    translate([0,0,-2.2])
        color([0.12,0.13,0.16])
            rounded_box(board_x-3,board_y-3,1.2,4);
}

// --------------------------- Assembly ---------------------------
if (show_board) {
    color([0.035,0.045,0.055]) board_outline();
    pcie_edge();
    rear_bracket();
}
if (show_components) {
    package_body();
    memory_blocks();
    vrm_blocks();
    small_components();
}
if (show_cooler) {
    if (exploded) {
        translate([0,0,explode_gap]) heatsink();
        translate([0,0,explode_gap*2]) shroud();
    } else {
        heatsink();
        shroud();
    }
}
if (show_backplate) backplate();

// Suggested first view: top-down, then orbit to inspect the assembly.
// Toggle exploded=true for a separated cooler presentation.
