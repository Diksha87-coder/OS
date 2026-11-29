
#.  fibonacci with arguments 

fibonacci()
{
    n=$1  #here $1 means passing one argument if you want 2 argumwnt then $2 and like wise
    a=0
    b=1

    for ((i=1; i<=n; i++))
    do
        echo -n "$a "
        c=$((a + b))
        a=$b
        b=$c
    done

    echo
}




# fibonacci with function

# fibonacci()
# {
#     echo "Enter number of terms:"
#     read n
#     a=0
#     b=1
#     for (( i=1; i<=n; i++ ))
#     do
#         echo -n "$a "
#         c=$((a + b))
#         a=$b
#         b=$c
#     done
    
#     echo
# }

# fibonacci


#!/bin/bash
#reverse number

echo "Enter a number:"
read num

rev=0

while [ $num -gt 0 ]
do
    digit=$((num % 10))
    rev=$((rev * 10 + digit))
    num=$((num / 10))
done

echo "Reverse number is: $rev"



# pallindrone for number
# echo "Enter a number:"
# read num

# temp=$num
# rev=0

# while [ $num -gt 0 ]
# do
#     digit=$((num % 10))
#     rev=$((rev * 10 + digit))
#     num=$((num / 10))
# done

# if [ $temp -eq $rev ]
# then
#     echo "Palindrome number"
# else
#     echo "Not a palindrome number"
# fi





#!/bin/bash
# #pallindrone or string

# echo "Enter a string:"
# read str

# rev=$(echo "$str" | rev)

# if [ "$str" = "$rev" ]
# then
#     echo "Palindrome string"
# else
#     echo "Not a palindrome string"
# fi


