user_id=$(id -u)
if [ $user_id -ne 0 ]; then
    echo "try with sudo"
    exit 1
fi
logs_folder="/var/log/loops"
logs_file="${logs_folder}/${0}.log"
mkdir -p $logs_folder
echo "script start time at $(date +'%F %T')" &>> $logs_file
validate(){
    if [ $1 -ne 0 ]; then
        echo "${2} ....f" | tee -a $logs_file
    else
        echo "${2} ....s" | tee -a $logs_file
    fi
}

for package in $@
do
    dnf list installed ${package} &>> $logs_file
    if [ $? -ne 0 ]; then 
        echo "installing $package"
        dnf install ${package} -y &>> $logs_file
        validate $? "installing ${package}"
    else
        echo "${package} already installed"
    fi
done