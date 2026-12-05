@echo off
chcp 65001 >nul
cd /d "%~dp0"
call :setESC

set MAINFILE=main
set BUILDDIR=build
set flag=%1

if "%flag%"=="" set flag=build

if "%flag%"=="build" (
	call :build
	if ERRORLEVEL 1 (
		echo.
		echo %ESC%[31m编译失败，请检查 %ESC%[7m'%BUILDDIR%\%MAINFILE%.log'%ESC%[0;31m 日志文件%ESC%[0m
		pause
	) else (
		call :clean
		echo %ESC%[32m编译完成！PDF 位于 %BUILDDIR%\%MAINFILE%.pdf%ESC%[0m
		pause
	)
	goto :EOF
)

if "%flag%"=="clean" (
	call :clean
	goto :EOF
)

if "%flag%"=="cleanall" (
	call :cleanall
	goto :EOF
)

if "%flag%"=="wordcount" (
	call :wordcount
	goto :EOF
)

if "%flag%"=="help" (
	goto :help
)

goto :help

:help
	echo %ESC%[36mLaTeX 笔记模板编译工具
	echo 用法:
	echo     Compile.bat [选项]
	echo 可用选项:
	echo   build       编译文档 ^(默认^)，输出 build\main.pdf
	echo   clean       清理中间文件，保留 PDF
	echo   cleanall    清理 build 目录全部内容
	echo   wordcount   字数统计
	echo   help        显示本帮助信息%ESC%[0m
goto :EOF

:build
	echo %ESC%[33m正在编译 . . .%ESC%[0m
	latexmk -xelatex -quiet -file-line-error -halt-on-error -interaction=nonstopmode %MAINFILE% 2>nul
goto :EOF

:clean
	echo %ESC%[33m正在清理中间文件 . . .%ESC%[0m
	latexmk -quiet -c %MAINFILE% 2>nul
goto :EOF

:cleanall
	echo %ESC%[33m正在清理所有文件 . . .%ESC%[0m
	latexmk -quiet -C %MAINFILE% 2>nul
	if exist "%BUILDDIR%\%MAINFILE%.pdf" (
		echo %ESC%[31m请关闭 PDF 文件：%ESC%[7m'%BUILDDIR%\%MAINFILE%.pdf'%ESC%[0;31m%ESC%[0m
		pause
		call :cleanall
	)
goto :EOF

:wordcount
	set found=0
	setlocal enabledelayedexpansion
	for /f "delims=" %%i in ('texcount %MAINFILE%.tex -inc -chinese 2^>nul') do (
		if !found! equ 1 (
			echo %ESC%[33m字数统计	:%ESC%[36m!%%i!%ESC%[0m
			goto :EOF
		)
		echo %%i | findstr "total" > nul && set found=1
	)
goto :EOF

:setESC
for /F "tokens=1,2 delims=#" %%a in ('"prompt #$H#$E# & echo on & for %%b in (1) do rem"') do (
	set ESC=%%b
	exit /B 0
)
exit /B 0
