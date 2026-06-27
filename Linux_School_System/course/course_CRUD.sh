#!/bin/bash

touch courses.txt

choice=-1

while [ $choice -ne 0 ]
do
    echo
    echo "========================="
    echo " Course Management"
    echo "========================="
    echo "1. Add Course"
    echo "2. Assign Teacher to Course"
    echo "3. Remove Teacher from Course"
    echo "4. Enroll Student in Course"
    echo "5. Unenroll Student from Course"
    echo "6. View Course Details"
    echo "7. List All Courses"
    echo "8. Total Number of Courses Available"
    echo "0. Exit"

    echo
    read -p "Enter choice: " choice
    echo

    case $choice in

    1)
        read -p "Enter Course Code: " code

        if grep "^$code " courses.txt
        then
            echo "Course already exists!"
        else
            echo "$code | Not Assigned" >> courses.txt
            touch course_${code}.txt
            sudo groupadd course_${code}

            echo -e "\nCourse Created Successfully..."
        fi
        ;;

    2)
        read -p "Enter Course Code: " code
        read -p "Enter Teacher Name: " teacher
        username="${teacher}_teacher"

        if id $username
        then
            if grep "^$code " courses.txt
            then
                grep -v "^$code " courses.txt > temp.txt
                mv temp.txt courses.txt
                echo "$code | $teacher" >> courses.txt

                sudo gpasswd -a $username course_${code}

                echo -e "\nTeacher $teacher assigned to Course $code Successfully..."
            else
                echo "Course Not Found..."
            fi
        else
            echo "Teacher Not Found..."
        fi
        ;;

    3)
        read -p "Enter Course Code: " code

        if grep "^$code " courses.txt
        then
            grep -v "^$code " courses.txt > temp.txt
            mv temp.txt courses.txt
            echo "$code | Not Assigned" >> courses.txt

            read -p "Enter Teacher Name (to remove from course group): " teacher
            username="${teacher}_teacher"
            sudo gpasswd -d $username course_${code}

            echo -e "\nTeacher removed from Course $code."
            echo "Note: the teacher's account and record in teachers.txt are untouched."
        else
            echo "Course Not Found..."
        fi
        ;;

    4)
        read -p "Enter Course Code: " code
        read -p "Enter Student Name: " student
        username="${student}_student"

        if id $username
        then
            if grep "^$code " courses.txt
            then
                if grep "^$student$" course_${code}.txt
                then
                    echo "Student is already enrolled in this course."
                else
                    echo "$student" >> course_${code}.txt
                    sudo gpasswd -a $username course_${code}

                    echo -e "\nStudent $student enrolled in Course $code Successfully..."
                fi
            else
                echo "Course Not Found..."
            fi
        else
            echo "Student Not Found..."
        fi
        ;;

    5)
        read -p "Enter Course Code: " code
        read -p "Enter Student Name: " student
        username="${student}_student"

        if grep "^$student$" course_${code}.txt
        then
            grep -v "^$student$" course_${code}.txt > temp.txt
            mv temp.txt course_${code}.txt
            sudo gpasswd -d $username course_${code}

            echo -e "\nStudent $student unenrolled from Course $code."
            echo "Note: the student's account and record in students.txt are untouched."
        else
            echo "Student is not enrolled in this course."
        fi
        ;;

    6)
        read -p "Enter Course Code: " code

        if grep "^$code " courses.txt
        then
            echo -e "\n=== Course Details ==="
            grep "^$code " courses.txt

            echo -e "\n=== Enrolled Students ==="
            cat course_${code}.txt
        else
            echo "Course Not Found..."
        fi
        ;;

    7)
        echo -e "=== All Courses ===\n"
        cat courses.txt
        ;;

    8)
        echo -en "=== Total Number of Courses Available: "
        wc -l courses.txt
        ;;

    0)
        echo "Program Ended."
        ;;

    *)
        echo "Invalid Choice"
        ;;
    esac
done
