
#include "colors.inc"

camera {
  location <1, 10, -4>   
  look_at  <0, 1, 0>    
}

global_settings { ambient_light rgb <0.5, 0.5, 0.5> }

light_source { <4, 10, -4>  rgb <1, 1, 1> }
light_source { <-4, 10, -4> rgb <0.3, 0.3, 0.3> }

background { rgb <0.3, 0.4, 0.6> }

plane { y, 0 texture { pigment { checker White CadetBlue } } }


#declare petala =
sphere { <0, 0, 0>, 1
  texture {
    pigment { color Red }
    finish  { phong 0.5 }
  }
  scale     <1.6, 0.15, 0.55>   // achata e alonga
  translate <1.6, 0, 0>         // base no centro, ponta para fora
  rotate    <30, 0, 0>          // inclina a pétala
  translate <0, 2, 0>           // altura da flor
};


#declare i = 0;
#while (i < 360)
  object { petala rotate <0, i, 0> }
  #declare i = i + 30;
#end


sphere { <0, 0, 0>, 0.6
  texture {
    pigment { color Yellow }
    finish  { phong 0.6 }
  }
  scale     <1, 0.6, 1>
  translate <0, 2, 0>
}
