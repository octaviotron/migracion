# Distribuciones GNU/Linux a la medida

Este anexo es una guía general —no una receta paso a paso— para construir una distribución de GNU/Linux a la medida a partir de Debian: los escritorios, los programas y la apariencia propios de la organización. Sus secciones son anotaciones y ejemplos de distintos procesos, sin un orden estricto. Complementa el capítulo 20 (sección "El Instalador") y sirve para disponer de un sistema operativo adaptado a cada migración.

## Vista general del proceso

Las imágenes instalables de Debian GNU/Linux vienen principalmente en dos modalidades (aunque hay muchas otras): la imagen en vivo (*live*) y la imagen instalable. La diferencia, a la hora de modificarlas, reside en dónde vive la información que compone cada una y en cómo se instala el sistema en cada caso.

Un instalador de Debian (sea en vivo o no) se compone de más de un sistema al arrancar desde una ISO:

- **isolinux**: un sistema mínimo con el gestor de arranque (GRUB), desde el cual se escoge qué levantar: el escritorio en vivo o el instalador *d-i* (Debian Installer).
- **La imagen en vivo**: un sistema completo con su escritorio, empaquetado y comprimido como *squashfs*. El instalador es una aplicación gráfica; modificar ese archivo (abrirlo y volver a empaquetarlo) hace que el sistema instalado contenga esas modificaciones.
- **La imagen instalable**: un sistema mínimo de tipo *initrd* que levanta el instalador en una interfaz de texto o en una aplicación GTK (hay dos *initrd*, uno por cada interfaz). El sistema resultante se arma a partir de los paquetes individuales, definidos como una receta que se ejecuta paso a paso en el disco duro.
- **El sistema "muerto"**: el árbol de archivos que se van instalando en el disco duro; será el sistema instalado que se levante en la máquina.

Las siguientes secciones contienen información técnica útil para conocer los aspectos y la estructura de cada una de esas instancias.

## Directorios de trabajo

La receta trabaja con cuatro directorios:

*  **iso-build**: el árbol de la ISO que se está construyendo; contiene `boot/`, `d-i/`, `dists/`, `EFI/`, `isolinux/`, `live/` y `pool/`.
*  **unsquashfs**: el contenido descomprimido de `live/filesystem.squashfs`, donde se aplican los cambios del sistema.
*  **loopdir**: donde se monta la ISO de Debian que sirve de base.
*  **isos**: donde se guardan las ISO de Debian de origen.

## Preparación

Se instalan las herramientas necesarias para manipular imágenes ISO y construir el sistema base:

```bash
aptitude install xorriso isolinux syslinux squashfs-tools debootstrap
```

Luego se descarga la ISO de Debian (en este caso la *live* estándar de 32 bits) y se extraen sus archivos a `iso-build`:

```bash
mkdir loopdir iso-build
mount -o loop isos/debian-live-10.3.0-i386-standard.iso loopdir
rsync -a -H --exclude=TRANS.TBL loopdir/ iso-build && sync
umount loopdir
```

## Crear el sistema base (debootstrap)

Con `debootstrap` se genera el sistema base dentro de `unsquashfs`, se copia la lista de repositorios y se entra al sistema con un chroot para instalar los componentes básicos y configurar el idioma y la zona horaria:

```bash
mkdir unsquashfs
debootstrap --arch=i386 buster unsquashfs
cp /etc/apt/sources.list unsquashfs/etc/apt/sources.list

# entrar al chroot (script mount-all)
apt install linux-image-686 locales live-boot systemd-sysv live-config binutils grub-common os-prober vim

echo 'es_VE.UTF-8 UTF-8' > /etc/locale.gen
echo 'en_US.UTF-8 UTF-8' >> /etc/locale.gen
locale-gen
dpkg-reconfigure tzdata

# salir del chroot (script umount-all)
```

## Reconstruir filesystem.squashfs

Se sustituye el `filesystem.squashfs` original por el nuevo, generado a partir del sistema modificado:

```bash
rm iso-build/live/filesystem.squashfs
mksquashfs unsquashfs iso-build/live/filesystem.squashfs
sync
```

## Crear la nueva ISO

Con `xorriso` se empaqueta el árbol `iso-build` en una ISO arrancable, tanto para BIOS como para UEFI:

```bash
cd iso-build
xorriso -outdev ../midistro.iso -system_id LINUX -volid DEBIAN -volset_id midistro \
 -padding 0 -compliance no_emul_toc -map /opt/distro/iso-build/ / -chmod 0755 / -- \
 -boot_image isolinux dir=/isolinux -boot_image isolinux system_area=/usr/lib/ISOLINUX/isohdpfx.bin \
 -boot_image any next -boot_image any efi_path=boot/grub/efi.img \
 -boot_image isolinux partition_entry=gpt_basdat
sync
```

