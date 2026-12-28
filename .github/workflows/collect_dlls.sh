set -x -e o pipefail


ntldd -R ./hyper*.exe "$(which SDL2.dll)" "$(which SDL3.dll)"
ntldd -R ./hyper*.exe "$(which SDL2.dll)" "$(which SDL3.dll)" | sed -En 's/^.*=> (.*) \(0x.*\)$/\1/p' | while IFS= read -r dll; do
  if [[ "$dll" == "$MSYS2_LOCATION"* ]]; then
    cp "$dll" .
  fi
done
cp "$(which SDL2.dll)" "$(which SDL3.dll)" .
