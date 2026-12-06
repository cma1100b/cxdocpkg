# SPDX-License-Identifier: MIT

# Engine used to build the examples: pdflatex, xelatex or lualatex
ENGINE   ?= lualatex
ENGINES   = pdflatex xelatex lualatex

TEX       = latexmk
TEXFLAGS  = -quiet -interaction=nonstopmode -file-line-error

# latexmk option selecting each engine
LATEXMK_pdflatex = -pdf
LATEXMK_xelatex  = -xelatex
LATEXMK_lualatex = -lualatex

CFGD      = src
BUILDD    = build
OBJD      = $(BUILDD)/$(ENGINE)
SRCD      = examples

export TEXINPUTS := $(CFGD)//:

STYF      =
CLSF      = $(CFGD)/cxdoc/cxdoc.cls

SRCS     := $(wildcard $(SRCD)/*.tex)
OBJS     := $(SRCS:$(SRCD)/%.tex=$(OBJD)/%.pdf)

# Log lines that make `check` fail, and box warnings it only reports
WARNINGS  = ^(LaTeX|Package|Class)( [^ ]+)? Warning
BOXES     = ^(Overfull|Underfull) .[hv]box

# Docker image with the reference TeX toolchain (see Dockerfile)
DOCKER    = docker
IMAGE     = cxdocpkg

.PHONY: all all-engines check clean docker-image docker

all: $(OBJS)

$(OBJD)/%.pdf: $(SRCD)/%.tex $(CLSF) $(STYF)
	mkdir -p $(dir $@)
	$(TEX) $(LATEXMK_$(ENGINE)) $(TEXFLAGS) -output-directory=$(OBJD) $<

all-engines:
	for e in $(ENGINES); do $(MAKE) ENGINE=$$e all || exit 1; done

# Fail if any log in build/ has warnings; list box warnings for review
check:
	@logs=$$(find $(BUILDD) -name '*.log' 2>/dev/null); \
	if [ -z "$$logs" ]; then \
		echo "check: no logs in $(BUILDD)/, build first" >&2; exit 1; \
	fi; \
	grep -EnH '$(BOXES)' $$logs | sed 's/^/check: box warning: /'; \
	if grep -EnH '$(WARNINGS)' $$logs; then \
		echo "check: warnings found" >&2; exit 1; \
	fi; \
	echo "check: no warnings in" $$logs

clean:
	rm -rf $(BUILDD)

docker-image:
	$(DOCKER) build -t $(IMAGE) .

# Build and check every engine in the container, as the current user so that
# build/ is not owned by root
docker: docker-image
	$(DOCKER) run --rm -v "$(CURDIR)":/work -u "$$(id -u):$$(id -g)" \
		-e HOME=/tmp $(IMAGE)
