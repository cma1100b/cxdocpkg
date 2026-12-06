# SPDX-License-Identifier: MIT
#
# Reference TeX toolchain used to build the examples locally and in CI.
# TL2025-historic is a frozen, full TeX Live 2025; update it once a year.

FROM texlive/texlive:TL2025-historic

# The base image ships without the XeLaTeX format, and it cannot be built at
# run time because the build runs as a non-root user
RUN fmtutil-sys --byfmt xelatex

# The repository is mounted here at run time (see the root Makefile)
WORKDIR /work

CMD ["make", "-C", "examples", "all-engines", "check"]
