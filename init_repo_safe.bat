@echo off
chcp 65001 >NUL
setlocal

rem === ДАННЫЕ (жёстко прописаны) ===
set "GITHUB_USER=lprood88-del"
set "REPO_NAME=audio-sfx"
set "REPO_URL=https://github.com/lprood88-del/audio-sfx.git"
set "BRANCH=main"
set "COMMIT_MSG=first commit"

rem === Настроим имя и e-mail для коммитов (без вопросов) ===
git config --global user.name "lprood88-del"
git config --global user.email "lprood88-del@users.noreply.github.com"

rem === Сделаем репозиторий, если его ещё нет ===
git rev-parse --is-inside-work-tree >NUL 2>&1 || git init

rem === Создадим README, если нет ни одного файла ===
if not exist README.md (
  echo # %REPO_NAME%>README.md
)

rem === Коммитим, только если есть что коммитить ===
git add -A
git diff --cached --quiet
if errorlevel 1 (
  git commit -m "%COMMIT_MSG%"
) else (
  echo Нет новых изменений для коммита — пропускаю commit.
)

rem === Гарантируем ветку main ===
git branch -M %BRANCH%

rem === Привязываем origin заново (молча, если уже был) ===
git remote remove origin 2>NUL
git remote add origin %REPO_URL% 2>NUL

echo Отправляю в GitHub (%BRANCH%)...
git push -u origin %BRANCH%

if errorlevel 1 (
  echo.
  echo ❗ Push не удался.
  echo Самое вероятное: нужен Personal Access Token вместо пароля.
  echo Сгенерируй: GitHub -> Settings -> Developer settings -> Personal access tokens -> Tokens (classic) -> Generate new token (галочка "repo")
  echo При запросе пароля вставь токен.
  echo Подсказка: можно установить менеджер учётных данных: git credential-manager-core configure
) else (
  echo ✅ Готово! Репозиторий залит: %REPO_URL%
)

echo.
pause
