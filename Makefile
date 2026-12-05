# Copyright (C) 2024 Sebastiano-Florin Bonta
#
# This file is part of BontaOS.
#
# BontaOS is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# BontaOS is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with BontaOS.  If not, see <https://www.gnu.org/licenses/>.

.POSIX:
.PHONY: build clean

INCLUDE_DIRS = -Isources/write_image \
			   -Isources/guid_provider \
			   -Isources/fat32_system_format

SOURCES = sources/main.c \
	      sources/write_image/write_image.c \
		  sources/guid_provider/guid_provider.c \
		  sources/fat32_system_format/fat32_system_format.c

OBJS = $(SOURCES:.c=.o)
DEPENDENCIES = $(SOURCES:.c=.d)

BUILD_TARGET = image_creator

CC = clang

LDFLAGS = 

CFLAGS = \
	-std=c17 \
	-Wall \
	-Wextra \
	-Wpedantic

build: $(BUILD_TARGET)

$(BUILD_TARGET): $(OBJS)
	$(CC) $(LDFLAGS) -o $@ $(OBJS)
	rm -rf build
	mkdir build
	mv $(BUILD_TARGET) build/$(BUILD_TARGET)

%.o: %.c
	$(CC) $(CFLAGS) $(INCLUDE_DIRS) -c $< -o $@

-include $(DEPENDS)

clean:
	rm -rf build $(BUILD_TARGET) $(OBJS) $(DEPENDENCIES)
