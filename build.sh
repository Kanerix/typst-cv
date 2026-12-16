#!/bin/sh
set -eu

typst compile --ignore-system-fonts --font-path fonts --input variant=modern src/cv.typ cv.pdf
typst compile --ignore-system-fonts --font-path fonts --input variant=modern src/cv.typ cv.svg
typst compile --ignore-system-fonts --font-path fonts --input variant=traditional src/cv.typ cv-traditional.pdf
typst compile --ignore-system-fonts --font-path fonts --input variant=traditional src/cv.typ cv-traditional.svg
