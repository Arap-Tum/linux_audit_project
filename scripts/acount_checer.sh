user=("kibet" "brian" "mercy")

for user in "${users[@]}"
do
	if id "$user" &>dev/null; then 
	    echo "$user exists"
	else
	    eho "$user does not exist"
	fi
done 
