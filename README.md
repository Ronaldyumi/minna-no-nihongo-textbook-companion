# 《大家的日语》课堂伴学 · 作业版

第 2 版初级 I、II 共 50 课。包含词汇、文型、例句、会话、双人声点读、慢速和整段会话播放。每 5 课有综合复习，每册有 25 课阶段复习。本 App 不录音，不做口语评分，也不是出版社官方 App。

## 老师如何评阅
在此私有仓库的 Releases 下载评测 ZIP。完整解压后按包内说明启动。Release 链接需要登录已获本仓库访问权限的 GitHub 账号。请勿把教材、音频或包含教材的评测包转发到公共渠道。

## 源码构成
- app/：Flutter 源码、课文数据、测试与音频索引。
- materials/audio/：配套 MP3 分包，含 SHA-256 清单。音频为本机合成，不是出版社官方录音。音源署名见 app/web/mnn_audio/。
- materials/edition-2/：用户提供的 50 份 PDF 与 SHA-256 清单，仅用于本次私有课程评阅。仓库软件许可证不涵盖教材或第三方素材。
- 与 100 课原创 App 的公开测试仓库独立，请勿推送到该公开仓库。

若需要从源码构建，先将 materials/audio/ 下全部 ZIP 解压至 app/web/mnn_audio/（MP3 直接放在文件夹中）。评测 Release 已内置音频，不需另外解压音频分包。

从 app/ 运行 flutter pub get、flutter test、flutter build web --no-wasm-dry-run --no-web-resources-cdn。网页构建须使用本地 HTTP 服务打开，不要直接双击 index.html。

## Audio credits

Japanese synthetic audio: VOICEVOX Nemo (Female 1 and Male 1). The voice engine is not included.
https://voicevox.hiroshiba.jp/nemo/term/
