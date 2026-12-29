# 202b work0 (7) - V0 (gemma = serafina borrowed body) shots and numbers
Shots: C:\Users\shown\AppData\Local\Temp\bravi-202b\v0\<name>\ ; logs: C:\Users\shown\AppData\Local\Temp\bravi-202b\v0\logs\<name>.log ; per-shot SHA-256: C:\Users\shown\AppData\Local\Temp\bravi-202b\v0\logs\<name>.sha256
Command form: tests\run_{opponent,pattern,feel,ui}_shots.ps1 -SkipImport -Shots <dir> + args (exact args in C:\Users\shown\AppData\Local\Temp\bravi-style\202b\shoot-v0.ps1):
opp: -Opponent opponent_19 [-Sil|-Stages], opponent_04, opponent_01. pattern: -Only opponent_19 -Tier 1|4|5, -Tier 1 -Stage piazza|alley|court, pat-all = no args. feel: -Group M. ui: -Filter select-gemma.
Practice-screen stage = duel_scene DEFAULT_STAGE_PATH = alley.
hint overlaps 0 in every pattern run. feel-M includes M41-M43, M74 (serafina).

| run | png | end lines | line counts |
|---|---|---|---|
| opp-gemma | 57 | OPPONENT SHOTS OK 57 / RESULT: OK (OPPONENT SHOTS OK 57, error lines 0, warning lines 0) | view=0 ext=0 hint=0 |
| opp-gemma-sil | 28 | OPPONENT SHOTS OK 28 / RESULT: OK (OPPONENT SHOTS OK 28, error lines 0, warning lines 0) | view=0 ext=0 hint=0 |
| opp-gemma-stages | 28 | OPPONENT SHOTS OK 28 / RESULT: OK (OPPONENT SHOTS OK 28, error lines 0, warning lines 0) | view=0 ext=28 hint=0 |
| opp-serafina | 57 | OPPONENT SHOTS OK 57 / RESULT: OK (OPPONENT SHOTS OK 57, error lines 0, warning lines 0) | view=0 ext=0 hint=0 |
| opp-bartolo | 57 | OPPONENT SHOTS OK 57 / RESULT: OK (OPPONENT SHOTS OK 57, error lines 0, warning lines 0) | view=0 ext=0 hint=0 |
| pat-gemma-t1 | 13 | PATTERN SHOTS OK 13 / RESULT: OK (PATTERN SHOTS OK 13, overlap lines 7, hint lines 22, hint overlaps 0, error lines 0) | view=13 ext=0 hint=22 |
| pat-gemma-t4 | 25 | PATTERN SHOTS OK 25 / RESULT: OK (PATTERN SHOTS OK 25, overlap lines 17, hint lines 37, hint overlaps 0, error lines 0) | view=25 ext=0 hint=37 |
| pat-gemma-t5 | 25 | PATTERN SHOTS OK 25 / RESULT: OK (PATTERN SHOTS OK 25, overlap lines 20, hint lines 43, hint overlaps 0, error lines 0) | view=25 ext=0 hint=43 |
| pat-gemma-t1-piazza | 13 | PATTERN SHOTS OK 13 / RESULT: OK (PATTERN SHOTS OK 13, overlap lines 7, hint lines 22, hint overlaps 0, error lines 0) | view=13 ext=0 hint=22 |
| pat-gemma-t1-alley | 13 | PATTERN SHOTS OK 13 / RESULT: OK (PATTERN SHOTS OK 13, overlap lines 7, hint lines 22, hint overlaps 0, error lines 0) | view=13 ext=0 hint=22 |
| pat-gemma-t1-court | 13 | PATTERN SHOTS OK 13 / RESULT: OK (PATTERN SHOTS OK 13, overlap lines 7, hint lines 22, hint overlaps 0, error lines 0) | view=13 ext=0 hint=22 |
| pat-all | 180 | PATTERN SHOTS OK 180 / RESULT: OK (PATTERN SHOTS OK 180, overlap lines 74, hint lines 178, hint overlaps 0, error lines 0) | view=180 ext=0 hint=178 |
| feel-M | 79 | FEEL SHOTS OK 79 / RESULT: OK (FEEL SHOTS OK 79, error lines 0, warning lines 0) | view=0 ext=0 hint=0 |
| ui-gemma | 1 | UI SHOTS OK 1 / RESULT: OK (UI SHOTS OK 1, 1280x720, fit none, helpfit 0 lines, narrowest gap none, counterfit 0 lines, narrowest gap none, storyfit 0 lines, endingfit not judged, error lines 0, warning lines 0) | view=0 ext=0 hint=0 |

