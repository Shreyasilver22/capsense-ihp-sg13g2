#!/bin/bash
# Installs the exact open-source tools and the PDK used for this chip.   tools/setup.sh [folder]   (default ~/capsense-tools)
# Ubuntu 24.04 x86-64, about 20 GB of free disk while building, 6 GB after with CLEAN=1.  Re-running continues where it stopped.  Result: <folder>/env.sh
set -eo pipefail; H=$(dirname "$(readlink -f "$0")"); T=$(readlink -m "${1:-$HOME/capsense-tools}"); J=${JOBS:-$(nproc)}
mkdir -p $T/{src,stamp,log,bin}; cd $T
step(){ [ -e stamp/$1 ] && { echo "ok    $1 (already done)"; return; }; echo "start $1"; local t=$SECONDS
        set +e; ( set -eo pipefail; cd $T; do_$1 ) >log/$1.log 2>&1; local rc=$?; set -e      # not "|| ...": that would switch set -e off inside
        [ $rc = 0 ] || { echo "FAILED $1, see $T/log/$1.log"; tail -15 log/$1.log; exit 1; }; touch stamp/$1; echo "ok    $1 ($((SECONDS-t)) s)"; }
# src <name> <url> <commit>: exact commit, no history
src(){ [ -d src/$1/.git ] || git init -q src/$1; git -C src/$1 fetch -q --depth 1 $2 $3; git -C src/$1 checkout -q -f FETCH_HEAD; [ "$(git -C src/$1 rev-parse HEAD)" = $3 ]; }

do_apt(){ S=$([ $(id -u) = 0 ] || echo sudo); $S apt-get update -q; $S env DEBIAN_FRONTEND=noninteractive apt-get install -yq --no-install-recommends \
  build-essential git curl ca-certificates bzip2 time autoconf automake libtool bison flex gperf m4 tcsh python3 \
  tcl-dev tk-dev libx11-dev libxaw7-dev libxmu-dev libxext-dev libxft-dev libreadline-dev libfftw3-dev libsuitesparse-dev \
  llvm-18-dev clang-18 libclang-18-dev lld-18 libpolly-18-dev libzstd-dev ruby ruby-dev qtbase5-dev qtbase5-dev-tools qt5-qmake \
  libcurl4-openssl-dev libexpat1-dev libpng-dev zlib1g-dev xschem libgl1 libegl1; }
do_conda(){ curl -sSfLo mm.tar.bz2 https://conda.anaconda.org/conda-forge/linux-64/micromamba-2.10.0-1.tar.bz2
  echo "ac4e93e4e20c41525042e7c789efc6a3a615a954dfed52afebe83ddafe4199ad  mm.tar.bz2" | sha256sum -c; tar xjf mm.tar.bz2 bin/micromamba
  for e in eda ord2 py310; do bin/micromamba -r $T/mm create -yq -n $e --file $H/lock/$e.txt; done; }              # KLayout module, Yosys, Netgen, Icarus, Python
do_openroad(){ f=openroad-2.0_12381_g01bba3695-20240223_100318_py310.tar.bz2; curl -sSfLO https://conda.anaconda.org/litex-hub/linux-64/$f
  echo "eec732b98330fc932e49c35e0be9b3c7  $f" | md5sum -c; mkdir -p ordpkg; tar xjf $f -C ordpkg; cp ordpkg/bin/openroad mm/envs/ord2/bin/
  [ -d src/boost ] || git clone -q --depth 1 --recurse-submodules --shallow-submodules -j4 -b boost-1.73.0 https://github.com/boostorg/boost src/boost     # the package needs Boost 1.73
  cd src/boost; ./bootstrap.sh --with-libraries=serialization,thread; ./b2 -j$J --prefix=$T/boostinst link=shared variant=release install
  cat > $T/bin/openroad <<X
#!/bin/bash
export LD_LIBRARY_PATH=$T/boostinst/lib:$T/mm/envs/ord2/lib:$T/mm/envs/py310/lib PYTHONHOME=$T/mm/envs/py310 QT_QPA_PLATFORM=offscreen
exec $T/mm/envs/ord2/bin/openroad "\$@"
X
  chmod +x $T/bin/openroad; $T/bin/openroad -version; }
