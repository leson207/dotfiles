shopt -s nullglob

for f in /usr/bin/uu-*; do
    name=${f##*/}
    ln -sf "$f" "$HOME/.local/bin/${name#uu-}"
done

shopt -u nullglob
