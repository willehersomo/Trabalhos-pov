max_trace_level 50
#include "colors.inc"    
#include "stones.inc"    
#include "textures.inc"
#declare eixo_tamanho = 30;
#declare eixo_altura = 0.005;
#declare acabamento_espelho = finish{
	ambient 0
	diffuse 0
	reflection 0.80
	phong 0
	phong_size 0
}

camera {
  perspective 
  angle 50
  location < 0, 4 , 0> 
  look_at  <4, 3,  0>  
}
global_settings { ambient_light rgb <0.5, 0.5, 0.5> }

light_source { <4, 10, -4>   rgb <1, 1, 1> }
light_source { < -4, 10, -4> rgb <0.3, 0.3, 0.3> }

background { rgb <0.3, 0.4, 0.6> }

plane      { y, 0 texture { pigment { checker White CadetBlue }  } }

//espelhos
box {<4, 0, -5> <4.5, 10, 5>
	texture {pigment {color White}
		finish {acabamento_espelho}}}

box {<-4, 0, -5> <-4.5, 10, 5>
	texture {pigment {color White}
	finish {acabamento_espelho}}}

sphere {<0, 2, 0> , 1
	texture {pigment {Candy_Cane}
	normal {bumps 0.5 scale 0.01}}
}	
