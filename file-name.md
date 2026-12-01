# File Name

You may assume a file name is a String that contains **exactly one** `"."`, with at least one character before it and at least one character after it.

Later parts should **call** the functions from earlier parts rather than repeating that logic. Functions from [Pyret's strings library](https://pyret.org/docs/latest/strings.html) will be useful, especially `string-index-of`, `string-substring`, `string-length`, and `string-to-lower`.

`string-substring` takes the string, a start index, and an end index. The character at the end index is **not** included. Strings are 0-indexed.

## Part 1: Extension

Design and implement `extension`, which takes a file name and returns the part **after** the dot, with no dot, in lowercase.

Example behavior:

- `"photo.PNG"` → `"png"`
- `"notes.txt"` → `"txt"`
- `"logo.jpg"` → `"jpg"`

## Part 2: Base name

Design and implement `base-name`, which takes a file name and returns the part **before** the dot, unchanged.

Example behavior:

- `"photo.PNG"` → `"photo"`
- `"notes.txt"` → `"notes"`
- `"a.b"` → `"a"`

## Part 3: Image file?

Design and implement `is-image`, which takes a file name and returns whether its extension is `"png"` or `"jpg"`.

Example behavior:

- `"photo.PNG"` → `true`
- `"logo.jpg"` → `true`
- `"notes.txt"` → `false`
- `"read.me"` → `false`

## Part 4: Display line

Design and implement `display-line`, which takes a file name and returns a `String`: the base name, a dot, the (lowercase) extension, a space, and then either `"(image)"` or `"(file)"`.

Example behavior:

- `"photo.PNG"` → `"photo.png (image)"`
- `"notes.txt"` → `"notes.txt (file)"`
- `"logo.jpg"` → `"logo.jpg (image)"`

## Part 5 (if you have time)

Design and implement `file-icon`, which takes a file name and returns an `Image`. If it is an image file, draw a small “landscape” (a rectangle with a triangle and a circle, as a stand-in for a mountain and sun). If it is not an image file, draw a folded-page rectangle with the extension as text.

For this function you still need a type annotation and a docstring, but you do not need tests. Define constants for sizes or colors you reuse.
