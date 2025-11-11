@ECHO off
SETLOCAL ENABLEDELAYEDEXPANSION

SET "BatchSize=1"
SET "Pattern=*.sql"

ECHO Finding files...
SET "TempFileList=%temp%\files_list.txt"
del "%TempFileList%" 2>nul
FOR /r %%F IN (%Pattern%) DO ECHO %%F>>"%TempFileList%"

SET /a Total=0
FOR /f %%A IN ('type "%TempFileList%" ^| fINd /c /v ""') DO SET /a Total=%%A
ECHO Found %Total% files.

SET /a i=0
FOR /f "usebackq delims=" %%F IN (%TempFileList%) DO (
	SET /a i+=1	
	CALL :Progress-bar !i! !Total!
	CALL :Process-file
)

DEL "%TempFileList%" >nul 2>&1
ENDLOCAL
EXIT /b

:Progress-bar 
SETLOCAL ENABLEDELAYEDEXPANSION

SET "Current=%1"
SET "Total=%2"
SET "BarChar=|"
SET "EmptyChar= "
SET /a BarLength=50

if !Total! LEQ 0 (
    ECHO No files found!!
    endlocal & exit /b
)

SET /a PercentDone=(100*!Current!)/!Total!
SET /a NumBars=(PercentDone*BarLength)/100

SET "Bar=["
FOR /l %%I IN (1,1,!NumBars!) DO SET "Bar=!Bar!!BarChar!"
FOR /l %%J IN (!NumBars!,1,!BarLength!) DO if %%J LSS !BarLength! SET "Bar=!Bar!!EmptyChar!"
SET "Bar=!Bar!]"

<nul SET /p "=!Bar! !Current! / !Total! (!PercentDone!%%)"
ECHO.

ENDLOCAL 
EXIT /b

:Process-file
SETLOCAL
TIMEOUT /nobreak /t 1 >nul
ENDLOCAL
EXIT /b