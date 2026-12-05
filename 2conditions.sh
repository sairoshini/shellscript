user_id=$(id -u)
if [ $user_id ne 0]; then
    echo "try with root user"
fi
echo "proceeding"
dnf install ngggginx -y
if [ $? -eq 0]; then
    echo "nginx installtion success"
else
    echo "nginx f"
    exit 1
fi
dnf install mysql -y
if [$? -eq 0 ]; then
    echo "mysql installation success"
else
    echo "mysql f"
    exit 1
fi