# Инструкция по развертыванию на GitHub Pages

## Шаг 1: Создание репозитория на GitHub

1. Перейдите на [GitHub.com](https://github.com) и войдите в аккаунт
2. Нажмите кнопку **"+"** в правом верхнем углу → **"New repository"**
3. Заполните:
   - **Repository name**: `arrow-counter` (или любое другое название)
   - **Description**: "Счетчик с динамическими категориями"
   - Выберите **Public** (для бесплатного GitHub Pages)
   - НЕ ставьте галочки на "Add a README file", "Add .gitignore", "Choose a license"
4. Нажмите **"Create repository"**

## Шаг 2: Инициализация Git и загрузка файлов

Откройте терминал (PowerShell или Command Prompt) в папке с проектом и выполните:

```bash
# Перейдите в папку проекта
cd "c:\Users\tereh\OneDrive\Рабочий стол\Arrow"

# Инициализируйте Git репозиторий
git init

# Добавьте все файлы
git add .

# Создайте первый коммит
git commit -m "Initial commit: Counter app"

# Добавьте удаленный репозиторий (замените YOUR_USERNAME на ваш GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/arrow-counter.git

# Переименуйте ветку в main (если нужно)
git branch -M main

# Загрузите файлы на GitHub
git push -u origin main
```

**Важно:** Замените `YOUR_USERNAME` на ваш реальный GitHub username и `arrow-counter` на название вашего репозитория.

## Шаг 3: Настройка GitHub Pages

1. Перейдите в ваш репозиторий на GitHub
2. Нажмите на вкладку **"Settings"** (вверху справа)
3. В левом меню найдите раздел **"Pages"**
4. В разделе **"Source"**:
   - Выберите **Branch: main**
   - Выберите **Folder: / (root)**
5. Нажмите **"Save"**

## Шаг 4: Доступ к приложению

Через несколько минут ваше приложение будет доступно по адресу:

```
https://YOUR_USERNAME.github.io/arrow-counter/arrow_counter_advanced.html
```

Или просто:

```
https://YOUR_USERNAME.github.io/arrow-counter/
```

(если вы используете index.html)

## Обновление приложения

Когда вы внесете изменения в файлы:

```bash
git add .
git commit -m "Описание изменений"
git push
```

Изменения появятся на GitHub Pages через 1-2 минуты.

## Полезные ссылки

- [Документация GitHub Pages](https://docs.github.com/en/pages)
- [Настройка кастомного домена](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site)

