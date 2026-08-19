@echo off
cd /d "%~dp0"
echo ============================================
echo  Google-Colab-Workflow -> GitHub'a yukleniyor
echo ============================================
git push origin main
echo.
echo ============================================
if errorlevel 1 (
  echo  PUSH BASARISIZ - terminaldeki hatayi kontrol et.
) else (
  echo  PUSH TAMAM! Repoyu yenile: https://github.com/DDYapayZeka/Google-Colab-Workflow
)
echo ============================================
pause
