user_id=$(id -u)
logs_folder='/var/log/shellscript'
log_file="${logs_folder}/${0}.log"
if [ $user_id -ne 0 ]; then
    echo "try with sudo"
fi
mkdir -p $logs_folder
echo "proceeding"
echo "script ex start time: $(date +"%F %T")"
validate(){
    if [ $1 -ne 0 ]; then
        echo "{$2} f" | tee -a $log_file  #log file lo vundali terminal pyna kuda undlai
    else
        echo "{$2} s" | tee -a $log_file
    fi
}
dnf install nginx -y &>>$log_file #f ayna success ayna e log file ki vellai
validate $? "nginx installation"
echo "script end time: $(date +'%F %T')"
