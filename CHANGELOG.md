# Changelog

This branch, `v1.x.x`, gets fixes only. New work is in version 2, on `main`.

## Unreleased

- Converting units with `=>`, as in `x => u"mA"`, now gives a warning. It still works in
  version 1, but version 2 doesn't have it. Use `x |> u"mA"` to convert, and `x*u"mA"` to add
  a unit to a plain number.
