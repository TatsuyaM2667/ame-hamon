# ame-hamon

Stream the spectrum of the playing audio, one line per frame.

今鳴っている音のスペクトラムを 1 行ずつ流す小さなコマンド(Odin。cava の代わり)。

- 動くところ: PulseAudio か PipeWire(pipewire-pulse)のある Linux・FreeBSD
- 1 つのことだけをして、標準入出力でやりとりします(Unix の考え方)。どのデスクトップ・スクリプト・バーからも使えます。[SeoritsuOS](https://github.com/TatsuyaM2667/SeoritsuOS)(旧名 ame-shell)から切り出したもので、SeoritsuOS は要りません。

## 使い方

```text
ame-hamon: 今鳴っている音を周波数ごとの棒の高さにして、1 行ずつ流す(cava の代わり)。
名前は波紋(はもん)から。雨粒が水面に広げる輪のように、音を広げて見せる。

  ame-hamon [-b 本数]     1 行 = 棒の高さ(0〜1000)を ';' でつないだもの(cava の raw ascii と同じ形)

音は PulseAudio の録音の口(PipeWire なら pipewire-pulse)の @DEFAULT_MONITOR@ から、libpulse-simple を実行時に読んで取る。
計算: 窓をかけて FFT(anim/fft.odin。ame-shell と同じもの)、50Hz〜12kHz を対数で分け、dB にして最近の大きい音で
自動でそろえる。上がるときはすぐ、下がるときはなめらかに。1 秒に約 60 行。
全部 0 の行は続けて出さない(無音のとき、読む側を起こさない)。
終了コード: 0 読む側が閉じた / 1 音を取り込めない
```

## 入れ方

Arch Linux(AUR):

```sh
yay -S ame-hamon-git
```

ほかの OS(ソースから):

```sh
git clone https://github.com/TatsuyaM2667/ame-hamon.git && cd ame-hamon
sh build.sh   # ./ame-hamon
odin test .
install -Dm755 ame-hamon ~/.local/bin/ame-hamon   # FreeBSD では install -m755
```

- 作るのに要るもの: Odin dev-2026-11a 以降(libpulse などは実行時に読むので、開発用のパッケージは要らない)
- 実行に要るもの: `libpulse-simple`

## このリポジトリについて

正本は SeoritsuOS の `odin/ame-hamon/main.odin` です。このリポジトリは `scripts/split-repos.sh` が生成して同期しています。直したいところがあれば SeoritsuOS の方へお願いします。

ライセンス: GPL-3.0(SeoritsuOS と同じ)
