# json_test01

新しいFlutterプロジェクトです。

## 概要

このプロジェクトは、Flutterアプリで`json_serializable`パッケージとDTO（Data Transfer Object）パターンを使用する方法を示すデモアプリケーションです。

このアプリはシンプルなUIを備えており、ボタンを押すとAPIからユーザーデータを取得する処理をシミュレートし、その結果を画面に表示します。

## 依存関係

JSONシリアライズをサポートするために、以下の依存関係が`pubspec.yaml`に追加されました。

- `json_annotation`: `json_serializable`用のアノテーションを提供します。
- `build_runner`: コードを生成するためのツールです。
- `json_serializable`: JSONのシリアライズおよびデシリアライズのロジックを作成するコードジェネレーターです。

## コード生成

このプロジェクトでは`json_serializable`を使用して、JSON変換のためのコードを自動生成します。DTOクラスに変更を加えた後、ターミナルで以下のコマンドを実行して、必要なファイルを再生成する必要があります。

```bash
flutter pub run build_runner build
```

これにより、シリアライズロジックを含む`main.g.dart`ファイルが生成または更新されます。

## 実行方法

1.  Flutterがインストールされていることを確認してください。
2.  `flutter pub get`を実行して、依存関係をインストールします。
3.  上記のコード生成コマンドを実行します。
4.  `flutter run`を使用してアプリを実行します。

アプリにはボタンが表示されます。ボタンをタップすると、ネットワークリクエストがシミュレートされ、モックのユーザーデータが表示されます。

## Flutterを始める

このプロジェクトは、Flutterアプリケーションの出発点です。

これが最初のFlutterプロジェクトである場合に役立ついくつかのリソース：

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

Flutter開発を始めるためのヘルプについては、チュートリアル、サンプル、モバイル開発に関するガイダンス、および完全なAPIリファレンスを提供する
[オンラインドキュメント](https://docs.flutter.dev/)をご覧ください。
