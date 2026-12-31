# Session 14: Software frames and layered architecture

Jan 1, 2027 · @Mohamed Zaki

## 1. Software frame (message)

UART, SPI and I2C move raw data between devices. A **software frame** is the format you define on top of them, so the receiver knows what each byte means.

- A UART hardware frame is: Start bit | Data | Stop bit.
- SPI has no start or stop bits; it just shifts data.
- I2C has its own start and stop conditions on the bus.

The example uses two microcontrollers (uC). The Tx of each one connects to the Rx of the other. The first sends commands, and the second drives a motor and LEDs.

| Field | Start scheme | Function | Action | CRC |
| --- | --- | --- | --- | --- |
| Size | 1 byte | 1 byte | 2 bytes | 1 byte |
| Meaning | 0xAA marks the start | 0 = Motor, 1 = LED | Motor: speed. LED: number and state | Error check |

The receiver waits for 0xAA, reads the rest, recalculates the CRC and runs the command only if it matches.

## 2. The frame in C

A `union` lets the same 2 bytes mean a motor speed or an LED command.

```c
typedef struct __attribute__((packed))
{
    u8 scheme;              /* 0xAA */
    u8 func;                /* 0 = Motor, 1 = LED */
    union
    {
        struct { u16 speed; } motor;
        struct { u8 LED_No; u8 state; } led;
    } action;
    u8 CRC;
} frame_t;

u8 Buf[5];
frame_t *frame = (frame_t *)Buf;

frame->scheme = 0xAA;
frame->func = 0;                  /* Motor */
frame->action.motor.speed = 2000;
/* then calculate frame->CRC over the first 4 bytes */
```

**Added to the board version:**

- `packed` matters. Without it the compiler usually adds 1 padding byte, so the struct is 6 bytes and does not fit in `Buf[5]`.
- The cast `(frame_t *)` is needed, and the field path is `action.motor.speed`.
- On a little-endian MCU, 2000 (0x07D0) is sent as D0 then 07. Both sides must agree on this order.

## 3. Project: ignition system

The inputs are read by the system, which controls the outputs. MIL means Malfunction Indicator LED (the board calls this part “Enterprise Arch”).

![Diagram: Two inputs, three outputs (ignition system block diagram)](images/chart-2945a5641d5725dd.png)

+ System (MCU) (highlighted)
+ Ignition button
+ Door reed switch
+ DC motor
+ MIL (warning LED)
+ Buzzer
+ Ignition button — System (MCU)
+ Door reed switch — System (MCU)
+ System (MCU) — DC motor, MIL (warning LED), Buzzer

**Reed switch (door sensor):** two thin metal contacts in a sealed tube. A magnet on the door comes near when the door closes and, in the common normally open type, closes the contacts. So the MCU can tell if the door is open.

The board also sketches a part labelled **DIP**, which looks like a DIP switch: a row of small on/off switches.

## 4. Software architecture

Each layer uses the one below it. This lets you change the hardware or MCU without rewriting the application.

![Diagram: Three layers plus a shared service column (software layers)](images/chart-4213efdcd3c6237d.png)

+ Service
+ APP
+ HAL
  + LED
  + Switch
  + Motor
  + Buzzer
+ MCAL · GPIO · RCC · SysTick · ...

- **APP:** the system logic, for example the ignition behaviour.
- **HAL:** drivers for parts on the board (LED, switch, motor, buzzer).
- **MCAL:** drivers for peripherals inside the MCU (GPIO, RCC, SysTick).
- **Service:** shared code that any layer can use.

## 5. Interfaces between modules

A **provider** offers a function and a **consumer** calls it. GPIO is both: it provides pin functions to the user and consumes bit operations from Bit\_Math.

![Diagram: User uses GPIO, GPIO uses Bit\_Math (provided and consumed interfaces)](images/chart-8bc673d10048667b.png)

*The text below describes the image above and may be incomplete or inexact.*

+ User
+ GPIO
+ Bit\_Math
+ SET\_PIN
+ GET\_PIN
+ SET\_BIT
+ GET\_BIT

## 6. Activity diagram: SET\_PIN

An activity diagram shows the **decisions and steps** inside one function. The pin number is checked before any register is touched.

![Diagram: SET\_PIN checks the pin number first (SET\_PIN activity diagram)](images/chart-cfe772c76e9f5747.png)

*The text below describes the image above and may be incomplete or inexact.*

+ Start
+ Pin valid?
+ Return error
+ SET\_BIT
+ End
+ Pin valid? — Return error: No
+ Pin valid? — SET\_BIT: Yes

## 7. Dynamic (sequence) diagram: SET\_PIN

A sequence diagram shows **who calls whom, in what order**. Time runs from top to bottom.

![Diagram: The call goes down, the result comes back (SET\_PIN sequence diagram)](images/chart-299fa1953d9165de.png)

*The text below describes the image above and may be incomplete or inexact.*

+ Caller · GPIO · Bit\_Math
+ 1\. Set\_Pin(Port, Pin, State)
+ 2\. SET\_BIT
+ 3\. return
+ 4\. ErrorState

If `state` can also be low, the driver needs a `CLR_BIT` path too (not on the board).
