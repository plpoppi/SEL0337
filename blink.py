from gpiozero import LED
from time import sleep

PinLED = LED(18)

try:
    PinLED.on()
    sleep(0.5)
    PinLED.off()
    sleep(0.5)
except KeyboardInterrupt:
    PinLED.close()
