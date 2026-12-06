set -e
CF=$(python -c "import edge_tts,os;print(os.path.dirname(edge_tts.__file__))")/communicate.py
sed -i "s/audio-24khz-48kbitrate-mono-mp3/audio-24khz-96kbitrate-mono-mp3/" $CF
tts(){ for k in 1 2 3 4 5; do edge-tts "$@" && return 0; echo retry $k; sleep $((k*3)); done; return 1; }
rm -rf out; mkdir -p out
i=0
while IFS= read -r line; do
  [ -z "$line" ] && continue
  i=$((i+1)); n=$(printf "%02d" $i)
  tts --voice tr-TR-EmelNeural --pitch=-7Hz --rate=-10% --text "$line" --write-media out/l$n.mp3
done < script.txt
