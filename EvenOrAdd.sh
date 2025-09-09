#!/bin/bash

echo "Enter a Number:"
read num1

# Calculate remainder
remainder=$((num1 % 2))

if [ $remainder -eq 0 ]; then
    echo "The Given Number is Even"
else
    echo "The Given Number is Odd"
fi
