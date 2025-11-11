workfile exrate m 1960:01 2023:02
read(t=xls, b2) e:\data\2023-03-09_data.xls 9
show ger_exa ger_cpi ino_exa ino_cpi 
smpl 1990:01 @last
plot(x) ino_exa ino_cpi
plot(x) sin_exa sin_cpi
series ino_inf=dlog(ino_cpi)*100*12
series sin_inf=dlog(sin_cpi)*100*12
series usa_inf=dlog(us_cpi)*100*12
series ino_depr=dlog(ino_exa)*12*100
series sin_depr=dlog(sin_exa)*12*100
stats ino_inf sin_inf usa_inf ino_depr sin_depr
equation eq1.ls ino_exa c ino_cpi
show eq1

eq1.makeresid et
show eq1
plot et
eq1.auto(2)
'how to cure auto
equation eq2.ls d(ino_exa) c d(ino_cpi)
show eq2
eq2.auto(1)
eq2.auto(2)
eq2.auto(3)
show eq2
eq2.auto(1)
eq2.auto(3)
eq2.auto(1)
eq2.auto(2)
eq2.auto(3)
eq2.auto(15)
'autoregressive distributed lag
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5)  
show eq3
eq3.auto(2)
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5)  
eq3.auto(2)
eq3.auto(3)
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5)  
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5) ino_exa(-6) ino_cpi(-6) ino_exa(-7) ino_cpi(-7) ino_exa(-8) ino_cpi(-8)
eq3.auto(2)
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5) ino_exa(-6) ino_cpi(-6) ino_exa(-7) ino_cpi(-7) ino_exa(-8) ino_cpi(-8)  ino_exa(-9) ino_cpi(-9)  ino_exa(-10) ino_cpi(-10)
eq3.auto(2)
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5) ino_exa(-6) ino_cpi(-6) ino_exa(-7) ino_cpi(-7) ino_exa(-8) ino_cpi(-8)  ino_exa(-9) ino_cpi(-9)  ino_exa(-10) ino_cpi(-10) ino_exa(-11) ino_cpi(-11) ino_exa(-12) ino_cpi(-12)
eq3.auto(2)
eq3.testdrop ino_exa(-1) ino_exa(-2) 
eq3.testdrop ino_cpi(-12) ino_cpi(-11) ino_cpi(-10) ino_cpi(-9)  
'simpler models
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5) ino_exa(-6) ino_cpi(-6) ino_exa(-7) ino_cpi(-7) ino_exa(-8) ino_cpi(-8)  ino_exa(-9)   ino_exa(-10) ino_exa(-11) ino_exa(-12) 
eq3.auto(2)
equation eq3.ls ino_exa c ino_cpi ino_exa(-1) ino_cpi(-1) ino_exa(-2) ino_cpi(-2) ino_exa(-3) ino_cpi(-3) ino_exa(-4) ino_cpi(-4) ino_exa(-5) ino_cpi(-5) ino_exa(-6) ino_cpi(-6) ino_exa(-7) ino_cpi(-7) ino_exa(-8) ino_cpi(-8)  ino_exa(-9) ino_cpi(-9)  ino_exa(-10) ino_cpi(-10) ino_exa(-11) ino_cpi(-11) ino_exa(-12) ino_cpi(-12)
eq3.testdrop ino_cpi(-12) ino_cpi(-11) ino_cpi(-10) ino_cpi(-9)[


