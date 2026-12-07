;; extends

; Match the subroutine field in subroutine_call
(subroutine_call
  subroutine: (identifier) @label.fortran
  (#set! priority 150))

[
  "select"
  "allocate"
  "case"
  "only"
  ; "deallocate"
] @keyword

(call_expression
  (identifier) @keyword.builtin
  (#any-of? @keyword.builtin
    "allocate"
   "deallocate"
    ))
; Also match intrinsic functions when used in expressions (function_call node)
(call_expression
  (identifier) @function
  (#any-of? @function
    ; System functions
    "command_argument_count" "get_command" "get_command_argument" "get_environment_variable"
    ; Math functions
    "abs" "acos" "asin" "atan" "atan2" "ceiling" "cos" "cosh" "exp" "floor"
    "log" "log10" "max" "min" "mod" "modulo" "sign" "sin" "sinh" "sqrt" "tan" "tanh"
    "real" "int" "nint" "aint" "anint" "dble" "cmplx" "erf" 
    ; Array functions
    "size" "shape" "lbound" "ubound" "allocated" "associated"
    "matmul" "dot_product" "sum" "product" "maxval" "minval" "maxloc" "minloc" "count"
    "any" "all" "merge" "pack" "unpack" "reshape" "transpose" "spread"
    ; String functions
    "len" "len_trim" "trim" "adjustl" "adjustr" "index" "scan" "verify"
    ; Type inquiry
    "kind" "selected_int_kind" "selected_real_kind" "precision" "range"
    ; Bit functions
    "iand" "ior" "ieor" "not" "ishft" "ishftc" "btest" "ibset" "ibclr" "storage_size"
    ; Miscellaneous
    "present" "null" "transfer" "huge" "tiny" "epsilon" 
    ))

[
  "&"
] @punctuation.special (#set! "priority" 200)

[
  "=>"
] @operator.pointer (#set! "priority" 200)

; Fortran
; (block_label) @label.fortran
((block_label) @label.fortran
  (#not-has-parent? @label.fortran ERROR))
(block_label_start_expression) @label.fortran
(deallocate_statement ) @keyword
(name) @label.fortran
(module_name) @keyword
(type_name) @label.fortran
(end_type_statement) @keyword
(end_enum_statement) @keyword
(end_where_statement) @keyword.conditional
(end_block_construct_statement) @keyword

(end_subroutine_statement) @keyword.function.fortran
(end_function_statement) @keyword.function.fortran
(end_select_statement) @keyword
(end_interface_statement) @keyword
(end_if_statement) @keyword.conditional
(end_do_loop_statement) @keyword.repeat
(end_associate_statement) @keyword

(module_statement) @module.fortran
(end_module_statement) @module.fortran
(end_submodule_statement) @module.fortran
  

(end_program_statement) @module.fortran
["program"] @module.fortran


