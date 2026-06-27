#!/bin/bash

touch students.txt
sudo groupadd student

choice=-1

while [ $choice -ne 0 ]
do
    echo
    echo "========================="
    echo " Student Management"
    echo "========================="
    echo "1. Add Student"
    echo "2. Delete Student"
    echo "3. Search & Display Student"
    echo "4. List All Students"
    echo "5. Count Total Number of Students"
    echo "6. Show 10 Early Enrolled Students"
    echo "7. Show 10 Recently Enrolled Students"
    echo "8. List Enrolled Courses"
    echo "0. Exit"
    
    echo
    read -p "Enter choice: " choice
    echo
    case $choice in

    1)
    	read -p "Enter name: " name
    	username="${name}_student"
    	
    	if id $username
    	then
	    echo "User already exists!"
	else
	    read -p "Enter roll-num: " rollnum
	    read -p "Enter Age: " age
		
	    echo "$name | $rollnum | $age" >> students.txt
	    
	    sudo useradd -m -s /bin/bash $username
	    echo -e "\nSet password for student account"
	    sudo passwd $username
	    sudo usermod -aG student $username
	    
	    echo -e "\n***Student Added Succesfully...***"
	 fi 
	 ;;

    2)
        read -p "Enter Student name to delete: " name
        username="${name}_student"
        
        if id $username
        then
		grep -v "$name " students.txt > temp.txt
		mv temp.txt students.txt
		
		sudo userdel -r $username

		echo -e "\n=====Student deleted successfully....====="
	else
		echo "Student Record Not Found! Double check your Entry....."
	fi
        ;;

    3)
        read -p "Enter Student Name: " name
        username="${name}_student"
        
	if id $username
	then 
		echo -e "\n====== Student Information ======"
		echo -n "Student User-id: "
		id -u $username
		
		echo -e "\nName | Roll Number | Age"
		grep -i "$name " students.txt
		
		echo -e "\n--Student User Account Details--"
		grep "$username" /etc/passwd
		echo
	else
		echo "student Not found....."
	fi ;;
    4)
        echo -e "====---****Listing All Students***---====\n"
        
        echo -e "\n ===Students Details=== \n"
        echo "Name | Roll Number | Age"
        cat students.txt
        
        echo -e "\n === Students User Accounts ===\n"
        grep "student" /etc/passwd
        ;;	
    5)
        echo -en "=== Total Number of Students in Records: "
        wc -l students.txt
        ;;
    6)
        echo -e "=== Early Enrolled 10 Students ==="
        head -n 10 students.txt
        ;;
    7)
        echo -e "\n=== Recently Enrolled 10 Students ==="
        tail -n 10 students.txt
        ;;
    8)
        read -p "Enter Student Name: " name

        echo -e "\n=== Courses Enrolled by $name ==="
        found=0

        for file in ../course/course_*.txt
        do
            if grep -q "^$name$" "$file" 2>/dev/null
            then
                code=$(basename "$file" .txt)
                code=${code#course_}
                echo "$code"
                found=1
            fi
        done

        if [ $found -eq 0 ]
        then
            echo "No courses found for this student."
        fi
        ;;
    0)
        echo "Program Ended."
        ;;
    *)
        echo "Invalid Choice"
        ;;
    esac
done
