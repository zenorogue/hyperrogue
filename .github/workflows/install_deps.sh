set -x -e o pipefail


if [[ "$RUNNER_ARCH" == "ARM64" ]]; then
  GH_ENVIRONMENT_PREFIX="/clangarm64"
  GH_PACBOY_SUFFIX="a"
else
  GH_ENVIRONMENT_PREFIX="/ucrt64"
  GH_PACBOY_SUFFIX="u"
fi

GH_DEPS_UBUNTU="$GH_COMPILER libsdl1.2-dev libsdl-ttf2.0-dev libsdl-gfx1.2-dev libsdl-mixer1.2-dev"
GH_DEPS_MACOS="sdl sdl_gfx sdl_mixer sdl_ttf"
GH_DEPS_MINGW64="$GH_COMPILER:$GH_PACBOY_SUFFIX SDL:$GH_PACBOY_SUFFIX sdl-ttf:$GH_PACBOY_SUFFIX sdl-gfx:$GH_PACBOY_SUFFIX sdl-mixer:$GH_PACBOY_SUFFIX make gdb:$GH_PACBOY_SUFFIX ntldd:$GH_PACBOY_SUFFIX"

if [[ "$GH_HYP_GLEW" == "glew_1" ]]; then
  GH_DEPS_UBUNTU+=" libglew-dev"
  GH_DEPS_MACOS+=" glew"
  GH_DEPS_MINGW64+=" glew:$GH_PACBOY_SUFFIX"
fi

if [[ "$GH_HYP_PNG" == "png_1" ]]; then
  GH_DEPS_UBUNTU+=" libpng-dev"
  GH_DEPS_MACOS+=" libpng"
  GH_DEPS_MINGW64+=" libpng:$GH_PACBOY_SUFFIX"
fi

if [[ "$GH_OS" == "ubuntu-latest" ]]; then
  sudo apt-get update
  sudo apt-get -y install $GH_DEPS_UBUNTU
elif [[ "$GH_OS" == "macos-latest" ]]; then
  brew update
  # macos-latest already has both gcc and clang
  brew install $GH_DEPS_MACOS
  # work around https://stackoverflow.com/questions/51034399/ for now
  (cd /usr/local/include && ln -sf SDL/SDL.h)
elif [[ "$RUNNER_OS" == "Windows" ]]; then
  pacboy -Sy --noconfirm --needed $GH_DEPS_MINGW64
  sed -i'.orig' 's/<SDL.h>/"SDL.h"/' $GH_ENVIRONMENT_PREFIX/include/SDL/SDL_gfxPrimitives.h
else
  echo 'unknown OS'
  exit 1
fi
