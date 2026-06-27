#!/bin/bash

choice=-1

while [ $choice -ne 0 ]
do
    echo
    echo "========================================="
    echo "        SCHOOL MANAGEMENT SYSTEM"
    echo "========================================="
    echo "1. Student Management"
    echo "2. Teacher Management"
    echo "3. Course Management"
    echo "4. System Utilities"
    echo "0. Exit"

    echo
    read -p "Enter choice: " choice
    echo

    case $choice in

    1)
        (cd students && bash student_CRUD.sh)
        ;;

    2)
        (cd teachers && bash teacher_CRUD.sh)
        ;;

    3)
        (cd course && bash course_CRUD.sh)
        ;;

    4)
        bash utilities.sh
        ;;

    0)
        echo "Program Ended."
        ;;

    *)
        echo "Invalid Choice"
        ;;
    esac
done
