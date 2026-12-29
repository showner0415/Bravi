# Plan 202b 8509: values for knockarm.ps1 (ASCII only, PowerShell 5.1 reads BOM-less files as ANSI). Same shape as knockarm-G06d.psd1.
# Joints / tip / units = layer_up_sword / layer_up_fist of data/opponents/gemma_art.tres (same numbers as build-gemma.ps1). Deg 30 / Sign +1 (decision 8372), no pommel erase.
@{
  Lines = @(
    @{ Name = 'gemma'; Sword = 'assets/art/opponents/gemma/arm_up_sword.png'; SwordJoint = @(77, 915); SwordTip = @(76, 2); SwordUnits = 0.42
       Fist = 'assets/art/opponents/gemma/arm_up_fist.png'; FistJoint = @(52, 359); FistUnits = 0.42; Deg = 30; Sign = 1; Erase = $false }
  )
}
