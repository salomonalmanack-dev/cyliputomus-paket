export DEBIAN_FRONTEND=noninteractive
R=/out/hasil.tsv; T=https://termux-user-repository.github.io/pypi/
O="-o Dpkg::Options::=--force-confold"
I(){ if timeout 900 apt-get install -y $O $1 >/out/last.log 2>&1; then echo -e "pkg\t$1\tOK" >>$R; else echo -e "pkg\t$1\tGAGAL" >>$R; fi; }
X(){ n=$1; shift; if timeout 2400 "$@" >/out/last.log 2>&1; then echo -e "uji\t$n\tOK" >>$R; else echo -e "uji\t$n\tGAGAL\t$(grep -iE 'error|err!|requires' /out/last.log|head -6|tr '\n\t' '  '|cut -c1-400)" >>$R; fi; }
pkg update -y >/out/last.log 2>&1; apt-get -y $O upgrade >>/out/last.log 2>&1
apt-get install -y $O tur-repo >/dev/null 2>&1; apt-get update >/dev/null 2>&1
for p in python python-pip clang make cmake ninja rust pkg-config binutils libffi openssl golang nodejs-lts git python3.13 termux-exec; do I $p; done
export ANDROID_API_LEVEL=$(getprop ro.build.version.sdk 2>/dev/null); export ANDROID_API_LEVEL=${ANDROID_API_LEVEL:-24}
PIP="python -m pip install --no-cache-dir --break-system-packages --extra-index-url $T"
X qianfan env CFLAGS=-march=armv8-a+crc $PIP qianfan
X jupyter $PIP jupyter
grep -q '^uji.jupyter.OK' $R || X jupyter-alt $PIP "nbconvert<7.17" jupyter
X litellm-venv bash -c "python3.13 -m venv \$HOME/venv-litellm && \$HOME/venv-litellm/bin/pip install --no-cache-dir --extra-index-url $T 'litellm[proxy]==1.106.2' && \$HOME/venv-litellm/bin/litellm --version"
X tailscale env GOOS=linux CGO_ENABLED=0 go build -o $PREFIX/bin/ tailscale.com/cmd/tailscale
mkdir -p $HOME/ts && cd $HOME/ts && go mod init ts >/dev/null 2>&1
X tailscale-linux bash -c "go get tailscale.com@latest && GOOS=linux CGO_ENABLED=0 go build -o $PREFIX/bin/tailscale tailscale.com/cmd/tailscale && GOOS=linux CGO_ENABLED=0 go build -o $PREFIX/bin/tailscaled tailscale.com/cmd/tailscaled && tailscale version"
cd $HOME
X promptfoo npm install -g promptfoo
grep -q '^uji.promptfoo.OK' $R || X promptfoo-tanpa-opsional npm install -g --omit=optional promptfoo
