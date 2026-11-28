// AETHER-ET1 Package Concept v0.1
// Editable OpenSCAD geometry. Units: millimetres.
// This is a mechanical visualization only. Ball map, materials, tolerances,
// substrate stack-up, die size and package technology are NOT validated.

$fn = 32;

// --------------------------- Editable assumptions ---------------------------
pkg_x = 18.0;
pkg_y = 18.0;
substrate_t = 1.0;

die_x = 8.0;
die_y = 8.0;
die_t = 0.35;

lid_x = 14.0;
lid_y = 14.0;
lid_t = 0.8;

ball_rows = 10;
ball_cols = 10;
ball_pitch = 1.0;
ball_d = 0.55;

show_lid = true;
show_balls = true;
show_die = true;
exploded = false;
explode_z = 4.0;

// --------------------------- Stack geometry ---------------------------
module substrate() {
    color([0.10,0.11,0.14])
        translate([0,0,0])
            cube([pkg_x,pkg_y,substrate_t],center=true);

    // Illustrative perimeter routing traces; not a real routing layout.
    for (i=[-6:1:6]) {
        color([0.72,0.48,0.18])
            translate([i*1.0, pkg_y/2-0.35, substrate_t/2+0.015])
                cube([0.45,0.55,0.03],center=true);
        color([0.72,0.48,0.18])
            translate([i*1.0, -pkg_y/2+0.35, substrate_t/2+0.015])
                cube([0.45,0.55,0.03],center=true);
    }
}

module die_attach() {
    color([0.42,0.43,0.46])
        translate([0,0,substrate_t/2+0.08])
            cube([die_x+0.5,die_y+0.5,0.16],center=true);
}

module silicon_die(z_offset=0) {
    translate([0,0,substrate_t/2+0.16+die_t/2+z_offset])
        color([0.12,0.16,0.22])
            cube([die_x,die_y,die_t],center=true);

    // Top-side die marker for orientation only.
    translate([0,0,substrate_t/2+0.16+die_t+0.012+z_offset])
        color([0.48,0.30,0.78])
            linear_extrude(height=0.025)
                polygon(points=[[-1.3,-1.5],[0,1.5],[1.3,-1.5],[0,-0.5]]);
}

module package_lid(z_offset=0) {
    translate([0,0,substrate_t/2+0.16+die_t+0.10+lid_t/2+z_offset])
        color([0.58,0.60,0.63])
            cube([lid_x,lid_y,lid_t],center=true);

    // Small inset mark on the lid.
    translate([0,0,substrate_t/2+0.16+die_t+0.10+lid_t+0.015+z_offset])
        color([0.25,0.26,0.29])
            linear_extrude(height=0.03)
                text("AETHER-ET1",size=1.35,halign="center",valign="center");
}

module bga_ball_field() {
    for (r=[0:ball_rows-1], c=[0:ball_cols-1]) {
        // Keep a small central keep-out in this purely illustrative pattern.
        if (!(r>=4 && r<=5 && c>=4 && c<=5)) {
            x = (c-(ball_cols-1)/2)*ball_pitch;
            y = (r-(ball_rows-1)/2)*ball_pitch;
            translate([x,y,-substrate_t/2-ball_d/2+0.02])
                color([0.78,0.68,0.48])
                    sphere(d=ball_d);
        }
    }
}

module assembly() {
    substrate();
    die_attach();
    if (show_die) silicon_die();
    if (show_lid) package_lid();
    if (show_balls) bga_ball_field();
}

if (exploded) {
    substrate();
    if (show_balls) bga_ball_field();
    translate([0,0,explode_z]) die_attach();
    if (show_die) translate([0,0,explode_z*1.7]) silicon_die();
    if (show_lid) translate([0,0,explode_z*2.5]) package_lid();
} else {
    assembly();
}

// Engineering note: this model intentionally does not assign signal names
// to the illustrative balls. A pin/ball map must follow a defined top-level
// RTL interface, electrical constraints, and a selected fabrication/package flow.
