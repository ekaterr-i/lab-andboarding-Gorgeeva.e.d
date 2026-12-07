@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

:menu
cls
echo ============================================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo   Вариант 4: Выбор облачной платформы для стартапа
echo ============================================================
echo.
echo   1. Модуль выбора технологий (chapter1)
echo   2. Модуль инспекции кода (chapter2)
echo   3. Модуль сравнительного анализа (chapter3)
echo   4. Запустить все модули последовательно
echo   5. Выход
echo.
set /p choice="Ваш выбор: "

if "%choice%"=="1" call chapter1.bat
if "%choice%"=="2" call chapter2.bat
if "%choice%"=="3" call chapter3.bat
if "%choice%"=="4" goto :run_all
if "%choice%"=="5" goto :eof
goto menu

:run_all
if exist results.log del results.log
echo. > report.txt
echo === ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ === >> report.txt
echo Дата: %DATE% %TIME% >> report.txt
echo. >> report.txt

call chapter1.bat
call chapter2.bat
call chapter3.bat

echo. >> report.txt
echo --- АГРЕГИРОВАННЫЕ РЕЗУЛЬТАТЫ --- >> report.txt
if exist results.log (
    for /f "delims=" %%L in (results.log) do echo %%L >> report.txt
)

cls
echo ============================================================
echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ
echo ============================================================
type report.txt
echo.
echo Отчёт сохранён в report.txt
pause
goto menu
