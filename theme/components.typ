#let code-block(
  source,
  lang: none,
  caption: none,
) = {
  let code = raw(
    source,
    block: true,
    lang: lang,
  )

  if caption == none {
    code
  } else {
    figure(
      code,
      kind: raw,
      caption: caption,
    )
  }
}
