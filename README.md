# OrangeFox Recovery - Samsung Galaxy M13 (SM-M135M, `m13`)

OrangeFox R12.0 nao oficial, branch `fox_12.1`. **Ainda nao testado em aparelho**: a interface
abriu num emulador com tela simulada de 1080x2408.

- Kernel, DTB e DTBO: do recovery.img stock `M135MUBSEEZE2`, sem alteracao.
- Sem descriptografia de `/data`: o armazenamento interno so abre depois de Format Data.
- SELinux: manter `androidboot.selinux=enforce`. Este kernel nao aceita permissivo.

## Compilar
1. Sincronizar com https://gitlab.com/OrangeFox/sync (`--branch 12.1`).
2. Copiar esta pasta para `device/samsung/m13`.
3. Extrair kernel, DTB e DTBO (os binarios da Samsung nao estao aqui):
   `python3 device/samsung/m13/tools/extract-stock.py recovery.img`.
   O `recovery.img` vem do `AP_*.tar.md5` da firmware; se for `.lz4`, rode `lz4 -d` antes.
4. Em `bootable/recovery`: `git apply ../../device/samsung/m13/patches/bootable_recovery-exynos850-colors.patch`
5. Na raiz:

       export FOX_BUILD_DEVICE=m13
       source build/envsetup.sh
       lunch twrp_m13-eng
       mka adbd recoveryimage

## Creditos
OrangeFox, TeamWin, zgabas (tree do M13) e xlwnx (tree do M12: USB e cores do Exynos 850).
