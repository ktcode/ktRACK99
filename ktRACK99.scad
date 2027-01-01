//
// ktRACK99
//
//

gap1 = 0.001;
gap2 = 0.003;
th = 3;


base();


module base()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([th+16+th+(20.5+1)+th+5+(8.9+1)+th, 148, (53+1)/2]);
    }
    #translate([th+16, 125, th]) rotate([6, 0, 180]) cutter();

    #translate([th+16+th+(20.5+1)/2, 148-th-(34+1)/2, th]) cylinder(h=105.1, r=(34+1)/2, $fn=100);
    #translate([th+16+th+(20.5+1)/2, 95, th]) cylinder(h=85.3, r=(20+1)/2, $fn=100);
    #translate([th+16+th+(20.5+1)/2, th, th]) tape();

    #translate([th+16+th+(20.5+1)+th+5+(8.9+1), 145, th]) rotate([20, 0, 180]) cube([(8.4+1), 130+50, 40]);
    #translate([th+16+th+(20.5+1)+th+5+(8.9+1), 50, th+33]) rotate([-25, 0, 180]) cube([(7.9+1), 130+50, 40]);
}
translate([0, 0, 0]) cube([th+16+th+(20.5+1)+th+5+(8.9+1)+th-20, th, (53+1)/2]);
translate([0, 148-th, 0]) cube([th+16+th+(20.5+1)+th+5+(8.9+1)+th, th, (53+1)/2]);
}

module tape()
{
translate([-(20.5+1)/2, 0, (53+1)/2]) 
rotate([0, 90, 0])
difference()
{
    union()
    {
        translate([0, (53+1)/2, 0]) cylinder(h=(20.5+1), r=(53+1)/2, $fn=100);
        translate([-(53+1)/2, (53+1)/2, 0]) cube([(53+1), (76/2-(53+1)/2)*2+1, (20.5+1)]);
        translate([0, 76-(53+1)/2+1, 0]) cylinder(h=(20.5+1), r=(53+1)/2, $fn=100);
    }
    

}
}


module cutter()
{
translate([16, 130+50, th])
rotate([0, 0, 180]) 
difference()
{
    union()
    {
        cube([16, 130+50-11-60, 40]);
        cube([(13+1), 130+50-11, 40]);
        cube([(2.5+1), 130+50, 40]);
    }
}
}
