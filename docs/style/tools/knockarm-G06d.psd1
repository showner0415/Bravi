# Plan G06d 8393: values for knockarm.ps1 (ASCII only, PowerShell 5.1 reads BOM-less files as ANSI). Same shape as knockarm-G06c.psd1.
# Joints / tip / units come from layer_up_sword / layer_up_fist of data/opponents/<name>_art.tres (plan G06d basis table); Deg 30 / Sign +1 (decision 8372).
# All six lines have Erase = $false (plan 8393: the pommel erase is off from the start).
@{
  Lines = @(
    @{ Name = 'serafina'; Sword = 'assets/art/opponents/serafina/arm_up_sword.png'; SwordJoint = @(75.5, 910); SwordTip = @(73.5, 2.5); SwordUnits = 0.42
       Fist = 'assets/art/opponents/serafina/arm_up_fist.png'; FistJoint = @(54.5, 358); FistUnits = 0.42; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'ugo'; Sword = 'assets/art/opponents/ugo/arm_up_sword.png'; SwordJoint = @(78, 909.2); SwordTip = @(82.5, 2.5); SwordUnits = 0.295
       Fist = 'assets/art/opponents/ugo/arm_up_fist.png'; FistJoint = @(77, 353.2); FistUnits = 0.295; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'zanobi'; Sword = 'assets/art/opponents/zanobi/arm_up_sword.png'; SwordJoint = @(77, 912.2); SwordTip = @(75.7, 2.7); SwordUnits = 0.295
       Fist = 'assets/art/opponents/zanobi/arm_up_fist.png'; FistJoint = @(76, 356.2); FistUnits = 0.295; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'diamante'; Sword = 'assets/art/opponents/diamante/arm_up_sword.png'; SwordJoint = @(77, 917.2); SwordTip = @(74.7, 7.7); SwordUnits = 0.295
       Fist = 'assets/art/opponents/diamante/arm_up_fist.png'; FistJoint = @(77, 356.2); FistUnits = 0.295; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'lamberto'; Sword = 'assets/art/opponents/lamberto/arm_up_sword.png'; SwordJoint = @(78, 914.2); SwordTip = @(81.3, 6.7); SwordUnits = 0.295
       Fist = 'assets/art/opponents/lamberto/arm_up_fist.png'; FistJoint = @(78, 352.2); FistUnits = 0.295; Deg = 30; Sign = 1; Erase = $false }
    @{ Name = 'vincenza'; Sword = 'assets/art/opponents/vincenza/arm_up_sword.png'; SwordJoint = @(80.5, 875.2); SwordTip = @(80, 10.5); SwordUnits = 0.295
       Fist = 'assets/art/opponents/vincenza/arm_up_fist.png'; FistJoint = @(72.5, 431.2); FistUnits = 0.295; Deg = 30; Sign = 1; Erase = $false }
  )
}
