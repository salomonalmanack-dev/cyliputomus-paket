export DEBIAN_FRONTEND=noninteractive
R=/out/hasil.tsv; T=https://termux-user-repository.github.io/pypi/
I(){ if timeout 900 apt-get install -y -o Dpkg::Options::=--force-confold $1 >/out/last.log 2>&1; then echo -e "pkg\t$1\tOK" >>$R; else echo -e "pkg\t$1\tGAGAL" >>$R; fi; }
P(){ for mode in "--only-binary=:all:" ""; do if timeout 1800 python -m pip install --no-cache-dir --break-system-packages $mode --extra-index-url $T "$1" >/out/last.log 2>&1; then echo -e "pip\t$1\tOK\t$([ -z "$mode" ] && echo sumber)" >>$R; return; fi; done; echo -e "pip\t$1\tGAGAL\t$(grep -E 'ERROR|rror:' /out/last.log|head -3|tr '\n\t' '  '|cut -c1-220)" >>$R; }
pkg update -y >/out/last.log 2>&1; apt-get -y -o Dpkg::Options::=--force-confold upgrade >>/out/last.log 2>&1
apt-get install -y root-repo x11-repo tur-repo >/dev/null 2>&1; apt-get update >/dev/null 2>&1
for p in btop python python-pip clang make cmake ninja rust pkg-config binutils libffi openssl ffmpeg libzmq python-scipy python-llvmlite python-numpy python-cryptography python-grpcio python-rpds-py; do I $p; done
export ANDROID_API_LEVEL=$(getprop ro.build.version.sdk 2>/dev/null); export ANDROID_API_LEVEL=${ANDROID_API_LEVEL:-24}
for p in pydantic fastapi openai anthropic "litellm[proxy]==1.106.2" portkey-ai cloudflare google-genai cohere "mistralai!=2.4.6" groq cerebras-cloud-sdk together fireworks-ai openrouter sambanova zai-sdk qianfan perplexityai xai-sdk replicate browser-use qdrant-client llama-index-core librosa jupyter; do P "$p"; done
