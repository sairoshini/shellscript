START_TIME=$(date +%s)
echo "start time:$START_TIME"
sleep 10
END_TIME=$(date +%s)
echo "endtime:$END_TIME"
DIFF=$((END_TIME - START_TIME))
echo "total:$DIFF"

