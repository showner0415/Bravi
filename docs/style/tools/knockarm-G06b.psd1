# Plan G06b 8371: values for knockarm.ps1 (ASCII only, PowerShell 5.1 reads BOM-less files as ANSI).
# Sword / SwordJoint / SwordTip / SwordUnits come from layer_up_sword, Fist / FistJoint / FistUnits from layer_up_fist
# of data/opponents/<name>_art.tres (the armUp layers). Paths are relative to the repository root.
# Deg / Sign of the five opponents stay empty until work 3 (calibration on Bartolo) fills them; the tool refuses an empty line.
# bartolo-cal30 / bartolo-cal45 are calibration lines (Sign = +1 is a first guess; work 3 flips it if tip_dx lands on the wrong side).
@{
  Lines = @(
    @{ Name = 'bartolo-cal30'; Sword = 'assets/art/opponents/bartolo/arm_up_sword.png'; SwordJoint = @(78, 912); SwordTip = @(76.5, 6.5); SwordUnits = 0.3165
       Fist = 'assets/art/opponents/bartolo/arm_up_fist.png'; FistJoint = @(62, 350); FistUnits = 0.3165; Deg = 30; Sign = 1 }
    @{ Name = 'bartolo-cal45'; Sword = 'assets/art/opponents/bartolo/arm_up_sword.png'; SwordJoint = @(78, 912); SwordTip = @(76.5, 6.5); SwordUnits = 0.3165
       Fist = 'assets/art/opponents/bartolo/arm_up_fist.png'; FistJoint = @(62, 350); FistUnits = 0.3165; Deg = 45; Sign = 1 }
    @{ Name = 'bruno'; Sword = 'assets/art/opponents/bruno/arm_up_sword.png'; SwordJoint = @(75, 907); SwordTip = @(72.5, 3.5); SwordUnits = 0.3937
       Fist = 'assets/art/opponents/bruno/arm_up_fist.png'; FistJoint = @(66, 349); FistUnits = 0.3937; Deg = $null; Sign = $null }
    @{ Name = 'lorenzo'; Sword = 'assets/art/opponents/lorenzo/arm_up_sword.png'; SwordJoint = @(76, 910); SwordTip = @(77.5, 3.5); SwordUnits = 0.418
       Fist = 'assets/art/opponents/lorenzo/arm_up_fist.png'; FistJoint = @(64, 356); FistUnits = 0.418; Deg = $null; Sign = $null }
    @{ Name = 'agostino'; Sword = 'assets/art/opponents/agostino/arm_up_sword.png'; SwordJoint = @(78.5, 909); SwordTip = @(75.5, 2.5); SwordUnits = 0.413
       Fist = 'assets/art/opponents/agostino/arm_up_fist.png'; FistJoint = @(69.5, 356); FistUnits = 0.413; Deg = $null; Sign = $null }
    @{ Name = 'beatrice'; Sword = 'assets/art/opponents/beatrice/arm_up_sword.png'; SwordJoint = @(82.5, 909); SwordTip = @(76.5, 2.5); SwordUnits = 0.42
       Fist = 'assets/art/opponents/beatrice/arm_up_fist.png'; FistJoint = @(73.5, 357); FistUnits = 0.42; Deg = $null; Sign = $null }
    @{ Name = 'guglielmo'; Sword = 'assets/art/opponents/guglielmo/arm_up_sword.png'; SwordJoint = @(75, 911); SwordTip = @(78.5, 2.5); SwordUnits = 0.403
       Fist = 'assets/art/opponents/guglielmo/arm_up_fist.png'; FistJoint = @(68, 358); FistUnits = 0.403; Deg = $null; Sign = $null }
  )
}
