# Plan G06c 8384: values for knockarm.ps1 (ASCII only, PowerShell 5.1 reads BOM-less files as ANSI). Same shape as knockarm-G06b.psd1.
# Joints / tip / units come from layer_up_sword / layer_up_fist of data/opponents/<name>_art.tres (re-checked 2026-12-22); Deg 30 / Sign +1 (decision 8372).
# Optional per-line Erase = $false turns off the pommel erase of plan 8371 (plan 8385); a line without it keeps the old behaviour.
@{
  Lines = @(
    @{ Name = 'cornelia'; Sword = 'assets/art/opponents/cornelia/arm_up_sword.png'; SwordJoint = @(78, 913); SwordTip = @(72.5, 2.5); SwordUnits = 0.355
       Fist = 'assets/art/opponents/cornelia/arm_up_fist.png'; FistJoint = @(56, 356); FistUnits = 0.355; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'bastiano'; Sword = 'assets/art/opponents/bastiano/arm_up_sword.png'; SwordJoint = @(76.5, 919.9); SwordTip = @(78.5, 2.5); SwordUnits = 0.38
       Fist = 'assets/art/opponents/bastiano/arm_up_fist.png'; FistJoint = @(66.5, 368.9); FistUnits = 0.38; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'rosanna'; Sword = 'assets/art/opponents/rosanna/arm_up_sword.png'; SwordJoint = @(78.5, 915); SwordTip = @(81.5, 2.5); SwordUnits = 0.3
       Fist = 'assets/art/opponents/rosanna/arm_up_fist.png'; FistJoint = @(70.5, 359); FistUnits = 0.3; Deg = 30; Sign = 1; Erase = $false }
    # ferruccio: synthesis rejected by the eye check (30 deg reads weak, 45 deg hides half the guard); the shipped arm is generated (cutarms-G06c-ferruccio.psd1, plan 8386). Line kept for the record.
    @{ Name = 'ferruccio'; Sword = 'assets/art/opponents/ferruccio/arm_up_sword.png'; SwordJoint = @(78, 907.8); SwordTip = @(76.5, 2.5); SwordUnits = 0.32
       Fist = 'assets/art/opponents/ferruccio/arm_up_fist.png'; FistJoint = @(68, 353.8); FistUnits = 0.32; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'marzia'; Sword = 'assets/art/opponents/marzia/arm_up_sword.png'; SwordJoint = @(82, 918.2); SwordTip = @(78.5, 9.5); SwordUnits = 0.295
       Fist = 'assets/art/opponents/marzia/arm_up_fist.png'; FistJoint = @(74, 361.2); FistUnits = 0.295; Deg = 30; Sign = 1; Erase = $false }
  )
}
