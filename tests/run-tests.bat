@echo off
rem ============================================================
rem  run-tests.bat -- non-regression amFRF
rem  Copie le sty maitre dans tests\ puis compile chaque .tex
rem  avec pdflatex. Sortie 0 si tout compile, 1 sinon.
rem ============================================================
setlocal enabledelayedexpansion
cd /d %~dp0

copy /y "..\amFRF.sty" "amFRF.sty" > nul
if errorlevel 1 (
  echo [FAIL] copie de ..\amFRF.sty
  exit /b 1
)

set FAIL=0
set COUNT=0

for %%f in (test*.tex) do (
  set /a COUNT+=1
  pdflatex -interaction=nonstopmode -halt-on-error "%%f" > "%%~nf.out" 2>&1
  if errorlevel 1 (
    echo [FAIL] %%f
    set FAIL=1
  ) else (
    echo [OK]   %%f
  )
)

echo.
if %FAIL%==1 (
  echo %COUNT% fichiers testes -- ECHECS detectes, voir *.out
  exit /b 1
) else (
  echo %COUNT% fichiers testes -- TOUS LES TESTS PASSENT
  exit /b 0
)
