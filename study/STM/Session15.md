# Session 15 --- LIN Communication and Diagnostics

> **Editing policy:** This README reorganizes the handwritten notes from
> `Session15.pdf` into readable text and clean diagrams. The technical
> values, labels, examples, and relationships are retained as written
> wherever they can be read. Unclear handwriting is marked **\[unclear
> in source\]** rather than silently guessed or corrected. Explanations
> describe what the notes appear to mean; they do not replace the
> original notes.

## Contents

1.  Configuration stages and application structure
2.  LIN overview and automotive network context
3.  LIN versions
4.  LIN physical layer and UART frame
5.  Signal levels and bit interpretation
6.  LIN speed, nodes, and topology
7.  LIN frame structure
8.  Protected Identifier (PID)
9.  LIN Description File (LDF)
10. Signal data and scaling
11. Checksum
12. Master and slave communication
13. Schedule tables
14. Types of frames
15. Diagnostic frames
16. UDS
17. Negative response
18. Reading the diagrams

------------------------------------------------------------------------

## 1. Configuration stages and application structure

### Configuration stages

The first page separates configuration into three stages:

-   **Pre-build configuration** --- associated with `#define`.
-   **Linking-time configuration** --- associated with `struct` and an
    array notation written as `// arr (cfg. C)` \[the exact abbreviation
    is unclear\].
-   **Post-build configuration** --- shown as a configuration object
    being sent from the running application/ECU to a configuration area
    in memory.

The sketch also labels a **Debugger** connected to the running ECU.

### Configuration memory sketch

``` text
Running application / ECU
          |
          | Send configuration
          v
   Configuration in memory
   +----------------------+
   |        CFG           |
   |                      |
   +----------------------+
     0x2000          0x2260
```

The addresses `0x2000` and `0x2260` are copied from the drawing. The
diagram does not specify whether they are inclusive boundaries or the
exact size of the region.

**How to read it:** The notes distinguish when configuration is fixed:
before building, during linking, or after the program has been built.
The post-build sketch suggests that configuration can be transferred to
or stored in a memory region while the ECU is running.

------------------------------------------------------------------------

## 2. LIN overview and automotive network context

**LIN** is expanded in the notes as **Local Interconnect Network**.

The automotive example on page 3 shows a car network with a gateway and
several ECUs. A door-related group contains:

-   Button lock
-   Window motor
-   Mirror control

These devices are connected through local LIN connections and CAN
connections, as drawn. The car/gateway area is also labelled with `CAN`
and `ASIL A`. A separate ECU is crossed out in the sketch.

The page also compares cost:

``` text
CAN
 |
 +---- Cost increases
       |
       +---- Peripheral [cost] increases
       |
       +---- Transceiver [cost] increases
```

The exact intended comparison is not fully written out. The visible
point is that the notes associate CAN with increased peripheral and
transceiver cost.

### LIN physical arrangement (conceptual redraw)

``` text
 Door functions
 +------------------------------+
 | Button lock                  |
 | Window motor                 |
 | Mirror control               |
 +------------------------------+
          |       |       |
         ECU     ECU     ECU
          \       |      /
           ---- LIN ----
                 |
             Car gateway
                 |
                CAN
                 |
          Other vehicle ECUs
```

This is a simplified reading of the page-3 sketch, not a new wiring
specification.

------------------------------------------------------------------------

## 3. LIN versions

The handwritten timeline contains the following entries:

  -----------------------------------------------------------------------
  Year / label in notes               LIN version
  ----------------------------------- -----------------------------------
  1998                                LIN 1.0

  1999                                LIN 1.1

  \[year not clearly shown\]          LIN 1.2

  \[year not clearly shown\]          LIN 1.3

  2004                                LIN 2.0

  2004                                LIN 2.1

  2005                                LIN 2.2

  2006                                ISO 17987 \[written as "ISO 17--"
                                      in the image; final digits are not
                                      fully legible\]
  -----------------------------------------------------------------------

The notes place a check mark beside **LIN 1.3** and group the later
versions with the word **Integrity** and check marks. They also show
`24/48` beneath the ISO entry.

**Important:** The timeline above is a transcription of the handwritten
page, not an independently verified standards history. The exact ISO
number and the meaning of `24/48` should be checked against the original
course material if they are needed for an exam or implementation.

------------------------------------------------------------------------

## 4. LIN physical layer and UART frame

The notes call LIN a **simple-based SCI (UART)** communication method.

### UART-style frame sketch

``` text
+-------+-------------------+--------+
| Start | Data (8-bit)      | Stop   |
+-------+-------------------+--------+
```

The drawing labels the data field as **8-bit Data**.

### LIN transceiver

The transceiver sketch shows:

-   `VBAT` supply
-   `GND`
-   `Tx` input
-   `Rx` output
-   `LIN` bus connection

