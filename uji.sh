set -eu
export PREFIX=/data/data/com.salomo.cyliputomus/files/usr HOME=/data/data/com.salomo.cyliputomus/files/home
export PATH=$PREFIX/bin TMPDIR=$PREFIX/tmp LANG=en_US.UTF-8 TERMUX_APP_PACKAGE_MANAGER=apt TERMUX_MAIN_PACKAGE_FORMAT=debian TERMUX_VERSION=0.118.0 TERMUX_PKG_NO_MIRROR_SELECT=1
for f in libtermux-exec-ld-preload.so libtermux-exec.so; do [ -f $PREFIX/lib/$f ] && { export LD_PRELOAD=$PREFIX/lib/$f; break; }; done
cd $HOME
bash $PREFIX/etc/termux/termux-bootstrap/second-stage/termux-bootstrap-second-stage.sh
echo ok > cek && cat cek
pkg update
pkg install -y tree
tree --version
curl -fsS -o /dev/null https://github.com
echo GERBANG=LOLOS
