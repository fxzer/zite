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
<<<<<<< 962f2621c56bf4e1c34d989393e41126e2dd285a
          (string_content) @injection.content))))
=======
          (string_content) @injection.content) @injection.host)))
>>>>>>> dcb5aa6aa19e1a581e31c101f535b5dd029b21bc
  ; first string variable in a block
  ((comment) @_comment
    .
    (block
      .
      (expression_statement
        (assignment
          right: (string
<<<<<<< 962f2621c56bf4e1c34d989393e41126e2dd285a
            (string_content) @injection.content)))))
=======
            (string_content) @injection.content) @injection.host))))
>>>>>>> dcb5aa6aa19e1a581e31c101f535b5dd029b21bc
]
  (#match? @_comment "^(#|#\\s+)(?i:sql)\\s*$")
  (#set! injection.language "sql"))
