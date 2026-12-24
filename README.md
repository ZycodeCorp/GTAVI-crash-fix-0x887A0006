<div align="center">

# 🛠️ GTA VI — Crash Fix `0x887A0006` (`DXGI_ERROR_DEVICE_HUNG`)

**Creado y mantenido por [Zycode Corp](https://github.com/ZycodeCorp) • Compatible con AURA, VODKA y cualquier otro launcher**

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows)](https://github.com/ZycodeCorp/GTAVI-crash-fix-0x887A0006)
[![License: MIT](https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge)](./LICENSE)
[![Status](https://img.shields.io/badge/Status-Verified%20Working-F59E0B?style=for-the-badge)](#)
[![VirusTotal](https://img.shields.io/badge/VirusTotal-0%2F62%20Clean-22C55E?style=for-the-badge&logo=virustotal)](https://www.virustotal.com/gui/file/476ee7d52c6fe889e89f26912e0d22784d5ee1232c41fc7b67c49acf7c3f1329)

⭐ **Si este parche te solucionó el cierre inesperado del juego, deja una estrella (Star) en el repositorio para ayudar a otros jugadores.** ⭐

</div>

---

> [!IMPORTANT]
> **Aviso importante para usuarios de AURA + NVIDIA GTX 16xx (ej. GTX 1650 / 1660 / 1660 SUPER):**
> Si tu juego se sigue cerrando **en la misma zona o misión** después de aplicar `TdrDelay = 10s`, revisa el Visor de eventos de Windows (`Sistema` → `nvlddmkm`).
> Si aparece **`Event ID 13: MMU Fault`** (por ejemplo `ESR ... = 0x7c12b72 / 0x104`), **no es un timeout de Windows**: es un bug conocido de **`AURA v1.1.5` e inferiores** en tarjetas GTX 16xx (el motor ejecutaba una etapa de color de rayos sin RT por hardware).
>
> **Solución recomendada:**
> 1. Actualiza a **[`AURA v1.1.6+`](https://github.com/nogueiraaaabb/aura/releases/tag/v1.1.6)** en una carpeta limpia (copia solo `saves`, `game-dir.txt`, `options.ini` y `settings.ini`; **no copies `cache-aura\`** de `v1.1.5`).
> 2. Aplica el *shader heap* de **1024 MiB** en el driver NVIDIA ejecutando `aplicar-fix-crash-0x887A0006-ADMIN.cmd` dentro de la carpeta de AURA (o `bin\fix-nvidia-crash-1024-ADMIN.cmd` de `v1.1.6`).
> 3. Si aun así ocurriera un cierre en GTX 16xx, desactiva **Frame generation** en el menú `F10` (recomendación oficial de `AURA v1.1.6`).

---

## 📌 ¿Qué corrige este parche?

Ayuda a prevenir el cierre inesperado **`0x887A0006`** (`DXGI_ERROR_DEVICE_HUNG` / `device removed while checking relay fences`), uno de los errores más comunes al ejecutar **GTA VI** en Windows cuando entras a escenas pesadas, edificios o misiones.

### ¿Por qué ocurre?
Existen **dos causas principales** para el error `0x887A0006`:
1. **Timeout de Windows (`TdrDelay = 2s`):** en zonas pesadas la GPU tarda entre **3 y 6 segundos** en completar un lote de comandos gráficos. Windows corta el controlador a los 2 segundos y cierra el juego. *(Corregido por este `.cmd`)*
2. **Error `MMU Fault` (`nvlddmkm Event ID 13`) en `AURA v1.1.5` o anterior (GTX 16xx):** fallo interno al ejecutar la etapa de color de rayos en GPUs sin ray tracing por hardware. *(Corregido al actualizar a **[`AURA v1.1.6+`](https://github.com/nogueiraaaabb/aura/releases/tag/v1.1.6)**)*

### ¿Qué hace el script `aplicar-fix-crash-0x887A0006-ADMIN.cmd`?
1. **Ajuste universal de Windows (`TdrDelay` y `TdrDdiDelay` = `10` segundos):**
   - Le da a tu tarjeta gráfica hasta **10 segundos** para terminar cargas pesadas sin que Windows cierre el juego.
   - **Funciona en cualquier launcher** que ejecute GTA VI en Windows.
2. **Fix automático opcional para AURA (NVIDIA):**
   - Si colocas el archivo dentro de tu carpeta de **AURA** (junto a `engine\aura.exe`), detecta automáticamente el motor y ejecuta **`aura.exe nvprofile`** para fijar el *shader heap* de NVIDIA en **1024 MiB** (previene también `0x887A0005`).
   - Si usas **VODKA** u otro launcher, simplemente omite ese paso y aplica el fix universal de Windows sin errores.

---

## ✅ Launchers compatibles

| Launcher | Compatible | Qué aplica automáticamente |
| :--- | :---: | :--- |
| **AURA (`v1.1.6+` recomendado)** | ✅ Sí | Fix universal `TdrDelay = 10s` + `aura.exe nvprofile` (si está en la carpeta de AURA) |
| **VODKA** | ✅ Sí | Fix universal `TdrDelay = 10s` |
| **Otros launchers / forks en Windows** | ✅ Sí | Fix universal `TdrDelay = 10s` |

> *(No incluye archivos del juego. Es 100% código abierto `.cmd`, legible con el Bloc de notas y totalmente reversible).*

---

## 🛡️ Verificación de Seguridad (VirusTotal)

Ambos scripts `.cmd` son de código abierto y fueron escaneados en VirusTotal con **0 detecciones**:

| Archivo | Resultado | SHA-256 | Reporte |
| :--- | :---: | :--- | :---: |
| `aplicar-fix-crash-0x887A0006-ADMIN.cmd` | ✅ **0/62** | `476ee7d52c6fe889e89f26912e0d22784d5ee1232c41fc7b67c49acf7c3f1329` | [Ver reporte](https://www.virustotal.com/gui/file/476ee7d52c6fe889e89f26912e0d22784d5ee1232c41fc7b67c49acf7c3f1329) |
| `revert-fix-crash-0x887A0006-ADMIN.cmd` | ✅ **0/61** | `1f0c430153f0bcb47ca4203412a17097103cb05eebddd32e55374f5ec0cb6506` | [Ver reporte](https://www.virustotal.com/gui/file/1f0c430153f0bcb47ca4203412a17097103cb05eebddd32e55374f5ec0cb6506) |

---

## 🎯 ¿Cuándo debes usar este parche?

Úsalo si experimentas cualquiera de estos síntomas:
- El juego se cierra **siempre en la misma misión, edificio o zona del mapa**.
- En los logs (`play.log` / `crashes.log`) aparece **`0x887A0006`**, **`DXGI_ERROR_DEVICE_HUNG`**, **`device removed`** o **`relay fences`**.
- Juegas con tarjetas gráficas de gama media/baja (ej. **GTX 1650 / GTX 1660 / GTX 1660 SUPER / RTX 2060 / 3050**, etc.) donde los lotes de comandos pesados tardan más de 2 segundos.
  *(Recuerda: en **GTX 16xx + AURA**, si Windows Event Viewer muestra `nvlddmkm Event ID 13: MMU Fault`, actualiza además a **`AURA v1.1.6+`**).*

---

## 🚀 Instalación paso a paso (1 minuto)

1. *(Solo si usas AURA en GTX 16xx)*: asegúrate de estar en **[`AURA v1.1.6+`](https://github.com/nogueiraaaabb/aura/releases/tag/v1.1.6)** (instalación limpia, sin copiar `cache-aura\` antiguo).
2. **Descarga** el archivo [`aplicar-fix-crash-0x887A0006-ADMIN.cmd`](./aplicar-fix-crash-0x887A0006-ADMIN.cmd) (o bájalo desde la pestaña **Releases**).
3. *(Opcional si usas AURA)*: colócalo en la carpeta principal de AURA (donde está `options.ini` y la carpeta `engine\`).
   - Si usas **VODKA** u otro launcher, puedes ejecutarlo desde cualquier carpeta (Escritorio, Descargas, etc.).
4. Haz **clic derecho** sobre **`aplicar-fix-crash-0x887A0006-ADMIN.cmd`** → **«Ejecutar como administrador»**.
5. Espera a que muestre **`[OK]`** y **`DONE! / LISTO!`**.
6. **Reinicia tu PC una sola vez** para que Windows aplique el nuevo valor `TdrDelay = 10`.
7. Abre tu launcher y disfruta el juego.

---

## ↩️ Cómo revertir el cambio (100% reversible)

Si alguna vez deseas volver al comportamiento original de Windows (`2` segundos por defecto):
1. Haz **clic derecho** en [`revert-fix-crash-0x887A0006-ADMIN.cmd`](./revert-fix-crash-0x887A0006-ADMIN.cmd) → **«Ejecutar como administrador»**.
2. Reinicia tu PC una vez.

---

## 🇬🇧 English Summary

**Created by Zycode Corp** — Universal Windows fix for the **`0x887A0006` (`DXGI_ERROR_DEVICE_HUNG` / `device removed`)** crash while running **GTA VI** with **AURA**, **VODKA**, or **any other Windows launcher**.

> **Important for AURA v1.1.5 (or older) + NVIDIA GTX 16xx:**
> If the game still crashes in the same spot with **`TdrDelay = 10s`** active, check Windows Event Viewer (`System` → `nvlddmkm`). If you see **`Event ID 13: MMU Fault`** (e.g. `ESR ... = 0x7c12b72 / 0x104`), it is **not** a Windows TDR timeout — it is a GTX 16xx ray-step bug fixed in **[`AURA v1.1.6+`](https://github.com/nogueiraaaabb/aura/releases/tag/v1.1.6)**.
> Update to `AURA v1.1.6+` cleanly (do **not** copy old `cache-aura\`), apply the `1024 MiB` NVIDIA shader heap (`aura.exe nvprofile`), and disable **Frame generation** in `F10` if needed.

- **What this `.cmd` does:**
  1. Sets `TdrDelay` and `TdrDdiDelay` to **`10` seconds** in `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers` (universal fix).
  2. Automatically runs `engine\aura.exe nvprofile` (**1024 MiB NVIDIA shader heap**) if placed inside an AURA folder.
- **How to use:** Download `aplicar-fix-crash-0x887A0006-ADMIN.cmd` → **Right-click → Run as administrator** → **Restart your PC once**.
- **Revert anytime:** Run `revert-fix-crash-0x887A0006-ADMIN.cmd` as administrator and restart.

---

<div align="center">

### 👤 Autor / Creator

<a href="https://github.com/ZycodeCorp">
  <img src="https://github.com/ZycodeCorp.png?size=240" alt="Zycode Corp Logo" width="96" height="96" style="border-radius: 16px;" />
</a>

**Zycode Corp**

⭐ **¿Te funcionó? ¡Apoya el proyecto dejando una estrella (Star) en la parte superior!** ⭐

</div>
