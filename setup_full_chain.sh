#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOWNLOADS="$ROOT_DIR/downloads"
TOOLS="$ROOT_DIR/tools_local"
SYSROOT="$TOOLS/sysroot"
QEMU_VERSION="10.2.3"
QEMU_SRC="$TOOLS/qemu-$QEMU_VERSION"
QEMU_BUILD="$TOOLS/qemu-build"

mkdir -p "$DOWNLOADS" "$TOOLS" "$SYSROOT"

download_deb() {
  local pkg="$1"
  if ! ls "$DOWNLOADS/${pkg}_"*.deb >/dev/null 2>&1; then
    (cd "$DOWNLOADS" && apt-get download "$pkg")
  fi
}

extract_debs() {
  local pattern="$1"
  for deb in $DOWNLOADS/$pattern; do
    dpkg-deb -x "$deb" "$SYSROOT"
  done
}

echo "[1/6] Fetching local build dependencies"
download_deb libglib2.0-dev
download_deb libgio-2.0-dev
download_deb libglib2.0-bin
download_deb libglib2.0-dev-bin
download_deb libglib2.0-0t64
download_deb girepository-tools
download_deb libpixman-1-dev
download_deb zlib1g-dev
download_deb libpcre2-dev
download_deb libsysprof-capture-4-dev
download_deb python3.14-venv
download_deb python3-pip-whl
download_deb python3-setuptools-whl

extract_debs "*.deb"

echo "[2/6] Fetching QEMU and RISC-V musl cross toolchain"
if [ ! -f "$DOWNLOADS/qemu-$QEMU_VERSION.tar.xz" ]; then
  wget -O "$DOWNLOADS/qemu-$QEMU_VERSION.tar.xz" "https://download.qemu.org/qemu-$QEMU_VERSION.tar.xz"
fi
if [ ! -f "$DOWNLOADS/riscv64-linux-musl-cross.tgz" ]; then
  wget -O "$DOWNLOADS/riscv64-linux-musl-cross.tgz" "https://musl.cc/riscv64-linux-musl-cross.tgz"
fi

echo "[3/6] Preparing Python wrapper for QEMU configure"
python_ensurepip="$SYSROOT/usr/lib/python3.14/ensurepip/__init__.py"
if ! rg -q CODEX_LOCAL_PYTHON_WHEEL_DIR "$python_ensurepip"; then
  python3 - "$python_ensurepip" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
text = path.read_text()
old = "_pkg_dir = sysconfig.get_config_var('WHEEL_PKG_DIR')\n"
new = "_pkg_dir = os.environ.get('CODEX_LOCAL_PYTHON_WHEEL_DIR') or sysconfig.get_config_var('WHEEL_PKG_DIR')\n"
path.write_text(text.replace(old, new))
PY
fi

cat > "$TOOLS/python-local" <<EOF
#!/usr/bin/env bash
ROOT="$SYSROOT"
export PYTHONPATH="\$ROOT/usr/lib/python3.14:\$ROOT/usr/share/python-wheels/pip-25.1.1-py3-none-any.whl:\$ROOT/usr/share/python-wheels/setuptools-78.1.1-py3-none-any.whl\${PYTHONPATH:+:\$PYTHONPATH}"
export CODEX_LOCAL_PYTHON_WHEEL_DIR="\$ROOT/usr/share/python-wheels"
exec /usr/bin/python3 "\$@"
EOF
chmod +x "$TOOLS/python-local"

echo "[4/6] Extracting and patching QEMU source"
if [ ! -d "$QEMU_SRC" ]; then
  (cd "$TOOLS" && tar -xf "$DOWNLOADS/qemu-$QEMU_VERSION.tar.xz")
fi
mkvenv="$QEMU_SRC/python/scripts/mkvenv.py"
if ! rg -q CODEX_LOCAL_ENSUREPIP "$mkvenv"; then
  python3 - "$mkvenv" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
text = path.read_text()
needle = """    def create(self, env_dir: DirType) -> None:
        logger.debug("create(env_dir=%s)", env_dir)
        super().create(env_dir)
        assert self._context is not None
        self.post_post_setup(self._context)
"""
insert = needle + """
    def post_setup(self, context: SimpleNamespace) -> None:
        local_ensurepip = os.environ.get("CODEX_LOCAL_ENSUREPIP")
        if local_ensurepip:
            dst = os.path.join(self.compute_venv_libpath(context), "ensurepip")
            shutil.copytree(local_ensurepip, dst, dirs_exist_ok=True)
        super().post_setup(context)
"""
path.write_text(text.replace(needle, insert))
PY
fi

echo "[5/6] Configuring and building QEMU riscv64-linux-user with plugins"
mkdir -p "$QEMU_BUILD"
(
  cd "$QEMU_BUILD"
  PYTHONPATH="$SYSROOT/usr/lib/python3.14:$SYSROOT/usr/share/python-wheels/pip-25.1.1-py3-none-any.whl:$SYSROOT/usr/share/python-wheels/setuptools-78.1.1-py3-none-any.whl" \
  CODEX_LOCAL_PYTHON_WHEEL_DIR="$SYSROOT/usr/share/python-wheels" \
  CODEX_LOCAL_ENSUREPIP="$SYSROOT/usr/lib/python3.14/ensurepip" \
  PKG_CONFIG_SYSROOT_DIR="$SYSROOT" \
  PKG_CONFIG_LIBDIR="$SYSROOT/usr/lib/x86_64-linux-gnu/pkgconfig" \
  LD_LIBRARY_PATH="$SYSROOT/usr/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" \
  "$QEMU_SRC/configure" \
    --python="$TOOLS/python-local" \
    --target-list=riscv64-linux-user \
    --enable-plugins \
    --disable-system \
    --disable-tools \
    --disable-docs \
    --disable-gtk \
    --disable-sdl \
    --disable-vnc \
    --disable-curses \
    --disable-slirp \
    --disable-capstone \
    --disable-bpf \
    --disable-guest-agent \
    --disable-debug-info \
    --prefix="$TOOLS/qemu-plugin"
  LD_LIBRARY_PATH="$SYSROOT/usr/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" ninja -j2 qemu-riscv64
)

echo "[6/6] Extracting RISC-V cross compiler"
if [ ! -d "$TOOLS/riscv64-linux-musl-cross" ]; then
  (cd "$TOOLS" && tar -xzf "$DOWNLOADS/riscv64-linux-musl-cross.tgz")
fi

echo "Done."
echo "QEMU: $QEMU_BUILD/qemu-riscv64"
echo "GCC : $TOOLS/riscv64-linux-musl-cross/bin/riscv64-linux-musl-gcc"
