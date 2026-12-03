# 4Dストレッチ予約表（KGF）

35人・7グループの4Dストレッチマシン利用予約と月額精算（1回500円）。
データは体調管理アプリと同じSupabaseプロジェクト（athelete-tracker）に保存。ログインなし。

## 公開手順
1. Supabase の SQL Editor で `setup.sql` を1回実行
2. このフォルダの中身を GitHub リポジトリ（例：hato-ux/kgf-stretch）にアップロード
3. Settings → Pages → Branch: main / root で公開
4. スマホで開き「ホーム画面に追加」

## ファイル
- index.html … アプリ本体
- manifest.webmanifest / sw.js / icon-*.png … ホーム画面アプリ用
- setup.sql … テーブル作成（stretch_meta, stretch_marks）
