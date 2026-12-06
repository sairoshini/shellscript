user_id=$(id -u)
if [ $user_id -ne 0 ]; then
    echo "try with root user"
fi
echo "proceeding"
validate(){
    if [ $1 -eq 0 ]; then
        echo "$2 success"
    else
        echo "${2} f"
        exit 1
    fi
}
dnf install nginx -y
validate $? "nginx installation"

dnf install mysql -y
validate $? "mysql installation"


