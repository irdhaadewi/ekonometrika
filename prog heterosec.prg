eq1.makeresid e
plot e @mean(e)
eq1.fit consumef
show income consume consumef e
plot e^2 @mean(e^2)
eq1.hettest("white")
scat income e^2


show eq1
