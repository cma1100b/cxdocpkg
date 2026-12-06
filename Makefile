# SPDX-License-Identifier: MIT
#
# Builds the Docker image with the reference TeX toolchain and runs the
# examples build (examples/Makefile) inside it.

DOCKER   ?= docker
IMAGE    ?= cxdocpkg
ENGINES  ?= pdflatex xelatex lualatex

.PHONY: all image examples clean

all: examples

image:
	$(DOCKER) build -t $(IMAGE) .

# Build and check the examples in the container, as the current user so that
# examples/build/ is not owned by root
examples: image
	$(DOCKER) run --rm -v "$(CURDIR)":/work -u "$$(id -u):$$(id -g)" \
		-e HOME=/tmp $(IMAGE) \
		make -C examples ENGINES="$(ENGINES)" all-engines check

clean:
	$(MAKE) -C examples clean
