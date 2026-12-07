@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

echo ============================================================
echo   МОДУЛЬ 3. СРАВНИТЕЛЬНЫЙ АНАЛИЗ (метод WSM)
echo   Альтернативы: Yandex Cloud / Selectel / Timeweb Cloud
echo ============================================================
echo.
echo Назначьте веса критериям (сумма должна быть 100):
set /p w1="Вес 1 (Стоимость владения): "
set /p w2="Вес 2 (Масштабируемость): "
set /p w3="Вес 3 (Зрелость экосистемы): "

set /a total_weight=w1+w2+w3
if %total_weight% neq 100 (
    echo Ошибка: сумма весов = %total_weight%, должна быть 100!
    pause
    endlocal
    exit /b 1
)

echo.
echo Оцените альтернативы по шкале 1-5:
echo --- Yandex Cloud ---
set /p y_1="Yandex Cloud, стоимость (1-5, 5=дешево): "
set /p y_2="Yandex Cloud, масштабируемость: "
set /p y_3="Yandex Cloud, зрелость экосистемы: "
echo --- Selectel ---
set /p s_1="Selectel, стоимость: "
set /p s_2="Selectel, масштабируемость: "
set /p s_3="Selectel, зрелость экосистемы: "
echo --- Timeweb Cloud ---
set /p t_1="Timeweb Cloud, стоимость: "
set /p t_2="Timeweb Cloud, масштабируемость: "
set /p t_3="Timeweb Cloud, зрелость экосистемы: "

set /a score_y=y_1*w1+y_2*w2+y_3*w3
set /a score_s=s_1*w1+s_2*w2+s_3*w3
set /a score_t=t_1*w1+t_2*w2+t_3*w3

echo.
echo ============================================================
echo   МАТРИЦА РЕШЕНИЙ
echo ============================================================
echo Критерий            ^| Вес ^| Yandex ^| Selectel ^| Timeweb
echo --------------------^|-----^|--------^|----------^|---------
echo Стоимость           ^| %w1%  ^| %y_1%     ^| %s_1%      ^| %t_1%
echo Масштабируемость    ^| %w2%  ^| %y_2%     ^| %s_2%      ^| %t_2%
echo Зрелость экосистемы ^| %w3%  ^| %y_3%     ^| %s_3%      ^| %t_3%
echo --------------------^|-----^|--------^|----------^|---------
echo ИТОГО               ^|     ^| %score_y%    ^| %score_s%     ^| %score_t%
echo.

if %score_y% gtr %score_s% if %score_y% gtr %score_t% (
    set "winner=Yandex Cloud"
    goto :done3
) else if %score_s% gtr %score_t% (
    set "winner=Selectel"
    goto :done3
) else (
    set "winner=Timeweb Cloud"
    goto :done3
)

:done3
echo Победитель: %winner%
echo >> results.log WSM_WINNER=%winner% (Y=%score_y%, S=%score_s%, T=%score_t%)
echo.
pause
endlocal
