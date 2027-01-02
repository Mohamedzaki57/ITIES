


## Linux : 
 **a free open-source kernel that manages the hardware , with tools and applications ,it forms a distribution such as Ubuntu**

### 1. What is the linux , how it work (os)

 1. **(OS) operating system** : this layer between programs and the hardware , the programs never act with hardware directly , **OS** share it fairly and safely.

     You  →  Shell / Apps  →  C library  →  KERNEL  →  Hardware
             (user space)         (glibc)     (kernel space)
             


Applications, systemd, libraries     (user mode)
         |
        ↓ system calls
Kernel                             (kernel mode)
        ↓
Hardware: CPU, MMU, RAM, devices


- User mode : restricted ; programs can't access the hardware freely .
- systemd : the first user process (PID 1) on most distributions , it start and manages services.
- Kernel mode : full privileges : handles processes , memory , files and drivers 
-  Hardware : the physical parts. Devices notify the kernel using interrupts .
- MMU (Memory Management Unit ): hardware that translate virtual addresses to physical ones and protects each process's memory , The kernel sets up its page tables.
- Syscall : a program's request to the kernel , such as `open` , `read` , `write` or fork . the CPU switches to kernel mofe , then returns 


**IPC**: how processes communicate

| Method          | Idea                                | Note                                  |
| --------------- | ----------------------------------- | ------------------------------------- |
| Shared memory   | processes use the same memory area  | very fast , but needs synchromization |
| Sockets         | Two-way communication               | Same machine or over a network        |
| Message passing | Processes send and receive messages | Queues, D-bus                         |

**process** : in  final the process is a program that is running ,  program is a file on disk , the process program loaded into memory and execute

now we have alot of processes , **The first  user process (systemd) , first** ***fork*** it's start and *manages* the *services* , if i want to `exec` i replace program that running

**SOC: system on ship** 


![HOW WORK|379](../CPU.png)this is how the cpu connect with the programs and make what we need

### 2. **Linux** : is only the kernel (do six jobs)
         1. Processes management 
         2. memory management
         3.  Filesystem
         4. Device drivers 
         5. Networking
         6. Security (user,permissions, isolation)
    when program needs something make a systemcall to ask kernel 
     
- the **`Linux`** change  the hardware not just **`bare metal`** now this have all properties that make it a **Computer Machine** 
- but how we interact with this machine 
  1. **CLI** : command line interface type text commands `more power` full all properies  u can work with it ; restricted by some permissions.
  2. **GUI** : you click icons , more easy.
- why Linux : ***open source***

#### 1. Closed source vs open source
- closed : have only the compiled binary , u can't see or change the code 
- open source : the source code is available to read , modify and share
##### BSD VS GPL

- Berkeley software distribution : is  a Unix family license is permissive : you do almost things , even put the code in a closed product 
- General public license , gives four freedoms : use , study , modify , and share the special rule is **copyleft** is modify version u must release it under GPL

#### 2. how Linux start

- in Bell Labs **Unix** created by ken Thompson , in C (AT & T) licenses (1969)
   - on 886 chip they make the first kernel 
- Berkeley universities improves it and give it **BSD** licenses 
- becomes commercial and closed source 
- Richard Stallman start GNU , build **free Unix-like operating system** **`GNU's Not Unix`** provides many tools 
   - GCC : compiler
   - Bash
   - glibc
   - coreutils : `ls` , `cp`,`cat`
   - GDB : debugger
   - **GNU C Library** : by roland Mcgrath   , standard for GNU Project 
- **MINIX** : is a small Unix-like operating system created to teach how os work , separate project with GNU (1987)
- **Linus Torvalds** : using MINIX os he make own kernel  **Linux** (1991)
- then he used GNU tools and improve his kernel (g libc) (1992)

#### 3. C standard & POSIX

![Architecture|497](ArchiGNULinux.png)

if i want to make c programs that will call some system calls to the kernel through using POSIX that have specific structure functions.
##### 1. POSIX (Portable Operating System Interface)
is an **IEEE Standard** :interfaces a Unix-like system :functions such as `open`, `read` , `fork` , the shell basic commands ~~not an operating system~~ 
-  **API** : system cals and library functions 
-  **shell**:  behavior and standard Utilities (`ls`,`grep`,...)
any code write with **POSIX** is easier to move between **Unix-like systems**:(compiles on Linux , BSD , macOS )  with few changes or no change 
![POSIXFUNCEXMP|554](../Files/images/posix.png)

##### 2. C standard : (glibc)in Linux
- Generic accross multiple OS (POSIX, win) is wrapper for POSIX 
- gives functions every c program need (`printf`,`scanf`, `malloc`, `fopen`) on Linux the main implementation is **glibc** (GNU C library) 

printf("hi")  →  glibc formats text  →  write() syscall  →  kernel  →  terminal

- **friendly wrappers around system calls** ,program call printf  glibc asks kernel with `write()` 


#### 4. Binary utilities 
"Utilities " are small programs , each doing one job (Unix philosophy : do one thing well and combine them) , user iteraction command with the kernel
- **coreutils** : `ls cp mv rm cat echo mkdir ...`
- **binutils** : tools for compiled program 
- **util-linux** : `mount` , `fdisk` ,..
They live in `/bin` ,`/usr/bin` , `/sbin`


## Root filesystem 

windows has `C:` , `D:` , Linux has one single tree starting at `/` called root 
software communicate between **kernel <--> storage** 

![Root filesystemTree|553](rootfilesystem.png)

| **Directory** | **Purpose**                                                                         |
| ------------- | ----------------------------------------------------------------------------------- |
| `/`           | root :top of every thing                                                            |
| `/bin`        | **binutilities** binaries : programs u can run ,on modern soft link for `/usr/bin`  |
| `/usr/bin`    | have the main programs `ls`,`cat`,`cp`,`mv`...                                      |
| /sbin         | **binutilities ,System-administration commands** , soft link for `/usr/bin`         |
| `/usr/sbin`   | `reboot`,`fdisk`,`ip`                                                               |
| `/lib`        | Shared libraries (`.so` files) needed by `/bin` , `/sbin` , and have kernel modules |
| `/usr`        | ***Unix System Resources*** , most installed programs and data                      |
| `/etc`        | **Configuration files**  : `passwd` , `group`,...                                   |
| `/home`       | **personal** folder of normal users                                                 |
| `/root`       | Home folder of the root user                                                        |
| `/boot`       | Kernel image (`vmlinuz`) , bootloader                                               |
| `/mnt`        | Manually mounting temporary filesystems                                             |
| `/media`      | Where USB drives and CDs are auto-mounted                                           |
| `/dev`        | **Devices files** (`/dev/sda` disk, `/dev/null` black hole , `/dev/tty` terminal)   |
| /sys          | Virtual files kernel's view of devices and drivers                                  |
| `/proc`       | Virtual files showing processes and kernel info (`/proc/cpuinfo` ,`/proc/1234/`)    |
- `/dev` , `/sys` , `/proc` are not on ~~disk~~ , the kernal create then in RAM