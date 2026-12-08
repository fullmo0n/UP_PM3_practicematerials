# Инструкция по установке и работе с Git

## Установка

1. Открыть официальный сайт: https://git-scm.com/downloads
2. Скачать установщик для Windows и выполнить установку.
3. Открыть Windows PowerShell.
4. Проверить установку:

```powershell
git --version
```

В отчёте зафиксирован результат: `git version 2.56.1.windows.2`.

## Первоначальная настройка

В отчёте имя автора коммитов указано как `Alina`; адрес электронной почты на иллюстрации скрыт. Для этого учебного репозитория используется пример адреса — замените его на свой перед публикацией:

```powershell
git config user.name "Alina"
git config user.email "alina.student@example.com"
git config --list
```

Настройки заданы локально для этого репозитория, а не глобально.

## Создание и ведение репозитория

```powershell
git init -b main
git status
git add .
git commit -m "Добавлены материалы практики"
git switch -c feature/testing
# внести изменения в тест-кейсы и сохранить файлы
git add .
git commit -m "Добавлены тест-кейсы"
git switch main
git merge feature/testing
git log --oneline --graph --all
git status
```

Перед каждым коммитом необходимо фактически создать или изменить файлы. В истории данного комплекта создано более пяти содержательных коммитов, а ветка `feature/testing` объединена с `main`.

## Публикация на GitHub

1. Создать пустой репозиторий на GitHub без автоматически созданного README.
2. Добавить адрес удалённого репозитория:

```powershell
git remote add origin https://github.com/ВАШ_ЛОГИН/praktika-outlook.git
git push -u origin main
```

3. Проверить клонирование в другую папку:

```powershell
git clone https://github.com/ВАШ_ЛОГИН/praktika-outlook.git
```

Для публикации требуется собственная учётная запись GitHub и авторизация. Репозиторий, подготовленный в этом комплекте, является локальным; удалённый репозиторий от имени пользователя не создавался.
