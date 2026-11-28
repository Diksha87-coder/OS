#FILE PERMMISSSION
#!/bin/bash

# echo "This is the third file" > file3.txt

# file="file3.txt"

# if [ ! -f "$file" ]; then
#     echo "The file '$file' does not exist."
#     exit 1
# fi

# if [ -r "$file" ] && [ -w "$file" ] && [ -x "$file" ]; then
#     echo "The file '$file' has read, write, and execute permissions."
# else
#     echo "The file '$file' does not have all permissions."

#     [ ! -r "$file" ] && echo "Missing read permission."
#     [ ! -w "$file" ] && echo "Missing write permission."
#     [ ! -x "$file" ] && echo "Missing execute permission."
# fi


//MARKS AND PERCENTAGE OF STUDENTS

#!/bin/bash

# echo -n "Enter student name: "
# read name

# echo -n "Enter student roll number: "
# read rollnumber
# echo "Enter marks of three subjects:"
# echo -n "Enter marks of first subject (out of 100): "
# read a
# echo -n "Enter marks of second subject (out of 100): "
# read b
# echo -n "Enter marks of third subject (out of 100): "
# read c

# total=$((a + b + c))
# percentage=$((total * 100 / 300))

# echo ""
# echo "Student's Name: $name"
# echo "Student's Roll No.: $rollnumber"
# echo "Marks of First Subject: $a"
# echo "Marks of Second Subject: $b"
# echo "Marks of Third Subject: $c"
# echo "Student's Total Marks: $total (out of 300)"
# echo "Student's Percentage: $percentage%"

# if [ "$percentage" -ge 80 ]; then
#     echo "Grade A"
# elif [ "$percentage" -ge 70 ]; then
#     echo "Grade B"
# elif [ "$percentage" -ge 60 ]; then
#     echo "Grade C"
# elif [ "$percentage" -ge 50 ]; then
#     echo "Grade D"
# else
#     echo "Grade F"
# fi




#!/bin/bash
#  WITH PARAMETER
# grade() {
#     percentage=$1

#     if [ "$percentage" -ge 80 ]; then
#         echo "Grade A"
#     elif [ "$percentage" -ge 70 ]; then
#         echo "Grade B"
#     elif [ "$percentage" -ge 60 ]; then
#         echo "Grade C"
#     elif [ "$percentage" -ge 50 ]; then
#         echo "Grade D"
#     else
#         echo "Grade F"
#     fi
# }

# echo -n "Enter percentage: "
# read percentage

# grade "$percentage"



# #!/bin/bash
# WITHOUT PARAMETER
grade() {
    echo -n "Enter percentage: "
    read percentage

    if [ "$percentage" -ge 80 ]; then
        echo "Grade A"
    elif [ "$percentage" -ge 70 ]; then
        echo "Grade B"
    elif [ "$percentage" -ge 60 ]; then
        echo "Grade C"
    elif [ "$percentage" -ge 50 ]; then
        echo "Grade D"
    else
        echo "Grade F"
    fi
}

grade

