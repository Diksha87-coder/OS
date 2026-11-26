#with modulus
#!/bin/bash

echo "Enter a number:"
read n

if [ $((n % 2)) -eq 0 ]
then
    echo "Even number"
else
    echo "Odd number"
fi


#with expression
#!/bin/bash

echo "Enter a number:"
read n

r=`expr $n % 2`

if [ $r -eq 0 ]
then
    echo "Even number"
else
    echo "Odd number"
fi


#using case statement
#!/bin/bash

echo "Enter a number:"
read n

r=$((n % 2))

case $r in
    0) echo "Even number" ;;
    *) echo "Odd number" ;;
esac




#using logical AND
#!/bin/bash

echo "Enter a number:"
read n

if (( n % 2 == 0 )) && (( n >= 0 || n < 0 ))
then
    echo "Even number"
else
    echo "Odd number"
fi



#using loop
#!/bin/bash

echo "Enter a number:"
read n

while [ $n -ge 0 ] || [ $n -lt 0 ]
do
    if [ $((n % 2)) -eq 0 ]
    then
        echo "Even number"
    else
        echo "Odd number"
    fi
    break
done

#prime number
#!/bin/bash

read -p "Enter a number: " num

if [ $num -le 1 ]; then
    echo "Invalid input number (enter number greater than 1)"
else
    echo "Prime numbers up to $num are:"

    for ((n=2; n<=num; n++))
    do
        is_prime=1
        for ((i=2; i<=n/2; i++))
        do
            if [ $((n % i)) -eq 0 ]; then
                is_prime=0
                break
            fi
        done

        if [ $is_prime -eq 1 ]; then
            echo $n
        fi
    done
fi
