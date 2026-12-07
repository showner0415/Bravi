# Plan 084b task 7: Marzia's parts sheet P1a recoloured (basis/marzia-parts.png is the generated original; Sheet = its copy with the D/A/R fills moved to the spec hex by recolor-marzia.ps1, saved as $env:TEMP\bravi-style\084b\accepted\marzia-parts.png), Out = assets/art/opponents/marzia (the three heads come from cutparts-marzia-heads.psd1).
# Box = the opaque blob bounding box + 3; K = 0.5679 (torso neck stub top to pelvis = 200 units); legs scale 0.9791, head 0.8623, feather/hat 0.74, arm 0.596, hand 0.933, sword 0.816 (the joints and boxes were measured on board S2).
@{
  Sheet = 'accepted\marzia-parts.png'
  Out = 'assets\art\opponents\marzia'
  K = 0.5679
  Parts = @(
    @('Head', 'head', 61, 93, 226, 338, 143.5, 344.6, 0.8623, 0.8623), @('HeadOops', 'head_oops', 271, 93, 436, 338, 353.5, 346.6, 0.8623, 0.8623),
    @('HeadDizzy', 'head_dizzy', 482, 93, 647, 338, 565.0, 346.6, 0.8623, 0.8623), @('Hat', 'hat', 747, 251, 899, 313, 823.0, 298.6, 0.74, 0.74),
    @('Feather', 'feather', 972, 267, 1096, 320, 1008.0, 325.0, 0.74, 0.74), @('Torso', 'torso', 118, 444, 349, 877, 224.0, 866.2, 1, 1),
    @('Legs', 'legs', 470, 508, 689, 939, 579.5, 549.7, 0.9791, 0.9791), @('Arm', 'arm', 809, 522, 899, 859, 854.0, 564.9, 0.596, 0.596),
    @('Hand', 'hand', 1022, 656, 1107, 735, 1064.5, 663.0, 0.933, 0.933), @('Sword', 'sword', 1242, 459, 1386, 922, 1314.0, 880.0, 0.816, 0.816)
  )
}
