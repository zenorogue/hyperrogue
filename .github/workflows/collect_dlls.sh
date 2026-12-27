set -x -e o pipefail


ntldd -R ./hyper*.exe
ntldd -R ./hyper*.exe | sed -En 's/^.*=> (.*) \(0x.*\)$/\1/p' | while IFS= read -r dll; do
  if [[ "$dll" == "$MSYS2_LOCATION"* ]]; then
    cp "$dll" .
  fi
done
