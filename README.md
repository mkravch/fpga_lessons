
# Description

This repo about FPGA lessons from stratch, folks. I want to do useful guides, case there are many theoretical examples in the world, but they are isolated and have little application in reality. Practice goes hand in hand with theory, without creating a huge gap, as is the case in modern education. So, the first few lessons are about how to set up programs, the work board, and how to set up a work environment, and then there will be lessons on how to set up popular interfaces, which is how the FPGA will communicate with the outside world, as the FPGA itself is useless without other devices. Only after that, you can start learning specific topics such as DSP, video processing, hashing, processor design, AI implementation, robotics, and many others.

Each lesson has youtube video and each lesson has own readme.md guide in subfolder.

Below are short describtions off all topics.

# Lesson 0 

	Board : Any

	Lesson 0 is about installing Vivado different versions on Windows/Linux OS

	Video - https://www.youtube.com/watch?v=c-w6JHhvT_E

# Lesson 1

	Board : Control Board Antminer 

	FPGA programming area quite specific and the entry threshold is high compared to classical
	 programming. This is due to the fact that this area is at the intersection of physical 
	 hardware, digital electronics, and high-level abstractions. Consequently, one of the first 
	 barriers is the lack of a physical board. To begin with, I suggest using a cheap debugging 
	 tool to simply try it out, and if you find it useful, you can purchase something more 
	 expensive and functional. For start I recommend Antminer Control Board with Zynq-7000.


	Lesson 1 is about how to set cheap board for developing on FPGA

	Video - https://www.youtube.com/watch?v=_BlgPa7JwUw

# Lesson 2

	Board : Control Board Antminer / Any another Zynq: easy to portate

	In this lesson we light led

	Video - https://www.youtube.com/watch?v=kmgEAEYH8BU

# Lesson 3

	Board : Control Board Antminer / Any another Zynq: easy to portate

	In this lesson we use freq from processing system to light led

	Video - https://www.youtube.com/watch?v=iaMg_9tBt9Y

# Lesson 4
	
	Board : Control Board Antminer / Any another Zynq: easy to portate

	In this lesson we use an important core VIO

	Video - https://www.youtube.com/watch?v=ANOYlPppNCE

# Lesson 5
	
	Board : Control Board Antminer / Any another Zynq: easy to portate

	UART is the most popular hardware interface and it pretty much easy. So in this lesson we 
	implement uart controller to project

	Video - https://www.youtube.com/watch?v=eDEIS3RBvag&t=417s

# Lesson 6

	Board : Control Board Antminer / Any another Zynq: easy to portate

	In this lesson we use an another important debug core ILA

	Video - https://www.youtube.com/watch?v=3xfJt2lpE58&t=26s

# Lesson 7

	Board : Dont need

	Simulation is the one of the base things in hardware design. The point is to test your code 
	without bitstream.

	Video - https://www.youtube.com/watch?v=51ZHFiyqV3Y

# Lesson 8 

	Board : Control Board Antminer / Any another Zynq: easy to portate

	Next usual way to transfer data after uart is ethernet. In this lesson we set nessesary 
	settings in PS, and make project in soft with lwip

	Video - https://www.youtube.com/watch?v=vWnD2-_6i9g

# Lesson 9

	Board : Control Board Antminer / Any another Zynq: easy to portate

	In some cases its possible to make all develop stages without jtag

	Video - https://www.youtube.com/watch?v=n_23TtAFYxQ

# Lesson 10

	Board : Control Board Antminer / Any another Zynq: easy to portate

	First complex lesson is about to configure Linux on zynq. No petalinux, only all controlled 
	parts of the system

	Video - https://www.youtube.com/watch?v=K5dUSImnROY

# Lesson 11

	Board : Control Board Antminer / Any another Zynq: easy to portate

	In this lesson we make a bridge between PL and PS part of zynq.

	Video - https://www.youtube.com/watch?v=jj6NJ2_P71k

# Lesson 12

	Board : Control Board Antminer / Any another Zynq: easy to portate

	Another popular interface - I2C. In this lesson, we will develop all logic from stratch.

	Video - https://www.youtube.com/watch?v=3vJLnfKYzmY

# Lesson 13

	Board : Control Board Antminer / Any another Zynq: easy to portate

	It is possible to make develop process more cheap. In this lesson I will show how to create 
	programmator from rasberry pico

	Video - https://www.youtube.com/watch?v=ule4ySkU4RU


# Lesson 14

	Board : Control Board Antminer / Any another Zynq: easy to portate

	In this lesson we will create speed test on rtl and soft based on calc hash. This is rtl 
	lesson, so i will comment all that i doing

	Video - https://www.youtube.com/watch?v=hdKe626AYe8

# Lesson 15 

	Board : dont need

	This is theoretical lesson about what we exactly doing when writing code in rtl

	Video - https://www.youtube.com/watch?v=yCCR4zp58Ck

# Lesson 16

	Board : Control Board Antminer / Any another Zynq: easy to portate

	This lesson is a good example of integrating different technologes, the design starts from 
	python server, then data goes to rtl.

	Video - https://www.youtube.com/watch?v=f99MwgW2vWc

# Lesson 17

	Board : Control Board Antminer / Any another Zynq: easy to portate

	This lesson about is how to use the flash memory. Its important case the final device doesnt 
	start from jtag, its starts from flash.

	Video - https://www.youtube.com/watch?v=RbmFqLcfUwI

# Lesson 18 

	Board : dont need

	Its another important part of workflow to easy make a project. And in Windows OS there is no 
	make utility. In this lesson we will fix it

	Video - https://www.youtube.com/watch?v=CwynZ5ZBHjs

# Lesson 19

	Board : Hello FPGA /  Control Board Antminer with extend board with USB and HDMI / Any another 
	Zynq: easy to portate

	USB is not popular interface in fpga, but its useful for embedded systems on zynq

	Video - https://www.youtube.com/watch?v=1W_Dqqt4XW0

# Lesson 20

	Board : Hello FPGA /  Control Board Antminer with extend board with USB and HDMI / Any another 
	Zynq: easy to portate

	Another embedded lesson. I could not find any information how to config usb wi-fi adapter on 
	zynq, so i published this method 

	Video - https://www.youtube.com/watch?v=6Q63CBiXzWE

# Lesson 21

	Board : Hello FPGA /  any Zynq with EMIO ethernet

	This lesson is about how to set EMIO ethernet, and side effect is to see input/output packets

	Video - https://www.youtube.com/watch?v=L8f8flYD7hs&pp=0gcJCTkLAYcqIYzv

# Lesson 22 

	Board : Hello FPGA /  any Zynq with HDMI

	I could not find any information how to config HDMI desktop linux on zynq. So, in this lesson 
	i will show how to do this
