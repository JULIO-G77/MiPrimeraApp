#!/usr/bin/env bash
# Instala el APK en el emulador, abre la app, pulsa el botón y toma capturas.
set -x
mkdir -p evidencias
APK=app/build/outputs/apk/debug/app-debug.apk
PKG=co.sena.miprimeraapp

adb wait-for-device
adb shell getprop ro.build.version.release > evidencias/dispositivo.txt
adb shell getprop ro.product.model >> evidencias/dispositivo.txt
adb shell getprop ro.product.cpu.abi >> evidencias/dispositivo.txt

adb install -r "$APK" 2>&1 | tee evidencias/instalacion.txt
adb shell am start -W -n $PKG/.MainActivity 2>&1 | tee evidencias/inicio_actividad.txt
sleep 6
adb exec-out screencap -p > evidencias/01_pantalla_inicial.png

# Buscar el botón "Saludar" en la jerarquía de la pantalla y tocarlo
adb shell uiautomator dump /sdcard/ui.xml
adb pull /sdcard/ui.xml evidencias/ui.xml
XY=$(python3 - <<'PY'
import re
x=open('evidencias/ui.xml',encoding='utf-8').read()
m=re.search(r'resource-id="co\.sena\.miprimeraapp:id/botonSaludar"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',x)
if not m:
    m=re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"[^>]*resource-id="co\.sena\.miprimeraapp:id/botonSaludar"',x)
a,b,c,d=map(int,m.groups()); print((a+c)//2,(b+d)//2)
PY
)
echo "Coordenadas del botón: $XY" | tee evidencias/coordenadas_boton.txt
adb shell input tap $XY
sleep 1
adb exec-out screencap -p > evidencias/02_despues_del_primer_clic_toast.png
sleep 3
adb shell input tap $XY
sleep 3
adb exec-out screencap -p > evidencias/03_despues_del_segundo_clic.png

adb shell dumpsys package $PKG | grep -E "versionName|versionCode|firstInstallTime|requested permissions" > evidencias/info_paquete.txt
adb shell pm list packages | grep $PKG > evidencias/paquete_instalado.txt
adb logcat -d | grep -i -E "miprimeraapp|ActivityTaskManager.*Displayed" | tail -40 > evidencias/logcat.txt
exit 0
