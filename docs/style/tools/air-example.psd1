# G11 7456: example spec for airmask.ps1 (ASCII only). Copy to air-<stage>.psd1 and edit per stage.
@{
  Regions = @(
    @{ Channel = 'R'; Box = @(0, 0, 1280, 260); Colors = @(); Tol = 0; Feather = 24 },
    @{ Channel = 'R'; Box = @(0, 520, 1280, 200); Colors = @('3E4A55'); Tol = 30; Feather = 16 }
  )
  LayerColors = @{ light = 'FFD18C'; dust = '6B4F33'; glint = 'D9D9CC'; mist = '4A5560' }
  Values = @{ light_amp = 0.02; dust_alpha = 0; glint_alpha = 0; mist_alpha = 0 }
}
