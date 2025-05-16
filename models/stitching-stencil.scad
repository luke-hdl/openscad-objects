$fn = 10;
n = 15; // Number of dots in the grid
dist = 5;
size = (n + 1) * dist;

module dot() {
    cylinder(r=1, h=10);
    translate([-1,0,0])
    cube([2,dist,3]);
    translate([0, dist, 0])
    cylinder(r=1, h=10);
}

module corner(){
    difference() {
        cylinder(r=5, h=2.5);
        translate([0,0,-0.01])
        cylinder(r=2, h=2.52);
    };
}

union (){
    //Main stencil
    difference(){
        cube([size, size + dist, 2.5]);
        for (x = [1 : 1 : n]) {
            for (y = [1 : 2 : n]) {
                translate([x*dist, y*dist, -0.1]) dot(); 
            }
        }
    };
    
    //Sew-on corners
    translate([-dist/3, 0, 0])
        corner();
    translate([size + dist/3, 0, 0])
        corner();
    translate([-dist/3, size + dist/3, 0])
        corner();
    translate([size + dist/3, size + dist/3, 0])
        corner();

}