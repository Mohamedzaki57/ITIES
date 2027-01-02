**controller area network**

Bosch -> BMW & Diamler (mercedes) 1980
first use : mercedes Benz s-class (1986)
power train system 
![[Screenshot From 2027-01-01 08-21-19.png|581]]

0ne line for all ECU
but we have
- we need noise immulation
- need speed 
- we need more distance
![[Screenshot From 2027-01-01 08-21-47.png|584]]

CAN Driver ->> CAN controller ->> CAN Transciever (change the volt )
- after that we use twisted pair to immulate the noise 

### problems & how to solve 

- now we have reflections : a fast signal travels along the cable like a wave , at the open end of a cable , the wave bounces back and mixes with the next bits , and if it **Drive the Bus to dominant** ,
#### Solve the reflection and only dominant
- impedance of about 120 aum
- at the end matches 
- so the wave is absorbed and does not bounce
![[Screenshot From 2027-01-01 08-44-22.png]]

#### What is the problems if we don't solve it 
1. short to GND / vbat 
2. missing terminator resistor 
3. swap can-h /can_l
4. Twist of CAN_H /CAN_L

#### The Voltages (high-speed CAN)
**can has two wires CANH , CANL**

| Bus state | Logic bit | CANH  | CANL  | Defference |     |
| --------- | --------- | ----- | ----- | ---------- | --- |
| Recessive | 1         | 2.5 V | 2.5 V | 0V         |     |
| Dominant  | 0         | 3.5 v | 1.5 v | 2 V        |     |
|           |           |       |       |            |     |
1. the receiver decides "dominant " when the difference is above about **0.9 V**   , and " recessive" when it is below about **0.5 V**
2. the bus levels are the same what ever the supply only transceiver's supply can use 5V m 3.3 V to RXD pin safe use 3.3 V![[Screenshot From 2027-01-01 08-55-39.png|556]]