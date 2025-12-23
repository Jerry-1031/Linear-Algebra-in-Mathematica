#!/bin/bash
rm -f *.tex *.log *.pdf
pandoc 'Mathematica中的高等数学和线性代数.md' -o 'Mathematica中的高等数学和线性代数.tex' --template=eisvogel.latex --syntax-highlighting=idiomatic
xelatex -interaction=nonstopmode 'Mathematica中的高等数学和线性代数.tex'
xelatex -interaction=nonstopmode 'Mathematica中的高等数学和线性代数.tex'
xelatex -interaction=nonstopmode 'Mathematica中的高等数学和线性代数.tex'
rm -f *.log