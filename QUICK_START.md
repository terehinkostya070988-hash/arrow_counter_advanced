# Быстрый старт - Развертывание на GitHub Pages

## Вариант 1: Автоматический (рекомендуется)

1. **Откройте PowerShell в папке Arrow**
   - Нажмите `Shift + Правый клик` на папке `Arrow`
   - Выберите "Открыть окно PowerShell здесь"

2. **Запустите скрипт:**
   ```powershell
   .\deploy.ps1
   ```

3. **Следуйте инструкциям на экране**

## Вариант 2: Ручной

### Шаг 1: Создайте репозиторий на GitHub

1. Перейдите на [GitHub.com](https://github.com) и войдите
2. Нажмите **"+"** → **"New repository"**
3. Заполните:
   - **Repository name**: `arrow-counter` (или любое другое)
   - Выберите **Public**
   - НЕ ставьте галочки на README, .gitignore, license
4. Нажмите **"Create repository"**

### Шаг 2: Выполните команды в PowerShell

Откройте PowerShell в папке `Arrow` и выполните:

```powershell
# 1. Инициализация Git
git init

# 2. Добавление всех файлов
git add .

# 3. Создание первого коммита
git commit -m "Initial commit: Counter app"

# 4. Добавление удаленного репозитория
# ЗАМЕНИТЕ YOUR_USERNAME и REPO_NAME на ваши данные!
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# 5. Переименование ветки
git branch -M main

# 6. Загрузка на GitHub
git push -u origin main
```

**Важно:** Замените в команде `git remote add origin`:
- `YOUR_USERNAME` - ваш GitHub username
- `REPO_NAME` - название вашего репозитория

### Шаг 3: Настройка GitHub Pages

1. Перейдите в ваш репозиторий на GitHub
2. Нажмите **Settings** (вверху справа)
3. В левом меню найдите **Pages**
4. В разделе **Source**:
   - Выберите **Branch: main**
   - Выберите **Folder: / (root)**
5. Нажмите **Save**

### Шаг 4: Готово!

Через 1-2 минуты ваше приложение будет доступно по адресу:

```
https://YOUR_USERNAME.github.io/REPO_NAME/
```

или

```
https://YOUR_USERNAME.github.io/REPO_NAME/arrow_counter_advanced.html
```

## Обновление приложения

Когда вы внесете изменения:

```powershell
git add .
git commit -m "Описание изменений"
git push
```

Изменения появятся на GitHub Pages через 1-2 минуты.

## Проблемы?

- **Git не найден**: Установите с [git-scm.com/download/win](https://git-scm.com/download/win)
- **Ошибка аутентификации**: Используйте GitHub Desktop или Personal Access Token
- **Страница не открывается**: Подождите 2-3 минуты, GitHub Pages нужно время для развертывания

