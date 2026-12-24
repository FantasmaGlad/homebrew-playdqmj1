<p align="center">
  <img src="cover.png" width="240" alt="ドラゴンクエストモンスターズ ジョーカーのパッケージ画像">
</p>

<h1 align="center">homebrew-playdqmj1</h1>

<p align="center">
  <a href="../README.md">English</a> · <a href="README.fr.md">Français</a> · <b>日本語</b>
</p>

<p align="center">
  PlayDQMJ1 クライアントの Homebrew Cask です。
</p>

<p align="center">
  対応済み：お持ちの ROM の読み込み、モデル表示、音楽再生、設定。<br>
  未対応：バトル、探索、セーブ。<br>
  予定：バトル、一人用のゲーム、オンライン対戦、リプレイ。
</p>

<p align="center">
  <a href="https://packages.dqmj1.wiki/ja/"><b>packages.dqmj1.wiki</b></a> ·
  <a href="https://play.dqmj1.wiki/ja/"><b>ビューアを開く</b></a> ·
  <a href="https://security.dqmj1.wiki/ja/">セキュリティ</a>
</p>

<p align="center">
  <a href="https://codeberg.org/FantasmaGlad/homebrew-playdqmj1"><picture><source media="(prefers-color-scheme: dark)" srcset="icons/codeberg-white.svg"><img src="icons/codeberg.svg" width="16" height="16" valign="middle" alt="Codeberg"></picture></a>&nbsp;バックアップ：<a href="https://codeberg.org/FantasmaGlad/homebrew-playdqmj1">codeberg.org/FantasmaGlad/homebrew-playdqmj1</a>
</p>

<p align="center">
  <a href="https://github.com/FantasmaGlad/homebrew-playdqmj1/actions/workflows/ci.yml"><img src="https://github.com/FantasmaGlad/homebrew-playdqmj1/actions/workflows/ci.yml/badge.svg?branch=main" alt="CI"></a>
  <a href="../LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue" alt="ライセンス：MIT"></a>
</p>

## インストール

| <img src="icons/homebrew.svg" width="20" height="20" valign="middle" alt="Homebrew">&nbsp;**Homebrew** | <img src="icons/apple.svg" width="20" height="20" valign="middle" alt="Apple">&nbsp;**macOS&nbsp;14.2 以降、ARM64 と x86_64** |
| :--- | :--- |
| インストール | `brew install --cask fantasmaglad/playdqmj1/playdqmj1` |
| 更新 | `brew upgrade --cask fantasmaglad/playdqmj1/playdqmj1` |
| 削除 | `brew uninstall --cask fantasmaglad/playdqmj1/playdqmj1` |

`--cask` の後に `--zap` を付けると、設定も削除されます。このアプリには Apple の署名がありません。バージョンごとの初回起動は macOS に拒否されるため、システム設定で[「このまま開く」](https://support.apple.com/ja-jp/102445)を選んでください。

## 開発に参加する

はじめに[貢献ガイド](CONTRIBUTING.md)と[行動規範](CODE_OF_CONDUCT.md)（英語）をお読みください。

## 関連リポジトリ

| リポジトリ | 内容 |
| :--- | :--- |
| [playdqmj1-client](https://github.com/FantasmaGlad/playdqmj1-client) | パソコンとブラウザ用のクライアント |
| [playdqmj1-web](https://github.com/FantasmaGlad/playdqmj1-web) | [play.dqmj1.wiki](https://play.dqmj1.wiki/ja/) |
| [playdqmj1-server](https://github.com/FantasmaGlad/playdqmj1-server) | 対戦サーバーと公開 API |
| [playdqmj1-core](https://github.com/FantasmaGlad/playdqmj1-core) | データ形式、バトル、通信プロトコル |
| [playdqmj1-reverse](https://github.com/FantasmaGlad/playdqmj1-reverse) | ROM 用ツールと検証 |
| [playdqmj1-decomp](https://github.com/FantasmaGlad/playdqmj1-decomp) | [reverse.dqmj1.wiki](https://reverse.dqmj1.wiki/ja/) |
| [playdqmj1-music](https://github.com/FantasmaGlad/playdqmj1-music) | [music.dqmj1.wiki](https://music.dqmj1.wiki/ja/) |
| [playdqmj1-packages](https://github.com/FantasmaGlad/playdqmj1-packages) | [packages.dqmj1.wiki](https://packages.dqmj1.wiki/ja/) |
| [playdqmj1-security](https://github.com/FantasmaGlad/playdqmj1-security) | 脆弱性の報告とリリース鍵 |
| [playdqmj1-wiki](https://github.com/FantasmaGlad/playdqmj1-wiki) | [dqmj1.wiki](https://dqmj1.wiki/ja/) |

## ライセンス

MIT：[LICENSE](../LICENSE)。パッケージ画像とゲーム『ドラゴンクエストモンスターズ ジョーカー』は、このライセンスの対象外です。その権利と音楽の権利は、すべて ARMOR PROJECT、BIRD STUDIO、SQUARE ENIX、SUGIYAMA KOBO に帰属します。PlayDQMJ1 はファンによる非公式のプロジェクトであり、SQUARE ENIX とは関係ありません。各ロゴの権利は、それぞれの所有者に帰属します。