## La ISO instalable

Para obtener una ISO instalable, además de la *live*, la receta añade tres piezas.

**Repositorio local**

Se recopilan todos los `.deb` y `.udeb` que trae la ISO base y se crea un repositorio con `reprepro`, que luego sustituye a `pool/` y `dists/` dentro de la ISO:

```bash
find . -type f -iname "*.deb" -exec cp {} debs/ \;
find . -type f -iname "*.udeb" -exec cp {} debs/ \;

mkdir -p repo/conf
cat > repo/conf/distributions << EOF
Label: Debian
Suite: stable
Codename: buster
Architectures: i386
Components: main
uDebComponents: main
EOF

reprepro includedeb buster debs/*.deb
reprepro includeudeb buster debs/*.udeb

rm -rf iso-build/pool iso-build/dists
mv repo/pool repo/dists iso-build/
```

**Tareas del instalador (tasksel)**

El menú de selección de tareas del instalador se personaliza editando el archivo `debian-tasks.desc` y copiándolo al sistema destino mediante el script `in-target`, que se ejecuta durante la instalación. El contenido de ambos se describe en la sección "Directorios de recursos".

**Instalación desatendida (preseed)**

Las respuestas del instalador se automatizan con el archivo `preseed.cfg`, que se coloca junto a la ISO para que Debian instale sin preguntar.

## Personalización

Sobre el sistema base se aplican los cambios que le dan identidad a la distribución.

**Escritorios y programas**

Se instalan los escritorios GNOME, XFCE y LXDE, y los programas organizados por categoría: ofimática y navegación, multimedia, imagen, comunicaciones, administración de sistemas y juegos (todos libres). La lista completa de paquetes se mantiene aparte, en el directorio `old/`.

**Apariencia**

Se copian el fondo de pantalla, el tema de escritorio, el banner de inicio y de cierre de sesión y la imagen de cabecera del instalador (los recursos viven en `imgs/`). El fondo de pantalla y el fondo de bloqueo se registran con `update-alternatives`.

**Arranque**

Se personaliza GRUB con el nombre de la distribución y se mantiene la numeración clásica de las interfaces de red (`ethX` en lugar de `enp…`), desactivando el *splash* y activando los locales:

```
GRUB_DISTRIBUTOR="midistro"
GRUB_CMDLINE_LINUX="biosdevname=0 net.ifnames=0 rd.plymouth=0 plymouth.enable=0"
```

**Identidad**

Se definen el nombre del sistema, el nombre de usuario del *live* y el archivo `os-release` con el nombre y la versión propios, y se fija la distribución de teclado por defecto.

## Directorios de recursos

Los recursos que acompañan la receta viven en directorios aparte. No se copian aquí; se describen para saber qué contienen y cómo se generan:

