//    3 │ povray Height=1000 Width=1800 Input_File_Name=$1 Output_File_Name=$nome".png" Pause_When_Done=1
#include "colors.inc"    // The include files contain
#include "stones.inc"    // pre-defined scene elements
#declare eixo_tamanho = 30;
#declare eixo_altura = 0.005;

camera {
  location < 0, 2, -4> // posição da câmera
  look_at  <0, 1,  0>  // direção
}
global_settings { ambient_light rgb <0.5, 0.5, 0.5> }

light_source { <4, 10, -4>   rgb <1, 1, 1> }
light_source { < -4, 10, -4> rgb <0.3, 0.3, 0.3> }

background { rgb <0.3, 0.4, 0.6> }

plane      { y, 0 texture { pigment { checker White CadetBlue }  } }

sphere {  < 0, 1.5, 0>, // centro
           0.4
	   // raio
           texture { pigment { color White }  }

   }
//olho esquerdo
sphere { 
  <-0.15, 1.6, -0.36>, 0.05 
  texture { pigment { color Black } } 
}

// Olho Direito
sphere { 
  <0.15, 1.6, -0.36>, 0.05 
  texture { pigment { color Black } } 
}



sphere{< 0, 1.5, -0.36>,
	0.1	
	texture {pigment { color Red }}
}
box { < -0.7, 0, -0.7> <0.7, 1, 0.7>
  texture {
    pigment { color Orange }
  }
}

cylinder {
    <0, 1, 0>,     // Base do cilindro (centro do topo da caixa, altura y=1)
    <0, 1.2, 0>,   // Topo do cilindro (sobe até a altura y=1.8)
    0.6           // Raio do cilindro 
    texture { pigment { color Red } } 
}

cone{ <0,1.8,0>, 0.3, <0,2.5,0>, 0
	texture {pigment {color Yellow}}
}

// Eixos x-vermelho, y-verde, z-azul (x-R,y-G,z-B)
// basta comentar para tirar da imagem final
cylinder { < -eixo_tamanho, 0.01, 0>                // eixo x
           < eixo_tamanho, 0.01, 0> eixo_altura
           pigment { color Red }}
cylinder { <   0, -eixo_tamanho,  0>                // eixo y
           < 0,  eixo_tamanho, 0> eixo_altura
           pigment { color Green }}
cylinder { <   0, 0.01, -eixo_tamanho>              // eixo z
           < 0, 0.01,  eixo_tamanho>
           eixo_altura pigment { color Blue }}
