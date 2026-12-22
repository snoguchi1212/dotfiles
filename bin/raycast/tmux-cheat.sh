#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title tmux Cheatsheet
# @raycast.mode fullOutput
# @raycast.packageName Documentation
# @raycast.icon 🖥️

cat << EOF
■ セッション操作
new -s <name>  : セッション作成
ls             : セッション一覧
attach -t <n>  : セッション再開
d              : デタッチ (Prefix + d)

■ ウィンドウ操作 (Prefix = Ctrl+b)
c              : 新規ウィンドウ
,              : 名前変更
n / p          : 次/前のウィンドウ
&              : ウィンドウ終了

■ ペイン操作
%              : 左右分割
"              : 上下分割
o              : ペイン切り替え
x              : ペイン終了
z              : 最大化/解除
space          : ペインのレイアウト変更
EOF
