@echo off
chcp 65001 >nul
echo ========================================
echo   Развертывание на GitHub Pages
echo ========================================
echo.

echo Проверка Git...
git --version
if errorlevel 1 (
    echo.
    echo ОШИБКА: Git не установлен!
    echo Установите Git с https://git-scm.com/download/win
    pause
    exit /b 1
)

echo.
echo Инициализация Git репозитория...
if exist .git (
    echo Git репозиторий уже инициализирован
) else (
    git init
)

echo.
echo Добавление файлов...
git add .

echo.
echo Создание коммита...
git commit -m "Initial commit: Counter app"

echo.
echo ========================================
echo   Следующие шаги:
echo ========================================
echo.
echo 1. Создайте репозиторий на GitHub.com
echo 2. Скопируйте URL вашего репозитория
echo.
echo 3. Выполните команды (замените URL):
echo    git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 4. На GitHub: Settings -^> Pages -^> Source: main branch
echo.
echo ========================================
pause

