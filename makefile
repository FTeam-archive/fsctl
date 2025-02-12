cc ?= ldc2
sudo ?= sudo

all: build

target:
	mkdir -p target

temp:
	mkdir -p temp

pre: temp
	${cc} -c fsctl.d -of=temp/fsctl.o

build: pre target
	${cc} temp/fsctl.o -of=target/fsctl
