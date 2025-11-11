plot log(ino_exa) @mean(log(ino_exa)) 
plot dlog(ino_exa) @mean(dlog(ino_exa)) 
'look different case
'suppose y(t)=b*y(t-1)+e
workfile kk u 1000
rndseed 86336
series e=nrnd
hist e
series v=nrnd
hist v
smpl 1 1
series y=0
series x=0
smpl 2 @last
series y=y(-1)+e
series x=x(-1)+v
plot e @mean(e)
plot y @mean(y)
plot v @mean(v)
plot x @mean(x)
plot(x) x y
equation eq1.ls y c x
show eq1
'if gamma is not 1
series y=1.0*y(-1)+e
plot y @mean(y)
series y=0.1*y(-1)+e
plot y @mean(y)
series y=0.6*y(-1)+e
plot y @mean(y)
series y=0.9*y(-1)+e
plot y @mean(y)
series y=0.956*y(-1)+e
plot y @mean(y)
series y=0.956*y(-1)+e
plot y @mean(y)
'if gamma > 1
series y=1.2*y(-1)+e
plot y @mean(y)
series y=1.01*y(-1)+e
plot y @mean(y)
show y
'unit root test
series y=1.00*y(-1)+e
plot y @mean(y)
equation eq1.ls y c y(-1)
show eq1
uroot(c,0) y