*  **imgs/**: los recursos visuales de la distribución —fondos de pantalla, logotipos, banners de inicio y de salida y la imagen de cabecera del instalador—, en formatos PNG y SVG. Se generan editando las imágenes originales.
*  **preseed/**: el archivo `preseed.cfg`, que automatiza las respuestas del instalador de Debian. Se genera editando ese archivo de configuración.
*  **tasksel/**: el archivo `debian-tasks.desc`, que define el menú de selección de tareas del instalador. Se genera editando la lista de tareas.
*  **initrd/**: el script `in-target`, que copia archivos personalizados al sistema destino durante la instalación. Se genera editando ese script.
*  **musica/**: la música libre incluida en la distribución, entre ella la *Free Software Song* de Richard Stallman, en formatos MP3 y OGG.
*  **old/**: una versión anterior de la receta (configuraciones de `/etc`, temas y scripts), conservada como referencia histórica.
*  **html/**: una plantilla de página web de presentación de la distribución (HTML, SCSS, JS e imágenes).

## Creación de la máquina de prueba (libvirt)

Para probar la ISO instalable conviene levantar una máquina virtual:

```bash
virt-install --name test --virt-type kvm --memory 4096 --vcpus 3 --cdrom ISOs/debian-10.3.0-i386-netinst.iso --disk /opt/distro/qcow,size=10
```

## Abrir y cerrar initrd.gz

Para modificar el *initrd* (el sistema mínimo que levanta el instalador), se descomprime, se edita y se vuelve a empaquetar:

```bash
mkdir destrip
cd destrip
gzip -d < ../iso-build/d-i/gtk/initrd.gz | cpio --extract --make-directories --no-absolute-filenames
# ... se editan los archivos ...
find . | cpio -H newc --create | gzip -9 > ../iso-build/d-i/gtk/initrd.gz
sync
```

## El script in-target (tasksel)

Para personalizar el menú de tareas del instalador, se copia el archivo `debian-tasks.desc` al *initrd* y se añade al script `in-target` la instrucción que lo copia al sistema destino durante la instalación:

```bash
cp debian-tasks.desc destrip/bin/debian-tasks.desc
```

En `destrip/bin/in-target`, junto a las líneas ya existentes, se añade:

```
. /lib/chroot-setup.sh

if [ -e /target/usr/share/tasksel/descs/debian-tasks.desc ]; then
    cp /bin/debian-tasks.desc /target/usr/share/tasksel/descs/debian-tasks.desc
fi
```

## Lista de paquetes

Los paquetes base de consola:

```bash
apt install net-tools bind9utils dnsutils nmap whois htop vim zip unrar-free links2 gpm bash-completion grub-common grub-pc grub-pc-bin grub2-common os-prober kbd console-setup console-setup-linux console-data
```

Los paquetes de escritorio y aplicaciones, organizados por categoría:

```bash
# Escritorios
apt install xorg sddm task-gnome-desktop task-xfce-desktop task-lxde-desktop
# Aplicaciones de escritorio
apt install evince cheese eog chromium gnome-terminal shotwell calibre transmission ttf-sjfonts ttf-aenigma gnome-font-viewer brasero k3b seahorse file-roller stellarium librecad sbcl emacs25 nemo-data nemo-fileroller nemo-gtkhash nemo-python gettext-base xscreensaver-gl-extra
# Administración de sistemas
apt install remmina remmina-plugin-rdp remmina-plugin-vnc remmina-plugin-secret remmina-plugin-exec remmina-plugin-nx remmina-plugin-spice remmina-plugin-telepathy remmina-plugin-xdmcp zenmap wireshark vinagre iptraf xnest gparted hardinfo
# Audio
apt install audacity easytag rhythmbox guitarix-lv2 invada-studio-plugins-lv2 ir.lv2 mda-lv2 lv2vocoder ardour jack-tools meterbridge idjc
# Video
apt install vlc gtk-recordmydesktop handbrake ffmpeg kdenlive blender
# Imagen
apt install gimp inkscape scribus dia tuxpaint
# Comunicaciones
apt install thunderbird enigmail pidgin pidgin-otr pidgin-plugin-pack jami
# Juegos
apt install chromium-bsu armagetronad pokerth gweled tuxpuck frozen-bubble supertux extremetuxracer neverball neverputt foobillardplus dreamchess gcompris childsplay gbrainy fretsonfire blobwars
```

## Ajustes posteriores a la instalación

**Corregir VIM**

```bash
echo "set tabstop=4 shiftwidth=4 noexpandtab" >> /etc/vim/vimrc
sed -i -e 's/set mouse.*/set mouse-=a/' /usr/share/vim/vim81/defaults.vim
sed -i -e 's/filetype plugin indent.*/filetype plugin indent off/' /usr/share/vim/vim81/defaults.vim
```

**El archivo .bashrc**

Se personalizan el prompt y los alias de la consola:

```bash
export LS_OPTIONS='--color=auto'
eval "`dircolors`"
alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -lh'
```

**Evitar que se borren los .deb descargados**

```bash
echo 'Binary::apt::APT::Keep-Downloaded-Packages "true";' > /etc/apt/apt.conf.d/01keep-deb
```

**SDDM (gestor de sesión)**

Se edita el tema del gestor de sesión SDDM para fijar el fondo de la pantalla de inicio y los textos.

**Gsettings: NEMO en lugar de Metacity**

Se configura GNOME para usar NEMO como gestor de archivos del escritorio, con su lista de aplicaciones favoritas y el orden de los botones de la ventana; los cambios se aplican compilando los esquemas con `glib-compile-schemas`.

**Autostart del escritorio**

Se añaden las entradas `.desktop` de los escritorios (LXDE y GNOME) para que se carguen al iniciar sesión.

**Distribución de teclado**

```bash
echo "setxkbmap latam,es,us" >> /usr/share/sddm/scripts/Xsetup
```

**os-release**

Se define la identidad del sistema en `/etc/os-release`: el nombre, la versión, el identificador y las URL del proyecto.

## Por verificar

**Conservar la versión existente de los archivos .conf**

Para que las actualizaciones conserven la configuración existente, se añade a la configuración de APT:

```
Dpkg::Options {
   "--force-confdef";
   "--force-confold";
}
```

**Instalación no interactiva**

Para que la instalación no haga preguntas y acepte los valores por defecto:

```bash
export DEBIAN_FRONTEND=noninteractive
```
