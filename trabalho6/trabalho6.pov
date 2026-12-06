#include "colors.inc"
#include "textures.inc"
#include "woods.inc"

camera {
    location <1, 10, -7> 
    look_at <0, 3.5, 0>  
    rotate <0, 360 * clock, 0> 
}

global_settings {
    ambient_light rgb <0.3, 0.3, 0.3>
    assumed_gamma 1.0
}

light_source {
    <4, 12, -6>
    rgb <1.2, 1.1, 1.0>
}

light_source {
    <-5, 8, -4>
    rgb <0.7, 0.7, 0.8>
}

  plane { y, 0 texture { pigment { color Black } } }


  #declare altura = 6.5;   

  #declare petala =
  sphere { <0, 0, 0>, 1
    texture {
      pigment { color Red }
      finish  { phong 0.5 }
    }
    scale     <0.6, 0.1, 0.35>    
    translate <1.2, 0, 0>          
    rotate    <30, 0, 0>
    translate <0, altura, 0>
  }

  #declare miolo =
  sphere { <0, 0, 0>, 0.6
    texture {
      pigment { color Brown }
      finish  { phong 0.6 }
    }
    scale     <1, 0.6, 1>
    translate <0, altura, 0>
  }

  #declare caule =
  cylinder { <0, 0, 0>, <0, altura, 0>, 0.2
    pigment { color Green }
  }


#declare flor = union {
    #declare i = 30;
    #while (i < 360)
        object { petala rotate <0, i, 0> }
        #declare i = i + 30;
    #end

    object { 
        petala 
        translate <0, -4 * clock, 0> 
    }

    object { miolo }
    object { caule }
}



  object { flor }
  
  
  #declare campanula =
  merge { 
   
    difference {
      cylinder { <0, 0.001, 0>, <0, 5.01, 0>, 3 }
      cylinder { <0, -1, 0>,    <0, 5.1, 0>,  2.8 } 
        
    }

    difference {
      sphere { <0, 5, 0>, 3 }
      sphere { <0, 5, 0>, 2.8 }
      plane  { y, 5 }         
    }
    
      material { M_Glass }

 
  }

  object { campanula }
  
  cylinder { <0,0.1,0> <0,0.15,0> 2.7 texture { T_Wood29 }}
  cylinder { <0,0,0> <0,0.1,0> 3  texture {T_Wood5}}


  
  
  

  
 

