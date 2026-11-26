#!/bin/bash

liberar_gpio() {
    echo 0 > /sys/class/gpio/gpio18/value
    echo 18 > /sys/class/gpio/unexport
    exit
}

trap liberar_gpio INT TERM

echo 18 > /sys/class/gpio/export
echo out > /sys/class/gpio/gpio18/direction

while true
    do 
        echo 1 > /sys/class/gpio/gpio18/value
        sleep 0.5s
        echo 0 > /sys/class/gpio/gpio18/value
        sleep 0.5s
    done
