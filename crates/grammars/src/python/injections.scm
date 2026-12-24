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
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
          (string_content) @injection.content))))
=======
          (string_content) @injection.content) @injection.host)))
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
  ; first string variable in a block
  ((comment) @_comment
    .
    (block
      .
      (expression_statement
        (assignment
          right: (string
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
            (string_content) @injection.content)))))
=======
            (string_content) @injection.content) @injection.host))))
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
]
  (#match? @_comment "^(#|#\\s+)(?i:sql)\\s*$")
  (#set! injection.language "sql"))
