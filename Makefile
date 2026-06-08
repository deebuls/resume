filename=resume


pdf:
	mkdir -p html
	# ATS-safe PDF
	pandoc resume.md -t html -o html/resume.html
	weasyprint html/resume.html resume-ats.pdf --stylesheet css/resume-ats.css
	# Professional readable PDF
	# weasyprint html/resume.html resume-pro.pdf --stylesheet css/resume-pro.css
	weasyprint html/resume.html resume-senior.pdf --stylesheet css/resume-senior.css
read:
	evince build/${filename}.pdf &

latex:
	mkdir -p build
	pdflatex --output-directory build ${filename}
	bibtex build/${filename}||true
	pdflatex --output-directory build ${filename}
	pdflatex --output-directory build ${filename}
	mv build/${filename}.pdf .
	rm -rf build
clean:
	rm -f build/${filename}.{ps,pdf,log,aux,out,dvi,bbl,blg}


