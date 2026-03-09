// tree(levels, branching_factor, seed, _level)
//   levels           – branching depth (3–5 recommended)
//   branching_factor – child branches per node (2–4 recommended)
//   seed             – change for a different tree shape
//   _level           – internal, do not set

module tree(levels=4, branching_factor=3, seed=42, _level=1) {
    rv  = rands(0, 1, 2, seed);
    len = 26 * pow(0.63, levels - _level) * (0.80 + rv[0] * 0.40);
    r   = 2.5 * pow(0.60, levels - _level);

    color([0.35, 0.22, 0.10])
    cylinder(h=len, r1=r, r2=r*0.72, $fn=7);

    translate([0, 0, len])
    if (_level >= levels) {
        color([0.10, 0.45, 0.08]) sphere(r=r*5, $fn=8);
    } else {
        for (i = [0 : branching_factor-1]) {
            cs  = (seed * 1664525 + i * 22695477 + _level * 1013904) % 99991;
            crv = rands(0, 1, 2, cs);
            rotate([0, 0, (360/branching_factor)*i + (crv[1]-0.5)*40])
            rotate([20 + crv[0]*40, 0, 0])
            tree(levels, branching_factor, cs, _level+1);
        }
    }
}

tree(levels=4, branching_factor=3, seed=42);
