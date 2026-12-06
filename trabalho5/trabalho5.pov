#include "colors.inc"
camera {
location <3, 1.5, -7.5>
look_at <0, 0, 0>
}
light_source { <-5, 8, -10> color White }
light_source { <6, 3, -5> color rgb 0.5 }
background { color rgb Black }
#declare Estrela =
intersection {
prism {
linear_sweep
linear_spline
-1, 1,
11,
<0, 2>,
<-0.5, 0.6>,
<-1.9, 0.6>,
<-0.7, -0.2>,
<-1.2, -1.6>,
<0, -0.8>,
<1.2, -1.6>,
<0.7, -0.2>,
<1.9, 0.6>,
<0.5, 0.6>,
<0, 2>
}
sphere { <0, 6.52, 0>, 6.82 }
sphere { <0, -6.52, 0>, 6.82 }
rotate x*-90
pigment { color Yellow }
}
object { Estrela pigment { color Yellow } }
object { Estrela scale 0.15 translate <-12.2, 5.7, 5> }
object { Estrela scale 0.1 translate <-11.4, 2.7, 5> }
object { Estrela scale 0.12 translate <-12.4, -1.4, 5> }
object { Estrela scale 0.08 translate <-15.0, -5.9, 5> }
object { Estrela scale 0.06 translate <-15.8, -10.1, 5> }
object { Estrela scale 0.07 translate <-8.4, 5.5, 5> }
object { Estrela scale 0.05 translate <-7.7, 1.0, 5> }
object { Estrela scale 0.09 translate <-8.9, -0.8, 5> }
object { Estrela scale 0.15 translate <-7.6, -5.8, 5> }
object { Estrela scale 0.1 translate <-7.9, -8.1, 5> }
object { Estrela scale 0.12 translate <-2.5, 5.0, 5> }
object { Estrela scale 0.08 translate <-4.8, -7.9, 5> }
object { Estrela scale 0.06 translate <-0.3, 4.3, 5> }
object { Estrela scale 0.07 translate <-0.7, -6.9, 5> }
object { Estrela scale 0.05 translate <2.0, 4.2, 5> }
object { Estrela scale 0.09 translate <2.7, 1.3, 5> }
object { Estrela scale 0.15 translate <1.9, -0.9, 5> }
object { Estrela scale 0.1 translate <2.6, -3.9, 5> }
object { Estrela scale 0.12 translate <3.0, -5.4, 5> }
object { Estrela scale 0.08 translate <5.0, 4.2, 5> }
object { Estrela scale 0.06 translate <4.4, 1.3, 5> }
object { Estrela scale 0.07 translate <4.1, -0.6, 5> }
object { Estrela scale 0.05 translate <4.2, -3.3, 5> }
object { Estrela scale 0.09 translate <5.6, -5.4, 5> }
