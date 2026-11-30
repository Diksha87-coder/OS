#!/bin/bash
#WITHOUT FUNCTION
echo "Enter a number:"
read num

temp=$num
sum=0

while [ $temp -gt 0 ]
do
    digit=$((temp % 10))
    cube=$((digit * digit * digit))
    sum=$((sum + cube))
    temp=$((temp / 10))
done

if [ $sum -eq $num ]
then
    echo "$num is an Armstrong number"
else
    echo "$num is not an Armstrong number"
fi




#WITH FUNCTION#!/bin/bash

armstrong()
{
    num=$1
    temp=$num
    sum=0

    while [ $temp -gt 0 ]
    do
        digit=$((temp % 10))
        cube=$((digit * digit * digit))
        sum=$((sum + cube))
        temp=$((temp / 10))
    done

    if [ $sum -eq $num ]
    then
        echo "$num is an Armstrong number"
    else
        echo "$num is not an Armstrong number"
    fi
}

echo "Enter a number:"
read n

armstrong $n