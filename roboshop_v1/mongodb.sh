user_id=$(id -u)
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

if [ $user_id -ne 0 ]; then
    echo "run with sudo user"
    exit 1
fi 
logs_folder="/var/log/roboshop"
logs_file="${logs_folder}/${0}.log"
mkdir -p $logs_folder
echo "Script started execution at $(date +"%F %T")" &>> $logs_file #ante output wrong ayna right ayna logs_file lo ki vellali
                                                                        # & right /wrong >>append
validate(){
    if [ $1 -ne 0 ]; then
        echo -e "${2}..${R}FAILED${N}" | tee -a $logs_file   #-e lekpothe color codes work avvavu and e anedhi echo ki chepthadhi escape sequence la
        exit 1
    else
        echo -e "${2}..${G}SUCCESS${N}" | tee -a $logs_file   # 
    fi
}

cp mongo.repo /etc/yum.repos.d/mongo.repo &>> $logs_file
validate $? "Adding mongo repo"

dnf install mongodb-org -y &>> $logs_file
validate $? "Install MongDB"

systemctl enable mongod &>> $logs_file
systemctl start mongod &>> $logs_file
validate $? "Enable and start MongoDB"

sed -i 's/127.0.0.1/0.0.0.0/g' /etc/mongod.conf
validate $? "Updating remote connections to MongoDB"

systemctl restart mongod
validate $? "Restarting MongoDB"