## Method (114b work folder and its mRing/mPose/mContact/mAimBlade are NOT on this PC; reimplemented - S4 must reuse these same scripts)
- C:\Users\shown\AppData\Local\Temp\bravi-style\202b\probe_v0.gd (outside repo; real opponent_view + States.put; class masks head/torso/legs/sleeve/fist/sword/blade; tell progress 0.35; output C:\Users\shown\AppData\Local\Temp\bravi-202b\v0\probe) - 26 poses. S4: rerun with gemma art in the data.
- C:\Users\shown\AppData\Local\Temp\bravi-style\202b\measure-v0.ps1 -> C:\Users\shown\AppData\Local\Temp\bravi-style\202b\measure-v0.txt ; C:\Users\shown\AppData\Local\Temp\bravi-style\202b\ring-v0.ps1 -> C:\Users\shown\AppData\Local\Temp\bravi-style\202b\ring-v0.txt
- sil: docs\style\tools\sil026.ps1 on opp-gemma-sil. R1 max 0.101 (40 pairs), R2 max head hidden 0.019 (cutr tell60), R6 0.119 (matches STYLE_BIBLE serafina 0.119 / 0.019).
- ring (19): r=26 number rings on body 0.449..0.464; shrinking r=280 ring 0.508..0.549 (7-32 on-body angles only); t5 p1-l0 r=116 0.711. Body mask = q+p engage probe figure (approx). Not the mRing numbers of 104b.
- bury = |mean Y(torso+legs+sleeve) - mean Y(8px around figure)| (own definition): piazza idle .198 q .394 p .413 big .225 thrust .408 ; alley .203 .401 .415 .238 .413 ; court .172 .377 .379 .210 .377
- extents: idle engage figY 152..631, idle close 95..715 (close toe 715), offscreen rows 0 (idle/big/q/thrust close). ext (sprite box) alley thrust-hold top 144, big-hold-close -130..719.

## Symptoms
(a) P tell blade on bare background: blade layer 40.2px engage / 54.1 close (blade+hilt layers 92.2 / 121.1); tip never over head. Plain blade (sword.png rows 4..313) ~151px engage / 195 close -> blade layer = 0.27..0.28 of it. Threshold max(1.5xV0=60/81, 0.30x=45/59) = 60 / 81 if 'blade paint' means the blade layer.
(b) serafina sword.png: guard rows 314..341, grip 342..369, pommel 370..399, joint y=345 = 4 tex px (~1.9 screen px) below guard, ~10 tex px above grip centre. Under the plain fist (cutl tell): grip texels exposed 0/647, pommel 363/881, guard 2163/3115 exposed.
(c) bow vs Q tell head move: centre 18.4px engage / 23.8 close; face bottom drop 5 / 6px; top 3 / 4.
## Other values
- G2 arm-torso gap (bg px): idle engage 9 (armAim pose, 1 row), idle close 10, cutl tell 1349 (28 rows).
- face (arm+weapon px over head): q 1754 / 2908, bow 174 / 270, cutr 43 / 70, others 0.
- float (neck bg px): 0 for idle/big/q/bow/stagger.
- pose E tip x-640: thrust TELL p=.9999 +60.3 (art=plain Arm) ; thrust RECOVERY q=0 (armThrust) +94.8 ; qmid +0.4. V0 itself is outside +-40.
- pose H q weapon angle -1.8 deg; torso top at 15%/85% width differs 50px (same for idle - measures torso shape, not shoulder raise).
- leg contact point = legs sprite rect centre: (640,535) engage = rig (0,+104); (640,591) close; on skirt, margin 36px. Torso point (657,351). For gemma's two legs x=640 is the middle of the gap.
- rings screen centres: x 370/640/910, y 146/296/526 engage (176/326/556 close). Under r<=34: mid-mid torso .69 sleeve .23 head .08 ; mid-low legs 1.00 ; mid-high head .33.
## Not measured
pose D (mContact head line), tint/paper (needs gemma art), eye judgements, coldist/grip/guard/blade ratios (gemma parts).

## measure-v0.txt (pos, pose A pairs, contacts)

