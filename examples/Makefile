# SPDX-License-Identifier: MIT
#
# Builds the examples with a local TeX installation. Run it from this
# directory, or use `make` in the repository root to run it in Docker.

# Engine used by `all`, and engines used by `all-engines`
ENGINE   ?= lualatex
ENGINES  ?= pdflatex xelatex lualatex

TEX       = latexmk
TEXFLAGS  = -quiet -interaction=nonstopmode -file-line-error

# latexmk option selecting each engine
LATEXMK_pdflatex = -pdf
LATEXMK_xelatex  = -xelatex
LATEXMK_lualatex = -lualatex

CFGD      = ../src
BUILDD    = build
OBJD      = $(BUILDD)/$(ENGINE)

export TEXINPUTS := $(CFGD)//:

STYF     := $(wildcard $(CFGD)/*/*.sty)
CLSF      = $(CFGD)/cxdoc/cxdoc.cls

# Files included by the examples (e.g. reqs/REQ-001.tex)
INCF     := $(wildcard */*.tex)

SRCS     := $(wildcard *.tex)
OBJS     := $(SRCS:%.tex=$(OBJD)/%.pdf)

# Log lines that make `check` fail, and box warnings it only reports
WARNINGS  = ^(LaTeX|Package|Class)( [^ ]+)? Warning
BOXES     = ^(Overfull|Underfull) .[hv]box

.PHONY: all all-engines check clean

all: $(OBJS)

$(OBJD)/%.pdf: %.tex $(CLSF) $(STYF) $(INCF)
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
