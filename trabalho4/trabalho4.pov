#include "colors.inc"
#include "textures.inc"
#include "woods.inc"
#include "stones.inc"


camera {
    location <-1.63, 2.6, 1.1>
    look_at <-0.47, 1.15, 0.325>
}

light_source { <0.8, 2.3, -2> rgb <0.55, 0.65, 0.85> }
light_source { <-2, 2, 2> rgb <0.25, 0.18, 0.12> shadowless }

background { rgb <0.02, 0.03, 0.05> }

plane { y, 0 texture { T_Grnt15 } }

box {
    <-1, 0, -1>, <0.5, 2, 2>
    texture { T_Wood2 }
    scale <1, 1, 0.25>
    translate <0, -0.51, 0>
}

#declare copo =
    union {
        
        difference {
        cylinder { <0, 2, 0>, <0, 3, 0>, 0.3 }
        cylinder { <0, 2.1, 0>, <0, 3.001, 0>, 0.28 }
        material { M_Glass3 }
}

    difference {
        cylinder { <0, 2.1001, 0>, <0, 3, 0>, 0.279 }
        box { <-10, 1.85, -10>, <10, 10, 10>    
                translate <0.04, 0.02, -0.22>
                rotate <-15, 0, 0>
                translate <0, -0.52, 0.12>
                scale <2, 2, 2>
}
    material { M_Water }
}
}

object { copo scale <0.5,0.5,0.5> translate <0, 0.52, -0.12> rotate <15,0,0> translate <-0.32, -0.02, 0.22> }