pos,idle-engage,art=armAim,fist=611.2/337.7,tip=634.9/370.8,headC=640.1/207.2,headY=152..271,figX=579..709,figY=152..631
pos,stagger-engage,art=Arm,fist=609.0/413.2,tip=652.5/579.6,headC=662.8/212.2,headY=157..277,figX=584..711,figY=157..631
pos,thrust-engage,art=Arm,fist=499.8/290.6,tip=660.3/305.4,headC=640.1/207.2,headY=152..271,figX=468..709,figY=152..631
pos,cutl-engage,art=Arm,fist=506.7/243.8,tip=341.6/199.3,headC=640.1/207.2,headY=152..271,figX=342..709,figY=152..631
pos,cutr-engage,art=Arm,fist=717.9/284.3,tip=841.3/167.6,headC=640.1/207.2,headY=152..271,figX=596..842,figY=152..631
pos,big-engage,art=armUp,fist=541.3/192.4,tip=429.6/8.9,headC=623.5/207.8,headY=152..273,figX=429..705,figY=8..631
pos,double-engage,art=Arm,fist=499.8/290.6,tip=660.3/305.4,headC=640.1/207.2,headY=152..271,figX=468..709,figY=152..631
pos,p-engage,art=armAim,fist=554.1/289.3,tip=523.8/315.4,headC=640.1/207.2,headY=152..271,figX=476..709,figY=152..631
pos,q-engage,art=armUp,fist=605.5/174.3,tip=598.6/-40.6,headC=640.1/207.2,headY=152..271,figX=579..709,figY=0..631
pos,bow-engage,art=armUp,fist=605.5/174.3,tip=598.6/-40.6,headC=658.2/210.4,headY=155..276,figX=579..709,figY=0..631
pos,thrust_strike-engage,art=Arm,fist=682.8/340.3,tip=700.3/526.9,headC=639.8/198.0,headY=137..310,figX=594..728,figY=137..640
pos,qmid-engage,art=Arm,fist=638.8/323.6,tip=640.4/565.5,headC=640.1/198.8,headY=137..306,figX=593..712,figY=137..640
pos,idle-close,art=armAim,fist=602.8/335.6,tip=633.4/378.6,headC=640.1/167.1,headY=95..250,figX=561..729,figY=95..715
pos,stagger-close,art=Arm,fist=600.0/433.6,tip=656.1/648.8,headC=669.5/173.5,headY=102..258,figX=567..732,figY=102..715
pos,thrust-close,art=Arm,fist=458.7/274.9,tip=666.2/294.0,headC=640.1/167.1,headY=95..250,figX=417..729,figY=95..715
pos,cutl-close,art=Arm,fist=467.7/214.4,tip=253.8/156.6,headC=640.1/167.1,headY=95..250,figX=254..729,figY=95..715
pos,cutr-close,art=Arm,fist=740.9/266.9,tip=900.5/115.6,headC=640.1/167.1,headY=95..250,figX=583..901,figY=95..715
pos,big-close,art=armUp,fist=512.6/147.7,tip=368.2/-90.1,headC=618.7/167.8,headY=95..252,figX=413..725,figY=0..715
pos,double-close,art=Arm,fist=458.7/274.9,tip=666.2/294.0,headC=640.1/167.1,headY=95..250,figX=417..729,figY=95..715
pos,p-close,art=armAim,fist=528.9/273.2,tip=489.5/306.8,headC=640.1/167.1,headY=95..250,figX=428..729,figY=95..715
pos,q-close,art=armUp,fist=595.2/124.4,tip=585.7/-153.8,headC=640.1/167.1,headY=95..250,figX=561..729,figY=0..715
pos,bow-close,art=armUp,fist=595.2/124.4,tip=585.7/-153.8,headC=663.6/171.0,headY=99..256,figX=561..729,figY=0..715
pos,thrust_strike-close,art=Arm,fist=698.9/347.2,tip=718.0/580.6,headC=639.8/155.0,headY=76..340,figX=580..754,figY=76..719
pos,qmid-close,art=Arm,fist=638.4/352.8,tip=640.5/630.5,headC=640.1/158.1,headY=76..336,figX=580..734,figY=76..719
pose,thrust~cutl,47.3,335.9
pose,thrust~cutr,218.1,227.5
pose,thrust~big,106.6,375.7
pose,thrust~double,0.0,0.0
pose,thrust~p,54.3,136.9
pose,thrust~q,157.1,351.5
pose,thrust~bow,157.1,351.5
pose,cutl~cutr,215.0,500.7
pose,cutl~big,61.9,209.7
pose,cutl~double,47.3,335.9
pose,cutl~p,65.8,216.0
pose,cutl~q,120.7,351.6
pose,cutl~bow,120.7,351.6
pose,cutr~big,199.1,441.2
pose,cutr~double,218.1,227.5
pose,cutr~p,163.8,350.2
pose,cutr~q,157.3,319.7
pose,cutr~bow,157.3,319.7
pose,big~double,106.6,375.7
pose,big~p,97.8,320.6
pose,big~q,66.7,176.1
pose,big~bow,66.7,176.1
pose,double~p,54.3,136.9
pose,double~q,157.1,351.5
pose,double~bow,157.1,351.5
pose,p~q,126.0,363.8
pose,p~bow,126.0,363.8
pose,q~bow,0.0,0.0
contact,idle-engage,torso_pt,at=657/351,on=torso,margin=5
contact,idle-engage,legs_pt,at=640/535,on=legs,margin=36
contact,idle-close,torso_pt,at=662/353,on=torso,margin=7
contact,idle-close,legs_pt,at=640/591,on=legs,margin=47
contact,big-engage,torso_pt,at=650/350,on=torso,margin=44
contact,big-engage,legs_pt,at=640/535,on=legs,margin=36
contact,p-engage,torso_pt,at=657/351,on=torso,margin=45
contact,p-engage,legs_pt,at=640/535,on=legs,margin=36
contact,q-engage,torso_pt,at=657/351,on=torso,margin=45
contact,q-engage,legs_pt,at=640/535,on=legs,margin=36
