#!/bin/bash

touch teachers.txt
sudo groupadd teacher

choice=-1

while [ $choice -ne 0 ]
do
    echo
    echo "========================="
    echo " Teacher Management"
    echo "========================="
    echo "1. Add Teacher"
    echo "2. Delete Teacher"
    echo "3. Search & Display Teacher"
    echo "4. List All Teachers"
    echo "5. Count Total Number of Teachers"
    echo "6. List Assigned Courses"
    echo "0. Exit"
    
    echo
    read -p "Enter choice: " choice
    echo

    case $choice in

    1)
        read -p "Enter name: " name
        username="${name}_teacher"
        
        if id $username
        then
            echo "User already exists!"
        else
            read -p "Enter employee ID: " empid
            read -p "Enter Age: " age
            
            echo " $name | $empid | $age" >> teachers.txt
            
            sudo useradd -m -s /bin/bash $username
            echo -e "\nSet password for teacher account"
            sudo passwd $username
            sudo usermod -aG teacher $username
            
            echo -e "\n*** Teacher Added Successfully ***"
        fi 
        ;;

    2)
        read -p "Enter Teacher name to delete: " name
        username="${name}_teacher"
        
        if id $username
        then
            grep -v " $name " teachers.txt > temp.txt
            mv temp.txt teachers.txt
            
            sudo userdel -r $username
            
            echo -e "\n===== Teacher deleted successfully ====="
        else
            echo "Teacher record not found!"
        fi
        ;;

    3)
        read -p "Enter Teacher Name: " name
        username="${name}_teacher"
        
        if id $username
        then 
            echo -e "\n====== Teacher Information ======"
            echo -n "Teacher User ID: "
            id -u $username
            
            echo -e "\nName | Employee ID | Age"
            grep -i " $name " teachers.txt
            
            echo -e "\n-- Teacher User Account Details --"
            grep "$username" /etc/passwd
            echo
        else
            echo "Teacher not found."
        fi 
        ;;
    4)
        echo -e "==== Listing All Teachers ====\n"
        
        echo -e "\n=== Teachers Details ===\n"
        echo "Name | Employee ID | Age"
        cat teachers.txt
        
        echo -e "\n=== Teacher User Accounts ===\n"
        grep "teacher" /etc/passwd
        ;;
    5)
        echo -en "=== Total Number of Teachers in Records: "
        wc -l teachers.txt
        ;;
    6)
        read -p "Enter Teacher Name: " name

        echo -e "\n=== Courses Assigned to $name ==="
        matches=$(grep "| $name$" ../course/courses.txt 2>/dev/null)

        if [ -n "$matches" ]
        then
            echo "$matches"
        else
            echo "No courses found for this teacher."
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
