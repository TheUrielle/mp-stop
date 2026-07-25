# Maintainer: TheUrielle <olivia.k@tutamail.com>
pkgname=mp-stop-git
pkgver=1.9
pkgrel=1
pkgdesc="Service for pausing and resuming mpvpaper while fullscreened"
arch=(x86_64)
license=('MIT')
depends=('mpvpaper' 'hyprland' 'socat')
source=('mp-stop.sh' 'mp-stop.service')
sha256sums=('SKIP' 'SKIP')
configdir="/home/$USER/.config/mp-stop"

package() {
	mkdir "$configdir"
	touch "$configdir/wallpapers.config"
	echo "# Path to your animated wallpaper here :3" >> "$configdir/wallpapers.config"
	echo "wallpaper=''" >> "$configdir/wallpapers.config"
	install -Dm755 "$srcdir/mp-stop.sh" "$pkgdir/usr/bin/mp-stop.sh"
	install -Dm755 "$srcdir/mp-stop.service" "$pkgdir/home/$USER/.config/systemd/user/mp-stop.service"
}
