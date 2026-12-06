# SPDX-License-Identifier: MIT
#
# Reference TeX toolchain used to build the examples locally and in CI.
# TL2025-historic is a frozen, full TeX Live 2025; update it once a year.

FROM texlive/texlive:TL2025-historic

# The repository is mounted here at run time (see `make docker`)
WORKDIR /work

CMD ["make", "all-engines", "check"]
