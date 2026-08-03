= はじめに

この章は、テンプレートの動作確認に使用するサンプルである。
実際の書籍を作成するときは、ファイル名と内容を置き換える。

== コード

Typstでは、バッククォートで囲んだコードを掲載できる。

```typescript
type User = {
  id: number;
  name: string;
};
```

== 表

#figure(
  table(
    columns: (1fr, 1fr, 2fr),
    inset: 5pt,
    align: left,
    [*列名*], [*型*], [*説明*],
    [id], [BIGINT], [主キー],
    [name], [VARCHAR], [ユーザー名],
  ),
  caption: [usersテーブルの定義],
) <table-users>

@table-users に、usersテーブルの定義を示す。

== 数式

関係 $R(A, B, C)$ において、
関数従属性 $A arrow B$ が成立すると仮定する。
