@echo off
REM Find the first .tex file in the current directory
for %%f in (*.tex) do (
    set "TEXFILE=%%f"
    goto :found
)
:found

REM Remove extension for base name
for %%f in ("%TEXFILE%") do set "BASENAME=%%~nf"



REM Compile with answers hidden (sujet)
powershell -Command "(Get-Content '%TEXFILE%') -replace '\\setboolean{amAnswers}{true}', '\setboolean{amAnswers}{false}' | Set-Content tempfile.tex"
pdflatex -interaction=nonstopmode -shell-escape -enable-write18 -jobname=%BASENAME%_sujet tempfile.tex
makeindex -s C:\Users\antho\AppData\Roaming\MiKTeX\texmf\tex\latex\amPackage\simple.ist -o C.ind C.idx
pdflatex -interaction=nonstopmode -shell-escape -enable-write18 -jobname=%BASENAME%_sujet tempfile.tex
pdflatex -interaction=nonstopmode -shell-escape -enable-write18 -jobname=%BASENAME%_sujet tempfile.tex
pdflatex -interaction=nonstopmode -shell-escape -enable-write18 -jobname=%BASENAME%_sujet tempfile.tex

del tempfile.tex

REM Compile with answers shown (correction)
pdflatex -interaction=nonstopmode -shell-escape -enable-write18 -jobname=%BASENAME%_correction %TEXFILE%
pdflatex -interaction=nonstopmode -shell-escape -enable-write18 -jobname=%BASENAME%_correction %TEXFILE%
pdflatex -interaction=nonstopmode -shell-escape -enable-write18 -jobname=%BASENAME%_correction %TEXFILE%


REM Open both PDFs
start "" "%BASENAME%_sujet.pdf"
start "" "%BASENAME%_correction.pdf"

REM Delete temporary files
del *.log
del *.aux
del *.out
del *.fdb_latexmk
del *.fls
del *.synctex.gz
del %BASENAME%.pdf
del C.idx
del C.ilg
del C.ind
