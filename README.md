# フル阪 (FullHan)

大阪大学の学生向けに、時間割・課題情報をまとめて確認できる iOS / Android アプリです。  
KOAN（講義情報）と CLE（課題情報）の ICS カレンダーを取得・表示し、締切通知もサポートします。

## 制作背景

大学入学当初、**講義の教室・休講情報（KOAN）** と **課題の締切情報（CLE）** を別々のウェブサイトで毎回ログインして確認する必要があり、非常に不便さを感じていました。

その後、KOAN と CLE が ICS 形式のカレンダー連携機能を提供していることを知り、  
「これらを一元管理できるアプリを作れば、同じ課題を抱える学生の役に立てる」と考え、開発を決意しました。

また本プロジェクトは **Flutter の学習目的** も兼ねており、学習開始直後の 2024 年 5 月から開発を開始。  
その後、複数回のリファクタリングを経て、2025 年 4 月に **v1.0.0** をリリースしました。

## 主な機能

- **ホーム画面** — 今日の時間割と課題を一覧表示
- **時間割画面** — 日ごと・週ごと表示の切り替え、スワイプで日付移動
- **課題画面** — 日付選択で課題一覧を確認、スワイプで日付移動
- **プッシュ通知** — 授業開始・課題締切の 10 分前 / 1 時間前 / 12 時間前に通知
- **Apple Watch 連携** — 今日の時間割データを Watch に送信
- **オフラインキャッシュ** — 直近のカレンダーデータを SharedPreferences にキャッシュ（30 分有効）
- **レガシーデータ移行** — v1.0.1 以前の設定フォーマットを自動マイグレーション

## 技術スタック

| カテゴリ | 採用技術 | 選定理由 |
|---|---|---|
| UI フレームワーク | Flutter (Material 3) | iOS / Android をシングルコードベースで開発できる。学習コストを一本化するため採用 |
| 状態管理 | Riverpod (hooks_riverpod + riverpod_annotation) | 依存関係の注入が明示的で見通しがよく、コード生成によりボイラープレートを削減できるため採用 |
| ナビゲーション | auto_route | ルート定義をコード生成で型安全に管理でき、ルートガードも宣言的に書けるため採用 |
| モデル生成 | Freezed + json_serializable | イミュータブルなモデルクラスと JSON シリアライズをコード生成で一元管理できるため採用 |
| HTTP クライアント | Dio | `http` パッケージと比較してエラー型（`DioException`）が構造化されており、catch 時のエラー処理が書きやすいため採用 |
| カレンダー解析 | icalendar_parser | ICS フォーマットを Dart で解析するための実績あるパッケージ。代替がほぼないため採用 |
| 通知 | flutter_local_notifications | iOS / Android 両プラットフォームのローカル通知を統一 API で扱えるため採用 |
| バックグラウンド処理 | background_fetch | アプリ終了後も一定間隔でバックグラウンドタスクを実行でき、通知の定期更新に必要なため採用 |
| Watch 連携 | flutter_watch_os_connectivity | Flutter から WatchOS への通信を抽象化するパッケージ。Apple Watch 対応に必要なため採用 |
| 永続化 | shared_preferences | 設定・カレンダーキャッシュなどシンプルな KVS が要件に合致しており、導入コストが低いため採用 |
| 分析 | Firebase Analytics | 画面遷移のログを自動収集し、どの画面がよく使われるか把握するために採用 |

## アーキテクチャ

レイヤードアーキテクチャ + Feature 分割を採用しています。

```
lib/
├── features/          # 横断的な機能 (通知, バックグラウンド, Watch 連携)
├── models/            # ドメインモデル (app_entity) と API レスポンス (dto_entity)
├── repositories/      # データ取得・キャッシュ管理
├── use_cases/         # ビジネスロジック (日付フィルタリング、重複排除など)
├── services/          # 外部サービス薄ラッパー (Dio, SharedPreferences, 通知)
├── providers/         # Riverpod プロバイダの集約
├── screens/           # 各画面 (page.dart + view_model.dart)
│   └── components/    # 共通 Widget
├── router/            # auto_route 設定 + AuthGuard
└── utils/             # Result 型、DateFormatter など
```

データフロー: `Screen → ViewModel → UseCase → Repository → Service`

## セットアップ

### 前提条件

- Flutter SDK (FVM 推奨: `.fvmrc` 参照)
- Firebase プロジェクト（`google-services.json` / `GoogleService-Info.plist` が必要）

### 手順

```bash
# リポジトリをクローン
git clone <repository-url>
cd fullhan

# FVM を使用する場合
fvm install
fvm flutter pub get

# FVM を使用しない場合
flutter pub get

# コード生成 (Freezed / Riverpod / auto_route)
dart run build_runner build --delete-conflicting-outputs
```

### アプリの使い方

1. アプリを起動するとオンボーディング画面が表示されます
2. KOAN の ICS 連携 URL を設定してください  
   （KOAN → メニュー → カレンダー連携 → Google カレンダー連携 URL）
3. CLE の ICS 連携 URL を設定してください  
   （CLE → カレンダー → 設定 → ICS フィード URL）
4. 設定完了後、ホーム画面に遷移します

## ライセンス

© 2025 ぽぽらす / Supported by ぽちぽちのつどい
