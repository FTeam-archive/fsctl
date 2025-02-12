cc ?= ldc2
sudo ?= sudo

all: build

target:
	mkdir -p target

temp:
	mkdir -p temp

pre: temp
	${cc} -c fsctl.d -of=temp/fsctl.o
	${cc} -c include/fsctllib.d -of=temp/fsctllib.o


build: pre target
	${cc} -of=target/fsctl temp/fsctl.o temp/fsctllib.o 
