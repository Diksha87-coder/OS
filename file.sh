echo " This is the first file." > file1.txt
echo " This is the first file." > file2.txt
echo "Two files, 'file1.txt' and 'file2.txt', have been created."
if cmp -s "file1.txt" "file2.txt"; then
        echo "The files are identical"
        read -p "Do you want to delete 'file2.txt' ? (y/n)" answer
        if [ "$answer" = "y" ]; then
                rm "file2.txt"
                echo " 'file2.txt' has been deleted."
        else
                echo " 'file2.txt' has not been deleted."
        fi
else
        echo " The files are different."
fi