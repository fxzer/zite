((comment) @injection.content
  (#set! injection.language "comment"))

; SQL -----------------------------------------------------------------------------
([
  ; function calls
  (call
    [
      (attribute
        attribute: (identifier))
      (identifier)
    ]
    arguments: (argument_list
      (comment) @_comment
      (string
        (string_content) @injection.content) @injection.host))
  ; string variables
  ((comment) @_comment
    .
    (expression_statement
      (assignment
        right: (string
<<<<<<< 99c90e63bd0248a1eb8a32065c8010a620ea6e5f
          (string_content) @injection.content))))
=======
          (string_content) @injection.content) @injection.host)))
>>>>>>> cafee3bae0b0684bb30145f66ea45f7fa964393c
  ; first string variable in a block
  ((comment) @_comment
    .
    (block
      .
      (expression_statement
        (assignment
          right: (string
<<<<<<< 99c90e63bd0248a1eb8a32065c8010a620ea6e5f
            (string_content) @injection.content)))))
=======
            (string_content) @injection.content) @injection.host))))
>>>>>>> cafee3bae0b0684bb30145f66ea45f7fa964393c
]
  (#match? @_comment "^(#|#\\s+)(?i:sql)\\s*$")
  (#set! injection.language "sql"))
