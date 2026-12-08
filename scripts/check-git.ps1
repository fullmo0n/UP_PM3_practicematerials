# Проверка установленного Git и параметров автора
$ErrorActionPreference = "Stop"

git --version
if ($LASTEXITCODE -ne 0) {
    throw "Git не найден. Установите Git с https://git-scm.com/downloads"
}

Write-Host "`nПараметры Git для текущего репозитория:"
git config --local --list

Write-Host "`nСостояние репозитория:"
git status