``` text
             VBAT
               |
        +--------------+
 Tx --->|              |----> LIN bus
 Rx <---| LIN          |
        | Transceiver  |
        +--------------+
               |
              GND
```

The left side of the page shows multiple nodes connected to one LIN
line. The small component symbols and their exact electrical connections
are not fully identifiable from the handwriting.

------------------------------------------------------------------------

## 5. Signal levels and bit interpretation

Two voltage sketches are shown.

### First voltage sketch

The left graph labels:

-   `VBAT`: 10 V
-   One level: 8 V
-   Another level: 2 V
-   `Send` is circled.
-   `1/20` appears beside both level markings.

### Second voltage sketch

The right graph labels:

-   `VBAT`
-   6 V
-   4 V
-   `1/40` near the upper region
-   `40%` near the lower region
-   `1` in the upper region
-   `0` in the lower region
-   `XX` between the two red lines

The notes define the bit labels as:

-   `1` → Recessive bit
-   `0` → Dominant bit

**How to read it:** The diagrams are illustrating voltage regions and
the association between logic values and recessive/dominant bus states.
The exact threshold interpretation is not fully specified in the
handwritten material, so the numeric markings are preserved as labels
rather than turned into a new electrical rule.

------------------------------------------------------------------------

## 6. LIN speed, nodes, and topology

The page lists these characteristics:

-   **Speed:** maximum `20 Kbit`, with `19200` written below it.
-   **Nodes:** up to `16` nodes.
-   **Length:** `< 40 m`.
-   **Topology:** `Single Master / Multi Slave`.

These are the figures as written in the session notes.

``` text
             Single Master
                  |
        +---------+---------+
        |         |         |
      Slave     Slave     Slave
        |         |         |
        +------ LIN bus ----+
```

------------------------------------------------------------------------

## 7. LIN frame structure

The frame drawing divides a LIN frame into a **Header** and **Data**.

### Header fields

The visible labels are:

1.  **Break** --- marked `> 13 bit low`.
2.  **Delimiter** --- labelled `1:4` and `10+` \[the precise annotation
    is unclear\].
3.  **Sync** --- shown with the value `0x55`.
4.  **PID** --- expanded as **Protected ID**.

The header is drawn with a bit pattern above it: `01010101` (the sync
pattern shown in the notes).

### Data fields

The data section is drawn as:

-   `B1`
-   Data bytes up to `8` bytes
-   `B7`
-   `Check Sum`

The drawing indicates a data length of up to 8 bytes, with byte labels
beginning at B1 and ending at B7 in the sketch. The exact byte
indexing/numbering is not completely consistent in the handwritten
picture, so the labels are retained as shown.

### UART timing sketch

The lower drawing labels:

-   Start
-   Data
-   Stop
-   `19200`
-   `19200/2` with `9600` written below

The exact purpose of the division by two is not explained on the page.

------------------------------------------------------------------------

## 8. Protected Identifier (PID)

The notes expand **PID** as **Protected ID**.

The PID drawing includes:

-   Identifier bits
-   Two parity bits, labelled `P1` and `P0`
-   A window-control example written as `0x7`

The sketch shows an 8-bit field with bit positions numbered from 7 down
to 0. The lower portion is labelled `ID`, and the two high-order
positions are labelled `P1` and `P0`.

``` text
Bit:   7   6   5   4   3   2   1   0
       +---+---+---+---+---+---+---+---+
PID:   | P1| P0|       ID (6 bits)     |
       +---+---+---+---+---+---+---+---+
```

The page also contains notes about odd/even bits and a list of reserved
values `60`, `61`, `62`, and `63`. The precise arrows around these
values are not fully clear.

**How to read it:** The PID carries an identifier together with parity
information. The page's diagram is intended to show the identifier and
parity-bit positions; it does not provide a complete parity calculation.

------------------------------------------------------------------------

## 9. LIN Description File (LDF)

The notes expand **LDF** as **LIN Description File**.

The diagram shows a **System** being described by an LDF. The LDF is
then used to:

-   Generate a LIN configuration file.
-   Plan tasks / runnables.
-   Use a LIN scripting language (written near the lower-right arrow).

The page also contains `tx+`, `0x01`, and `0x02` around the LDF block.
Their exact relationship is unclear.

``` text
+------------------+       +------------------+
|      System      | ----> |       LDF        |
+------------------+       +------------------+
                                  |
                    +-------------+-------------+
                    |                           |
                    v                           v
          Generate LIN config file     Plan tasks / runnables
```

The notes also show an identifier layout with `PID`, `P1`, `P0`, and
`ID`, plus reserved values `60–63`.

------------------------------------------------------------------------

## 10. Signal data and scaling

The page gives these data-size notes:

