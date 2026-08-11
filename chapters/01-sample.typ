#import "../theme/components.typ": code-block, diagram, note, tip, warning

= はじめに

この章は、B5判の本文レイアウトとモノクロ印刷を確認するためのサンプルである。
実際の書籍を作成するときは、ファイル名と内容を置き換える。

== コード

モノクロ印刷想定のため、このテンプレートでは色付きのシンタックスハイライトを無効にしている。

```typescript
type User = {
  id: bigint;
  name: string;
  createdAt: Date;
};

const findUser = async (id: bigint): Promise<User | null> => {
  return repository.findById(id);
};
```

ユーザーごとの注文数を取得するSQLを
@code-user-order-count に示す。

#code-block(
  read("../examples/sql/user-orders.sql"),
  lang: "sql",
  caption: [ユーザーごとの注文数を取得するSQL],
) <code-user-order-count>


== 表

#figure(
  table(
    columns: (1fr, 1fr, 2fr),
    [列名], [型], [説明],
    [id], [BIGINT], [主キー],
    [name], [VARCHAR], [ユーザー名],
    [created_at], [TIMESTAMP], [作成日時],
  ),
  caption: [usersテーブルの定義],
) <table-users>

@table-users に、usersテーブルの定義を示す。

== E-R図

#diagram(
  image(
    "../assets/diagrams/users-orders.svg",
    width: 70%,
    alt: "usersテーブルとordersテーブルの関係を示すE-R図",
  ),
  caption: [usersとordersの関係],
) <fig-users-orders>

@fig-users-orders は、1人のユーザーが0件以上の注文を行い、
各注文が必ず1人のユーザーに属する関係を示している。

== 数式

関係 $R(A, B, C)$ において、関数従属性 $A arrow B$ が成立すると仮定する。

== コールアウト

#note[
  `NULL`と空文字列は異なる値である。
  データベース設計では両者を明確に区別する必要がある。
]

#tip[
  SQLの性能を調査するときは、最初に実行計画を確認する。
]

#warning[
  本番環境でマイグレーションを実行する前に、
  データベースのバックアップを取得すること。
]


== 複数言語のコード

=== TypeScript

#code-block(
  read("../examples/typescript/find-user.ts"),
  lang: "typescript",
  caption: [リポジトリからユーザーを取得するTypeScriptコード],
) <code-typescript-find-user>

=== Python

#code-block(
  read("../examples/python/user.py"),
  lang: "python",
  caption: [ユーザーを表すPythonのデータクラス],
) <code-python-user>

=== Prisma

#code-block(
  read("../examples/prisma/schema.prisma"),
  lang: "prisma",
  caption: [usersとordersを表すPrismaスキーマ],
) <code-prisma-schema>

=== SQLAlchemy

#code-block(
  read("../examples/sqlalchemy/models.py"),
  lang: "python",
  caption: [usersとordersを表すSQLAlchemyモデル],
) <code-sqlalchemy-models>
