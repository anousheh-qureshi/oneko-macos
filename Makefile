TARGET = oneko
SRC = oneko.swift

all: $(TARGET)

$(TARGET): $(SRC)
	swiftc -O $(SRC) -o $(TARGET)

install: $(TARGET)
	mkdir -p /opt/homebrew/bin
	cp $(TARGET) /opt/homebrew/bin/$(TARGET)
	chmod 755 /opt/homebrew/bin/$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all install clean
