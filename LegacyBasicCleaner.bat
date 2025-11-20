@echo off
title Made By Legacy
echo Made By Legacy
echo Sistem temizleniyor...

:: Temp klasörleri
del /f /s /q "%temp%\*.*" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1
md "%temp%" >nul 2>&1

del /f /s /q "C:\Windows\Temp\*.*" >nul 2>&1
rd /s /q "C:\Windows\Temp" >nul 2>&1
md "C:\Windows\Temp" >nul 2>&1

:: Prefetch
del /f /s /q "C:\Windows\Prefetch\*.*" >nul 2>&1

:: Recent, Cache, History
del /f /s /q "%userprofile%\AppData\Roaming\Microsoft\Windows\Recent\*.*" >nul 2>&1
del /f /s /q "%userprofile%\AppData\Local\Microsoft\Windows\INetCache\*.*" >nul 2>&1
del /f /s /q "%userprofile%\AppData\Local\Microsoft\Windows\History\*.*" >nul 2>&1
del /f /s /q "%userprofile%\AppData\Local\Temp\*.*" >nul 2>&1

:: Windows Update kalıntıları
del /f /s /q "C:\Windows\SoftwareDistribution\Download\*.*" >nul 2>&1
del /f /s /q "C:\Windows\SoftwareDistribution\DataStore\*.*" >nul 2>&1
del /f /s /q "C:\Windows\Logs\CBS\*.*" >nul 2>&1

:: Delivery Optimization dosyaları
del /f /s /q "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\*.*" >nul 2>&1

:: Event Log temizliği (güvenli)
for /F "tokens=*" %%G in ('wevtutil el') do wevtutil cl "%%G" >nul 2>&1

:: Geri Dönüşüm Kutusu
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1

:: DNS önbelleği
ipconfig /flushdns >nul 2>&1

:: Disk temizleme (sessiz)
cleanmgr /sagerun:1 >nul 2>&1

echo.
echo Tum gecici dosyalar, loglar ve onbellekler temizlendi.
echo Made By Legacy - Temizlik tamamlandi!
pause
exit