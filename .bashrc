export PATH=$HOME/.progate/bin:$PATH
export IS_SIM=ON
export CPLUS_INCLUDE_PATH=/opt/homebrew/include:$CPLUS_INCLUDE_PATH
export CPPYGEN_LIBCLANG_PATH=/opt/homebrew/opt/llvm/lib/libclang.dylib
export CC=/opt/homebrew/opt/llvm/bin/clang
export CXX=/opt/homebrew/opt/llvm/bin/clang++
. "$HOME/.cargo/env"

. "$HOME/.local/bin/env"
