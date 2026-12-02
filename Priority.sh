
echo "Enter number of processes:"
read n

for ((i=0; i<n; i++))
do
    echo "Enter Burst Time:"
    read bt[$i]

    echo "Enter Priority:"
    read p[$i]
done

for ((i=0; i<n; i++))
do
    for ((j=i+1; j<n; j++))
    do
        if [ ${p[i]} -gt ${p[j]} ]
        then
            temp=${p[i]}
            p[i]=${p[j]}
            p[j]=$temp

            temp=${bt[i]}
            bt[i]=${bt[j]}
            bt[j]=$temp
        fi
    done
done

wt[0]=0

for ((i=1; i<n; i++))
do
    wt[$i]=$((wt[i-1]+bt[i-1]))
done

for ((i=0; i<n; i++))
do
    tat[$i]=$((wt[i]+bt[i]))
    echo "P$((i+1)) WT=${wt[i]} TAT=${tat[i]}"
done
