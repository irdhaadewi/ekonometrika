smpl @all
series DJawa=0
show DJawa suku
smpl if suku=1
series DJawa=1
smpl @all
series DBatak=0
smpl if suku=3
series DBatak=1
smpl @all
show djawa dbatak suku
equation eq1.ls log(consume) c log(income)
show eq1
equation eq2.ls log(consume) c log(income) gender
show eq2
show eq1
equation eq3.ls log(consume) c log(income) gender*log(income)
show eq3
equation eq3.ls log(consume) c log(income) gender*log(income) gender
'ethnicity
equation eq3.ls log(consume) c log(income) djawa dbatak
show eq3
equation eq4.ls log(consume) c log(income) djawa dbatak log(income)*djawa log(income)*dbatak 
show eq4
equation eq5.ls log(consume) c log(income) djawa log(income)*djawa 
show eq5
equation eq4.ls log(consume) c log(income) djawa dbatak log(income)*djawa log(income)*dbatak 
