#!/bin/bash

# Create temp dir
mkdir temp
cp ../*.md temp/.
cp -rp ../images temp/.
cp style.css temp/.
# Replace [!NOTE] blocks
sed -i '/>\[!NOTE\]/{N;s/>\[!NOTE\]\n>/> **Nota** /;}' temp/*.md 
cd temp
pandoc --pdf-engine=weasyprint Home.md Topònims.md Recursos-Cartogràfics.md Utilitats.md Tesaures.md Gestió-Usuaris.md -o wiki.html --standalone --css=style.css --toc --toc-depth=3
weasyprint wiki.html wiki.pdf
cp wiki.pdf ../.
cd ..
rm -rf temp