do_ngspice(){ src ngspice https://github.com/ngspice/ngspice 69fd6d4793d81182fc66ae090076c4e0d07fed84; cd src/ngspice; ./autogen.sh; mkdir -p rel; cd rel
  ../configure --prefix=$T/ngspice --enable-osdi --enable-xspice --enable-cider=no --with-readline=yes --disable-debug --without-x --enable-klu CFLAGS=-O3
  make -j$J; make install; ln -sf $T/ngspice/bin/ngspice $T/bin/; }
do_magic(){ src magic https://github.com/RTimothyEdwards/magic 053bb638b299ae7f7c254b6696940c1704573349; cd src/magic; ./configure --prefix=$T/magic; make -j$J; make install; ln -sf $T/magic/bin/magic $T/bin/; }
do_openvaf(){ bin/micromamba -r $T/mm create -yq -n rust -c conda-forge --override-channels "rust=1.97.0"; src openvaf https://github.com/OpenVAF/OpenVAF-Reloaded c73ac1ee6a70833da50a8739cd36228244d2b7a2
  cd src/openvaf; export LLVM_SYS_181_PREFIX=/usr/lib/llvm-18 CARGO_HOME=$T/cargo PATH=/usr/lib/llvm-18/bin:$T/mm/envs/rust/bin:$PATH
  CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=cc cargo build --release --features llvm18 --bin openvaf-r; cp target/release/openvaf-r $T/bin/; }
# KLayout 0.30.9 without Qt but with Ruby, for the official DRC and LVS decks (the conda package has no Ruby)
do_klayout(){ src klayout https://github.com/KLayout/klayout 6270877110ef808dd442fd2244164cec06a7b10e; cd src/klayout
  ./build.sh -qmake /usr/lib/qt5/bin/qmake -ruby /usr/bin/ruby -nopython -without-qt -nolibgit2 -libcurl -libexpat -libpng -build $T/kl-build -bin $T/klayout-ruby -option -j$J
  $T/mm/envs/eda/bin/python $H/klayout_batch/install.py $T/src/klayout $T; }
do_pdk(){ C=e73adb4045731ddec21634146d536380057f6a26; [ -d IHP-Open-PDK/.git ] || git init -q IHP-Open-PDK; cd IHP-Open-PDK
  git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/IHP-GmbH/IHP-Open-PDK; git fetch -q --depth 1 origin $C; git checkout -q -f $C
  P=ihp-sg13g2/libs.tech/klayout/python; git submodule update -q --init $P/pycell4klayout-api $P/pypreprocessor
  cd ihp-sg13g2/libs.tech/verilog-a; PATH=$T/bin:/usr/lib/llvm-18/bin:$PATH ./openvaf-compile-va.sh; ls -la ../ngspice/osdi/psp103.osdi; }
for s in $([ -n "$NOAPT" ] || echo apt) conda openroad ngspice magic openvaf klayout pdk; do step $s; done
[ -z "$CLEAN" ] || rm -rf src kl-build ordpkg cargo mm/pkgs mm/envs/rust *.bz2      # CLEAN=1: drop sources and build folders
cat > env.sh <<X
export PDK_ROOT=$T/IHP-Open-PDK PY=$T/mm/envs/eda/bin/python OPENROAD=$T/bin/openroad MAGIC=$T/bin/magic NGSPICE=$T/bin/ngspice
export NETGEN=$T/mm/envs/eda/bin/netgen YOSYS=$T/mm/envs/eda/bin/yosys KLAYOUT_GUI=$T/mm/envs/eda/bin/klayout PATH=$T/bin:$T/mm/envs/eda/bin:\$PATH
X
echo "done.  Now:  source $T/env.sh && make reproduce"
