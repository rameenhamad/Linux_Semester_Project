#!/bin/bash

choice=-1

while [ $choice -ne 0 ]
do
    echo
    echo "========================="
    echo " System Utilities"
    echo "========================="
    echo "1. Space Used by Records (Students, Teachers, Courses)"
    echo "2. Count Total Students, Teachers, Courses"
    echo "3. Find a Record File"
    echo "4. List All Record Files (Recursive)"
    echo "5. Check Free Disk Space"
    echo "6. Check Free RAM"
    echo "7. Backup All Records"
    echo "8. Total Size of School Directory"
    echo "0. Exit"

    echo
    read -p "Enter choice: " choice
    echo

    case $choice in

    1)
        echo -e "=== Space Used by Each Record File ===\n"

        echo "-- Students --"
        du -h students/students.txt 2>/dev/null

        echo -e "\n-- Teachers --"
        du -h teachers/teachers.txt 2>/dev/null

        echo -e "\n-- Courses --"
        du -h course/courses.txt 2>/dev/null
        du -h course/course_*.txt 2>/dev/null
        ;;

    2)
        echo -e "=== Total Counts ===\n"

        echo -en "Total Students: "
        wc -l < students/students.txt 2>/dev/null

        echo -en "Total Teachers: "
        wc -l < teachers/teachers.txt 2>/dev/null

        echo -en "Total Courses: "
        wc -l < course/courses.txt 2>/dev/null
        ;;

    3)
        read -p "Enter part of the filename to search for: " keyword

        echo -e "\n=== Matching Files ==="
        find . -iname "*${keyword}*"
        ;;

    4)
        echo -e "=== All Record Files (Recursive Listing) ===\n"
        ls -lR .
        ;;

    5)
        echo -e "=== Free Disk Space ===\n"
        df -h .
        ;;

    6)
        echo -e "=== Free RAM ===\n"
        free -m
        ;;

    7)
    	BACKUP_DIR="$HOME/Desktop/Linux_School_System/backups"
    	mkdir -p "$BACKUP_DIR"
        backup_name="school_backup_$(date +%Y%m%d_%H%M%S).tar"

        tar -cvf "$BACKUP_DIR/$backup_name" students/students.txt teachers/teachers.txt course/courses.txt course/course_*.txt 2>/dev/null

        echo -e "\nBackup created: $backup_name"
        ;;

    8)
        echo -en "=== Total Size of School Directory: "
        du -sh .
        ;;

    0)
        echo "Program Ended."
        ;;

    *)
        echo "Invalid Choice"
        ;;
    esac
done
