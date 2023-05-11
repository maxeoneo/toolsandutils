#!/bin/bash

echo "job arn: $1"

while [ true ]
do
    echo "________________________________________________________________________________________________________"
    date
    echo "JOB INFO:"
    echo $(aws devicefarm get-job --arn $1)
    
    echo "SUITES:"
    SUITES=$(aws devicefarm list-suites --arn $1)
    echo $SUITES
    echo "________________________________________________________________________________________________________"
    sleep 10
done