#!/usr/bin/awk -f

# A script which generates a histogram of random numbers between 0 and 100, grouped into ranges of 10 (0-9, 10-19 and so on) and outputs both the actual count and the percentage
# The script used to populate this script with data: awk 'BEGIN {for(i=1;i<200;i++) print int(101*rand())}' | awk -f histo.awk

BEGIN {
        # Counter initialization
        for (i = 0; i < 100; i += 10) {
            count[i] = 0
            # printf "Range " i # Testing the output
            # printf "\n"
        }
    }

    {
        # Determine which range it belongs to (1..9, 10..19 and so on) based on input
        range = int($1 / 10) * 10

        # Increment the counter for this particular range
        count[range]++
        total++
    }

END {
    # Output the histogram to the user
    for (i = 0; i < 100; i += 10) {
        
        # Calculating range labels
        start = 1
        end = i + 9

        # Get the count for the range
        number = count[i]

        # Counting percent
        percent = (number / total) * 100

        # Printing the range (start, end and the number)
        printf "Range %2d - %2d: %2d (%.1f%%) ", start, end, number, percent

        # Outputing stars for the ranges in a for loop (percentage for a better visual effect)
        for (j = 0; j < int(percent); j++) {
            printf "*" # Print a star on each iteration
        }

        # Print a new line after the loop is finished
        printf "\n"
    }
    

}