var=10
var2=20
var3=shiva
echo "adding:$var+$var2"
echo $((var+var2+var3))
declare -i var4=30
#declare -p var4
declare -i var5=40
declare -i var6
var6=var5+1
echo "var6: $var6"
fruits=('apple' 'banana' 'mango')
echo "fruits:${fruits[@]}"
echo "fruits:${fruits[1]}"
echo "fruits:${fruits[0]}"
