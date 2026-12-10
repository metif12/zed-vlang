; Base captures adapted from the pinned CSS grammar's own highlights.scm
; (tree-sitter-css v0.25.0), plus VSS-specific additions at the end.

(comment) @comment
(js_comment) @comment

(tag_name) @tag
(nesting_selector) @tag
(universal_selector) @tag

[
  "~"
  ">"
  "+"
  "-"
  "*"
  "/"
  "="
  "^="
  "|="
  "~="
  "$="
  "*="
] @operator

[
  "and"
  "or"
  "not"
  "only"
] @operator

(attribute_selector (plain_value) @string)

((property_name) @variable
  (#match? @variable "^--"))
((plain_value) @variable
  (#match? @variable "^--"))

(class_name) @property
(id_name) @property
(namespace_name) @property
(property_name) @property
(feature_name) @property

(pseudo_element_selector (tag_name) @attribute)
(pseudo_class_selector (class_name) @attribute)
(attribute_name) @attribute

(function_name) @function

"@media" @keyword
"@import" @keyword
"@charset" @keyword
"@namespace" @keyword
"@supports" @keyword
"@keyframes" @keyword
(to) @keyword
(from) @keyword
(important) @keyword

(string_value) @string
(color_value) @string.special

(integer_value) @number
(float_value) @number
(unit) @type

[
  "#"
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "{"
  ")"
  "("
  "}"
] @punctuation.bracket

; --- VSS-specific additions ---

; VSS at-variables (`@accent`, `@bg`). The CSS grammar parses a VSS variable
; assignment as an unknown at-rule, so at_keyword is the variable token; the
; known CSS directives keep the keyword colour through the override below.
(at_keyword) @variable
((at_keyword) @keyword
  (#match? @keyword "^@(media|import|charset|namespace|supports|keyframes|scope|container|layer|font-face|property|page|starting-style)$"))

; `light { ... }` and `dark { ... }` are VSS theme blocks, not element selectors.
((tag_name) @keyword
  (#match? @keyword "^(light|dark)$"))
