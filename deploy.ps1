# Скрипт для развертывания на GitHub Pages
# Замените YOUR_USERNAME и REPO_NAME на ваши данные

Write-Host "=== Развертывание на GitHub Pages ===" -ForegroundColor Green
Write-Host ""

# Проверка Git
Write-Host "Проверка Git..." -ForegroundColor Yellow
try {
    $gitVersion = git --version
    Write-Host "Git найден: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ОШИБКА: Git не установлен!" -ForegroundColor Red
    Write-Host "Установите Git с https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Инициализация Git репозитория..." -ForegroundColor Yellow

# Инициализация
if (Test-Path .git) {
    Write-Host "Git репозиторий уже инициализирован" -ForegroundColor Yellow
} else {
    git init
    Write-Host "Git репозиторий инициализирован" -ForegroundColor Green
}

Write-Host ""
Write-Host "Добавление файлов..." -ForegroundColor Yellow
git add .

Write-Host ""
Write-Host "Создание коммита..." -ForegroundColor Yellow
git commit -m "Initial commit: Counter app"

Write-Host ""
Write-Host "=== Следующие шаги ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Создайте репозиторий на GitHub.com" -ForegroundColor White
Write-Host "2. Скопируйте URL вашего репозитория (например: https://github.com/YOUR_USERNAME/REPO_NAME.git)" -ForegroundColor White
Write-Host ""
Write-Host "3. Выполните следующие команды (замените URL на ваш):" -ForegroundColor White
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git" -ForegroundColor Yellow
Write-Host "   git branch -M main" -ForegroundColor Yellow
Write-Host "   git push -u origin main" -ForegroundColor Yellow
Write-Host ""
Write-Host "4. На GitHub: Settings -> Pages -> Source: main branch, / (root) -> Save" -ForegroundColor White
Write-Host ""
Write-Host "Готово! Ваше приложение будет доступно через 1-2 минуты." -ForegroundColor Green