-   **Data** → `8 byte`
-   **Window Ctrl** → `2 byte`, with `0x1` written below it.
-   **Window Status** → `4 byte`, with `0x2` written below it.

A 4-byte status example is divided into fields labelled:

-   Speed
-   Torque
-   PIR \[handwriting may read `PIR`; uncertain\]
-   Voltage

The bit positions visible beneath the sketch include `0`, `3`, `7`, `8`,
and `11`.

### Scaling formula

The handwritten formula is:

``` text
Speed = 0 + (20 × Signal)
```

The annotations identify:

-   `0` as **Offset**
-   `20` as **Factor**
-   `Signal` as the raw signal value

**How to read it:** The notes show a common signal-conversion structure:
a raw signal is multiplied by a factor and then an offset is added. In
this example, the written offset is zero and the factor is 20.

------------------------------------------------------------------------

## 11. Checksum

The checksum page divides checksum into two types:

-   **Classic** --- marked `≤ 1.3`; the calculation uses **Data**.
-   **Enhanced** --- marked `2.0 ≤`; the calculation uses **PID +
    Data**.

The handwritten calculation is:

``` text
Checksum = Data[0]

Checksum += Data[i]

if (Checksum > 0xFF)
    Checksum -= 0xFF
```

The notes also label `0xFF` and show `B3` below the calculation.

### Reading the distinction

-   In the **Classic** method, the data bytes are included.
-   In the **Enhanced** method, the PID is included along with the data
    bytes.

The pseudocode above follows the visible handwritten steps. It is not
expanded into a different checksum algorithm.

------------------------------------------------------------------------

## 12. Master and slave communication

The notes state:

-   **Master** → sends Header.
-   **Slave** → sends Data.

The example contains four ECUs: ECU A, ECU B, ECU C, and ECU D. The
master/slave labels and arrows indicate that a master sends a header and
the addressed or responding slave supplies data.

The ID-to-transmitter/receiver list is written as:

  -----------------------------------------------------------------------
  ID                      Transmitter             Receiver(s) shown
  ----------------------- ----------------------- -----------------------
  `0x00`                  ECU D                   ECU B

  `0x07`                  ECU A                   ECU B, ECU D

  `0x09`                  ECU C                   ECU A, B, D

  `0x10`                  ECU B                   ECU A

  `0x11`                  ECU B                   ECU A, B, D \[the
                                                  receiver annotation is
                                                  written lower on the
                                                  page and is not
                                                  perfectly aligned\]
  -----------------------------------------------------------------------

The table reproduces the visible labels and associations. The page does
not explain whether every listed receiver is a subscriber, listener, or
a separate destination.

------------------------------------------------------------------------

## 13. Schedule tables

The schedule page shows a **Normal Table** with an index, ID, and
slot/delay.

### Normal table

    Index ID         Slot / delay
  ------- -------- --------------
        0 `0x00`            10 ms
        1 `0x07`            20 ms
        2 `0x09`            10 ms
        3 `0x10`           100 ms

The note beside the table says:

1.  Wait 10 ms.
2.  Send Header.

### Event table / debugging

A second table is labelled **Event** and **Debugging**. It shows the
following visible rows:

    Index ID         Slot
  ------- -------- ------
        0 `0x00`   
        1 `0x07`       10
        2 `0x00`       10
        3 `0x09`       10
        4 `0x00`       10
        5 `0x10`       10

The first row's slot is not clearly written. The repeated `0x00` entries
are circled in the original diagram.

**How to read it:** A schedule table determines which frame/header is
sent at each scheduled slot. The event/debugging sketch shows repeated
entries, but the exact runtime behavior is not described in the notes.

------------------------------------------------------------------------

## 14. Types of frames

The notes list three frame types:

### 14.1 Unconditional frame

Written as **Unconditional Frame**. No further explanation is included
on this page.

### 14.2 Event frame

The notes associate event frames with:

-   Collision risk increasing.
-   The master must resolve the collision.
-   Rarely used in automotive applications.

### 14.3 Sporadic frame

The notes show this sequence:

1.  Pause table running.
2.  Send Header / Frame ID.
3.  Continue table again.

The notes also state:

-   Not used in production.
-   Used only in testing.

These statements are preserved as written in the session. The page does
not give additional rules or examples.

------------------------------------------------------------------------

## 15. Diagnostic frames

The diagnostic-frame page labels **Classic Check Sum** and shows two
diagnostic IDs:

    Decimal ID   Hex ID Role written in notes
  ------------ -------- -----------------------
            60   `0x3C` Master Request
            61   `0x3D` Slave Response

The page also includes:

-   `NAD` --- Node Address.
-   `PCI` --- Protocol Control Information.
-   `B2` is circled and marked as **First**.
-   A frame-type sketch with labels `Single Frame`, `First Frame`, and
    `Consecutive Frame`.
