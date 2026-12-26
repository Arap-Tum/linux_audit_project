read -p "Enter your name: " name
read -p "Enter your department:  " department

echo "------------------"
echo "Employee nformation"
echo "------------------"

echo "Name: $name"
echo "Department: $department"
echo "Linux User: $(whoami)"
echo "Hostname: $(hostname)"
