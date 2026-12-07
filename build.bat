@echo off
setlocal
pushd "%~dp0" || exit /b 1
if /i "%~1"=="clean" goto clean
if "%~1"=="" goto build
if /i "%~1"=="build" goto build
echo Usage: build.bat [build^|clean]
popd
exit /b 2

:build
if not exist "Tmp\Tex" mkdir "Tmp\Tex" || goto failed
latexmk -xelatex -outdir=Tmp -interaction=nonstopmode -halt-on-error -file-line-error Thesis.tex || goto failed
copy /y "Tmp\Thesis.pdf" Thesis.pdf >nul || goto failed
goto done

:clean
if not exist "Tmp\" goto done
latexmk -C -outdir=Tmp Thesis.tex || goto failed
for /r "Tmp" %%F in (*.aux Thesis.bbl Thesis.thm) do if exist "%%F" del /q "%%F" || goto failed

:done
popd
exit /b 0

:failed
popd
exit /b 1