-   A `B1` field with `LEN` and a note `First signal`.
-   A `B2` field labelled `LENGTH`.

The exact bit-level layout in the lower-right sketches is difficult to
read, so the labels are retained without inferring missing field
boundaries.

### Diagnostic frame layout (labels only)

``` text
+---------+---------+------------------+
|   NAD   |   PCI   |       Data       |
+---------+---------+------------------+
```

The page's small sketches further distinguish single, first, and
consecutive frames.

------------------------------------------------------------------------

## 16. UDS --- Unified Diagnostic Service

The last two pages introduce **UDS (Unified Diagnostic Service)**.

The message layout shown is:

``` text
+---------+---------+---------+
|   NAD   |   PCI   |   SID   |
+---------+---------+---------+
```

The `SID` field is labelled **Service ID**.

The notes list these service-related items:

-   Session Control --- `0x10`
    -   Default session
    -   Diagnostic session
-   Security access
-   Write Data by ID --- `0x2E`
-   Read Data by ID --- `0x22`
-   Reset
-   Defects \[the handwritten word may refer to a diagnostic function;
    exact wording is unclear\]

The page also shows `0x27` beside Security Access, with sub-values `01`
and `02`. A note says `Seed (4 byte)` and shows a key-related expression
using `B1`, `B2`, and `B3`.

**How to read it:** The service identifier (SID) indicates which
diagnostic service is being requested. The notes list session control,
security access, reading/writing data by identifier, and reset as
examples.

------------------------------------------------------------------------

## 17. Negative response

The final page repeats:

-   `0x3C` → Master Request
-   `0x3D` → Slave Response

The negative-response layout is drawn with:

``` text
+---------+---------+--------+---------+
|   NAD   |   PCI   | Status |   NRC   |
+---------+---------+--------+---------+
```

The labels and values shown include:

-   **Positive SID** → `0x40 + SID`
-   **Negative** → `0x7F`
-   **NRC** --- Reason (NRC)
-   `0x78` → Pending

**How to read it:** The notes distinguish a positive response from a
negative response. They show `0x7F` for the negative-response marker and
`0x78` as a pending reason code.

------------------------------------------------------------------------

## 18. Reading the diagrams

Use these conventions when comparing this README with the original
handwritten pages:

-   **Arrows** indicate a direction, signal flow, or relationship.
-   **Boxes** represent software blocks, ECUs, fields, or devices
    depending on the page.
-   **Red and yellow handwriting** is retained as emphasis where it
    affects the meaning.
-   **Hexadecimal values** are written with the `0x` prefix, for example
    `0x3C`.
-   **\[unclear in source\]** means the handwriting or arrow
    relationship cannot be read confidently.
-   Diagram redraws are intended to make the layout easier to follow.
    They are not replacement wiring diagrams or protocol specifications.

## Original-page guide

    Original PDF page Main subject
  ------------------- ----------------------------------------------------------
                    1 Configuration stages and post-build configuration memory
                    2 Application, HSerial, UART, and SPI sketch
                    3 LIN and automotive network example
                    4 LIN version timeline
                    5 UART-style frame and LIN transceiver
                    6 Voltage levels and recessive/dominant bits
                    7 Speed, node count, and network length
                    8 LIN header and data frame
                    9 PID and LDF
                   10 Data size, window control/status, and scaling
                   11 Classic and enhanced checksum
                   12 Master/slave and ECU communication
                   13 Schedule tables
                   14 Unconditional, event, and sporadic frames
                   15 Diagnostic frames
                   16 UDS service identifiers and services
                   17 Positive/negative response and NRC

------------------------------------------------------------------------

## Notes requiring confirmation from the original instructor/material

The following details are not fully legible or explained in the
handwritten source:

1.  The exact linking-time array/configuration annotation on page 1.
2.  The precise meaning of the small labels under the HSerial/UART/SPI
    sketch on page 2.
3.  The final digits of the ISO standard written on page 4, and the
    meaning of `24/48`.
4.  Some voltage-threshold annotations on page 6.
5.  The delimiter annotation and byte numbering in the frame sketch on
    page 8.
6.  The exact reserved-ID arrows and parity notes on page 9.
7.  The meaning of `tx+`, `0x01`, and `0x02` around the LDF on page 9.
8.  The field label that appears to read `PIR` on page 10.
9.  The purpose of `19200/2 = 9600` on page 8.
10. The exact receiver meaning of the ECU list on page 12.
11. The missing/unclear slot value in the first row of the
    event/debugging table on page 13.
12. The exact field boundaries in the diagnostic-frame sketches on page
    15.
13. The final service label that appears to read "Defects" on page 16.

These are deliberately left open so the cleaned notes do not introduce
information that was not present in the source.
