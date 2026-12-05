echo "enter marks"
read marks
if [ $marks -lt 33 ]; then
    echo "f"
elif [ $marks -lt 55 ]; then
    echo "d"
elif [ $marks -lt 75 ]; then
    echo "e"
else
    echo "distinction"
fi