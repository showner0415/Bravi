# 106b2 C2 (plan 106b2, decisions 8158 8161): pasqua kerchief + keys paste. Src = repo-relative cut source (bg removed, color matched). Map: scarf 0.4389,0,0 ; keys 0.4389,1,-4 (raised 5px so key outline ends <=628, above counter line y630). Run: clientprops.ps1 -Src <old pasqua.png from git HEAD> -Spec this -Out <dir>
@{
  Zone = '85,30,405,195;85,196,146,224;292,196,310,230;311,196,405,288;256,541,279,565;256,566,334,599;256,600,346,652'
  Protect = '157,196,216,220;236,196,291,220;150,221,291,335;65,425,217,510;280,497,358,565'
  Paste = @(
    @{ Src = 'docs/style/basis/client-pasqua-106b2-cut.png'; Map = '0.4389,0,0'; Poly = '80,20;410,20;410,288;311,288;311,230;306,230;306,225;303,220;300,215;298,210;296,205;294,200;292,195;291,194;146,194;146,225;80,225' },
    @{ Src = 'docs/style/basis/client-pasqua-106b2-cut.png'; Map = '0.4389,1,-4'; Poly = '250,543;349,543;349,649;250,649' }
  )
}
