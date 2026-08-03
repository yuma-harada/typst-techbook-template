#import "theme/book.typ": techbook

#let config = toml("book.toml")

#show: techbook.with(config: config)

#include "chapters.typ"
