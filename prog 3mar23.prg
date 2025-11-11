workfile survey u 49
read(t=xls, b3) E:\Data\Surveyread.xlsx 12
show consume income gender umur
equation eq1.ls consume c income
show eq1
equation eq2.ls consume c income umur
show eq2
stom(consume, ymat)
group x c income umur
show x
stom(x,xmat)
show ymat
show consume
show xmat
matrix beta=@inverse(@transpose(xmat)*xmat)*(@transpose(xmat)*ymat)
show beta
show eq1
equation eq3.ls consume c income umur gender
show eq3
equation eq2.ls consume c income umur
