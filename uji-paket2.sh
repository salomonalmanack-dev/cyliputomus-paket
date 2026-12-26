export DEBIAN_FRONTEND=noninteractive
R=/out/hasil.tsv; T=https://termux-user-repository.github.io/pypi/
O="-o Dpkg::Options::=--force-confold"
I(){ if timeout 900 apt-get install -y $O $1 >/out/last.log 2>&1; then echo -e "pkg\t$1\tOK" >>$R; else echo -e "pkg\t$1\tGAGAL" >>$R; fi; }
Z(){ n=$1; shift; if timeout 2400 "$@" >/out/last.log 2>&1; then echo -e "uji\t$n\tOK" >>$R; else echo -e "uji\t$n\tGAGAL\t$(grep -iE 'error|err!|requires' /out/last.log|head -6|tr '\n\t' '  '|cut -c1-400)" >>$R; fi; }
pkg update -y >/out/last.log 2>&1; apt-get -y $O upgrade >>/out/last.log 2>&1
apt-get install -y $O tur-repo >/dev/null 2>&1; apt-get update >/dev/null 2>&1
for p in python python-pip clang make cmake ninja rust pkg-config binutils libffi openssl golang nodejs-lts git python3.13; do I $p; done
export ANDROID_API_LEVEL=$(getprop ro.build.version.sdk 2>/dev/null); export ANDROID_API_LEVEL=${ANDROID_API_LEVEL:-24}
X(){ n=$1; shift; if timeout 2400 "$@" >/out/last.log 2>&1; then echo -e "uji\t$n\tOK\t$(tail -1 /out/last.log|cut -c1-100)" >>$R; else echo -e "uji\t$n\tGAGAL($?)\t$(tail -12 /out/last.log|tr '\n\t' '  '|tail -c 700)" >>$R; fi; }
PIP="python -m pip install --no-cache-dir --break-system-packages --extra-index-url $T"
X qianfan env CFLAGS=-march=armv8-a+crc+crypto $PIP qianfan
X qianfan-impor python -c "import qianfan; print('impor ok')"
X promptfoo bash -c "npm install -g --force promptfoo && promptfoo --version"
X tailscale bash -c "mkdir -p \$HOME/ts && cd \$HOME/ts && go mod init ts && go get tailscale.com@latest && GOFLAGS=-mod=mod GOOS=linux CGO_ENABLED=0 go build -o $PREFIX/bin/ tailscale.com/cmd/tailscale tailscale.com/cmd/tailscaled && tailscale version"
X litellm bash -c "python -m venv --system-site-packages \$HOME/vl && \$HOME/vl/bin/pip install --no-cache-dir --extra-index-url $T 'litellm[proxy]==1.106.2' && \$HOME/vl/bin/litellm --version"
