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

```sql
SELECT
  users.id,
  users.name,
  COUNT(orders.id) AS order_count
FROM users
LEFT JOIN orders ON orders.user_id = users.id
GROUP BY users.id, users.name;
```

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

#figure(
  image(
    "../assets/diagrams/users-orders.svg",
    width: 70%,
  ),
  caption: [usersとordersの関係],
) <fig-users-orders>

@fig-users-orders は、1人のユーザーが0件以上の注文を行い、
各注文が必ず1人のユーザーに属する関係を示している。

== 数式

関係 $R(A, B, C)$ において、関数従属性 $A arrow B$ が成立すると仮定する。
