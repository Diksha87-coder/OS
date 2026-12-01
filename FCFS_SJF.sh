
#FCFS

# echo "Enter number of processes:"
# read n

# declare -a at bt ct tat wt

# for ((i=0; i<n; i++))
# do
#     echo "Enter Arrival Time for Process $((i+1)):"
#     read at[$i]

#     echo "Enter Burst Time for Process $((i+1)):"
#     read bt[$i]
# done

# ct[0]=$((at[0] + bt[0]))

# for ((i=1; i<n; i++))
# do
#     if (( ct[i-1] < at[i] ))
#     then
#         ct[$i]=$((at[i] + bt[i]))
#     else
#         ct[$i]=$((ct[i-1] + bt[i]))
#     fi
# done

# total_wt=0
# total_tat=0

# for ((i=0; i<n; i++))
# do
#     tat[$i]=$((ct[i] - at[i]))
#     wt[$i]=$((tat[i] - bt[i]))
# done

# echo "=================================================================="
# echo "Process | AT | BT | CT | WT | TAT"
# echo "=================================================================="

# for ((i=0; i<n; i++))
# do
#     echo "P$((i+1))       ${at[$i]}    ${bt[$i]}    ${ct[$i]}    ${wt[$i]}    ${tat[$i]}"

#     total_wt=$((total_wt + wt[i]))
#     total_tat=$((total_tat + tat[i]))
# done


# avg_wt=$((total_wt / n))
# avg_tat=$((total_tat / n))

# echo "Average Waiting Time: $avg_wt"
# echo "Average Turnaround Time: $avg_tat"


#SJF

echo "Enter number of processes:"
read n

declare -a at bt ct tat wt completed

for ((i=0; i<n; i++))
do
    echo "Enter Arrival Time for P$((i+1)):"
    read at[i]

    echo "Enter Burst Time for P$((i+1)):"
    read bt[i]

    completed[i]=0
done

time=0
total_wt=0
total_tat=0
count=0

while ((count < n))
do
    min=-1

    for ((i=0; i<n; i++))
    do
        if ((completed[i] == 0 && at[i] <= time))
        then
            if ((min == -1 || bt[i] < bt[min]))
            then
                min=$i
            fi
        fi
    done

    if ((min == -1))
    then
        time=$((time + 1))
    else
        time=$((time + bt[min]))

        ct[min]=$time
        tat[min]=$((ct[min] - at[min]))
        wt[min]=$((tat[min] - bt[min]))

        completed[min]=1
        count=$((count + 1))
    fi
done

echo "------------------------------------------------"
echo "Process | AT | BT | CT | WT | TAT"
echo "------------------------------------------------"

for ((i=0; i<n; i++))
do
    echo "P$((i+1)) | ${at[i]} | ${bt[i]} | ${ct[i]} | ${wt[i]} | ${tat[i]}"

    total_wt=$((total_wt + wt[i]))
    total_tat=$((total_tat + tat[i]))
done

avg_wt=$(echo "scale=2; $total_wt / $n" | bc)
avg_tat=$(echo "scale=2; $total_tat / $n" | bc)

echo "Average Waiting Time: $avg_wt"
echo "Average Turnaround Time: $avg_tat"
