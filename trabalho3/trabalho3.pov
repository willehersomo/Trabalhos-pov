#include "colors.inc"

camera {
  location <-2, 3.5, -4>
  look_at  <0, 1, 0>
}

global_settings { ambient_light rgb <0.5, 0.5, 0.5> }

light_source { <4, 10, -4>  rgb <1, 1, 1> }
light_source { <-4, 10, -4> rgb <0.3, 0.3, 0.3> }

background { rgb <0.3, 0.4, 0.6> }

plane { y, 0 texture { pigment { checker White CadetBlue } } }

#declare corpo =
sphere { <0, 0, 0>, 1
  scale <1, 0.6, 0.6>
  pigment { color Yellow }
}

#declare cabeca =
sphere { <-1.1, 0, 0>, 0.45
  pigment { color Black }
}

#declare ferrao =
cone { <0.9, 0, 0>, 0.2, <1.4, 0, 0>, 0
  pigment { color Black }
}

#declare asa =
sphere { <0, 0, 0>, 1
  scale <0.4, 0.05, 0.7>
  pigment { color White }
}

#declare abelha =
union {
  object { corpo }
  object { cabeca }
  object { ferrao }
  object { asa translate <0, 0.6, -0.6> }
  object { asa translate <0, 0.6, 0.6> }
}

object { abelha translate <0, 1, 0> }
object { abelha translate <0, 1, 3> }
object { abelha translate <4, 1, 3> }
object { abelha translate <4, 1, 0> }
