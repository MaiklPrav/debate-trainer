@echo off
chcp 65001 >nul
echo.
echo  Загрузка тренажёра на GitHub
echo  1) Создайте на github.com пустой репозиторий (без README).
echo  2) Скопируйте его ссылку https://github.com/... и вставьте ниже.
echo.
set /p URL=Ссылка на репозиторий: 
if "%URL%"=="" goto end
git remote remove origin 2>nul
git remote add origin %URL%
git push -u origin main
echo.
echo  Готово. Дальше: Settings -^> Pages -^> Deploy from a branch -^> main / (root)
:end
pause
