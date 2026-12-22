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

COMPILER ?= llvm

include toolchain/$(COMPILER).mk

INCLUDE_DIRS = -Isources/write_image \
			   -Isources/guid_provider \
			   -Isources/fat32_system_format

SOURCES = sources/main.c \
	      sources/write_image/write_image.c \
		  sources/guid_provider/guid_provider.c \
		  sources/fat32_system_format/fat32_system_format.c

OUTPUT_DIRECTORY = out/$(COMPILER)

OBJECTS = $(patsubst %.c,$(OUTPUT_DIRECTORY)/%.o,$(subst ../,shared/,$(SOURCES)))
DEPENDENCIES = $(OBJECTS:.o=.d)

BUILD_TARGET = image_creator
LINK_TARGET = $(OUTPUT_DIRECTORY)/$(BUILD_TARGET)

build: $(LINK_TARGET)
	mkdir -p build
	cp $(LINK_TARGET) build/$(BUILD_TARGET)

$(LINK_TARGET): $(OBJECTS)
	$(LD) $(LDFLAGS) -o $@ $(OBJECTS)

$(OBJECTS): toolchain/$(COMPILER).mk

$(OUTPUT_DIRECTORY)/%.o: %.c
	mkdir -p $(@D)
	$(CC) $(CFLAGS) $(INCLUDE_DIRS) -c $< -o $@

-include $(DEPENDENCIES)

clean:
	rm -rf build out
