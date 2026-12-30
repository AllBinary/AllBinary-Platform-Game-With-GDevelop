#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/HashSet.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Boolean.rkt"
  "../../../../java/lang/StringBuilder.rkt")
(lazy-require ["../../../../org/json/me/JSONArray.rkt" (JSONArray.jnew_1)])
(lazy-require ["../../../../org/json/me/JSONObject.rkt" (JSONObject.jnew_0 JSONObject.jnew_1)])
(provide (all-defined-out))

; Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
(define GDDialogueTree%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDDialogueTree")
    (field [f_branches JR.null])
    (field [f_visited JR.null])
    (field [f_flags JR.null])
    (field [f_lines JR.null])
    (field [f_choices JR.null])
    (field [f_destinations JR.null])
    (field [f_enabled JR.null])
    (field [f_offsets JR.null])
    (field [f_directives JR.null])
    (field [f_commands JR.null])
    (field [f_nextDirective 0])
    (field [f_kind JR.null])
    (field [f_line JR.null])
    (field [f_command JR.null])
    (field [f_parameters JR.null])
    (field [f_cursor 0])
    (field [f_visible 0])
    (field [f_selected 0])
    (field [f_changed 0])
    (field [f_called 0])
    (field [f_waitUntil 0])
    (define/public (jm_load_1 _file)
    (let ()
      (let/ec jreturn
        (when (or (or (or (or (= (string-length _file) 0) (JR.contains _file "..")) (JR.contains _file ":")) (JR.contains _file "/")) (JR.contains _file "\\"))
            (begin
            (raise (JR.newException "IOException" "Expected a local dialogue resource"))))
        (when (not (JR.send (GDDialogueTree.jstatic_RESOURCES) jm_containsKey_1 _file))
            (begin
            (raise (JR.newException "IOException" (JR.concat "Missing dialogue file " _file)))))
        (JR.send this jm_read_1 (JR.send (GDDialogueTree.jstatic_RESOURCES) jm_get_1 _file)))))
    (define/public (jm_read_1 _data)
    (let ([_tree JR.null][_node JR.null][_i JR.null])
      (let/ec jreturn
        (set! _tree (JSONArray.jnew_1 _data))
        (JR.send (JR.get-field f_branches this) jm_clear_0)
        (JR.set-field! f_kind this "")
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.valueCall _tree 'jm_length_0))
                (let/ec jcontinue
            (set! _node (JR.send _tree jm_getJSONObject_1 _i))
            (JR.send (JR.get-field f_branches this) jm_put_2 (JR.send (JR.send _node jm_getString_1 "title") jm_trim_0) (JR.send _node jm_getString_1 "body")))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_condition_1 _text)
    (let ([_and JR.null][_eq JR.null][_key JR.null][_expected JR.null])
      (let/ec jreturn
        (set! _and (JR.indexOf _text " and "))
        (when (>= _and 0)
            (begin
            (jreturn (and (JR.send this jm_condition_1 (JR.substring _text 0 _and)) (JR.send this jm_condition_1 (JR.substring _text (JR.i32 (+ _and 5))))))))
        (set! _eq (JR.indexOf _text "=="))
        (set! _key (JR.trim (JR.send (if (< _eq 0) _text (JR.substring _text 0 _eq)) jm_replace_2 "$" "")))
        (set! _expected (or (< _eq 0) (JR.equalsIgnoreCase "true" (JR.trim (JR.substring _text (JR.i32 (+ _eq 2)))))))
        (jreturn (eq? (JR.send (JR.get-field f_flags this) jm_getOrDefault_2 _key #f) _expected)))))
    (define/public (jm_active_0)
    (let ()
      (let/ec jreturn
        (jreturn (or (JR.send (JR.get-field f_enabled this) jm_isEmpty_0) (JR.send (JR.get-field f_enabled this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_enabled this) jm_size_0) 1))))))))
    (define/public (jm_start_2 _title _frame)
    (let ([_body JR.null][_end JR.null][_line JR.null][_at JR.null])
      (let/ec jreturn
        (JR.set-field! f_kind this "")
        (when (not (JR.send (JR.get-field f_branches this) jm_containsKey_1 _title))
            (begin
            (jreturn (void))))
        (JR.send (JR.get-field f_visited this) jm_add_1 _title)
        (JR.send (JR.get-field f_lines this) jm_clear_0)
        (JR.send (JR.get-field f_enabled this) jm_clear_0)
        (JR.send (JR.get-field f_choices this) jm_clear_0)
        (JR.send (JR.get-field f_destinations this) jm_clear_0)
        (JR.set-field! f_cursor this 0)
        (JR.set-field! f_waitUntil this 0)
        (JR.set-field! f_line this "")
        (JR.set-field! f_visible this 0)
        (set! _body (JR.send (JR.get-field f_branches this) jm_get_1 _title))
        (begin
            (set! _at 0)
            (let/ec jbreak (let jloop () (when (< _at (string-length _body))
                (let/ec jcontinue
            (set! _end (JR.indexOf _body 10 _at))
            (set! _line (JR.trim (JR.substring _body _at (if (< _end 0) (string-length _body) _end))))
            (when (not (= (string-length _line) 0))
                (begin
                (JR.send (JR.get-field f_lines this) jm_add_1 _line)))
            (set! _at (if (< _end 0) (string-length _body) (JR.i32 (+ _end 1))))) (jloop)))))
        (JR.send this jm_next_1 _frame))))
    (define/public (jm_command_2 _token _frame)
    (let ([_space JR.null][_name JR.null][_arguments JR.null][_separator JR.null][_prior JR.null])
      (let/ec jreturn
        (set! _space (JR.indexOf _token 32))
        (set! _name (if (< _space 0) _token (JR.substring _token 0 _space)))
        (set! _arguments (if (< _space 0) "" (JR.trim (JR.substring _token (JR.i32 (+ _space 1))))))
        (if (equal? "if" _name)
            (begin
            (JR.send (JR.get-field f_enabled this) jm_add_1 (and (JR.send this jm_active_0) (JR.send this jm_condition_1 _arguments))))
            (if (and (equal? "else" _name) (not (JR.send (JR.get-field f_enabled this) jm_isEmpty_0)))
            (begin
            (set! _prior (JR.send (JR.get-field f_enabled this) jm_remove_1 (JR.i32 (- (JR.send (JR.get-field f_enabled this) jm_size_0) 1))))
            (JR.send (JR.get-field f_enabled this) jm_add_1 (and (JR.send this jm_active_0) (not _prior))))
            (if (and (equal? "endif" _name) (not (JR.send (JR.get-field f_enabled this) jm_isEmpty_0)))
            (begin
            (JR.send (JR.get-field f_enabled this) jm_remove_1 (JR.i32 (- (JR.send (JR.get-field f_enabled this) jm_size_0) 1))))
            (when (JR.send this jm_active_0)
            (begin
            (set! _separator (JR.indexOf _arguments " to "))
            (if (and (equal? "set" _name) (> _separator 0))
                (begin
                (JR.send (JR.get-field f_flags this) jm_put_2 (JR.trim (JR.replace (JR.substring _arguments 0 _separator) "$" "")) (Boolean.jm_valueOf_1 (JR.trim (JR.substring _arguments (JR.i32 (+ _separator 4)))))))
                (if (equal? "wait" _name)
                (begin
                (JR.set-field! f_waitUntil this (JR.i64 (+ (JR.currentTimeMillis) (Integer.jm_parseInt_1 _arguments)))))
                (begin
                (when (not (= (JR.get-field f_called this) _frame))
                    (begin
                    (JR.send (JR.get-field f_commands this) jm_clear_0)))
                (JR.send (JR.get-field f_commands this) jm_put_2 _name _arguments)
                (JR.set-field! f_command this _name)
                (JR.set-field! f_parameters this _arguments)
                (JR.set-field! f_called this _frame))))))))))))
    (define/public (jm_next_1 _frame)
    (let ([_value JR.null][_end JR.null][_option JR.null][_close JR.null][_item JR.null][_bar JR.null][_content JR.null][_start JR.null][_open JR.null])
      (let/ec jreturn
        (JR.set-field! f_kind this "")
        (JR.send (JR.get-field f_choices this) jm_clear_0)
        (JR.send (JR.get-field f_destinations this) jm_clear_0)
        (let/ec jbreak (let jloop () (when (< (JR.get-field f_cursor this) (JR.send (JR.get-field f_lines this) jm_size_0))
                (let/ec jcontinue
            (set! _value (JR.send (JR.get-field f_lines this) jm_get_1 (JR.update-post! (JR.get-field f_cursor this) jold (JR.i32 (+ jold 1)))))
            (let/ec jbreak (let jloop () (when (and (JR.startsWith _value "<<") (JR.contains _value ">>"))
                    (let/ec jcontinue
                (set! _end (JR.indexOf _value ">>"))
                (JR.send this jm_command_2 (JR.trim (JR.substring _value 2 _end)) _frame)
                (set! _value (JR.trim (JR.substring _value (JR.i32 (+ _end 2)))))) (jloop))))
            (when (or (not (JR.send this jm_active_0)) (= (string-length _value) 0))
                (begin
                (jcontinue (void))))
            (set! _option (JR.indexOf _value "[["))
            (when (> _option 0)
                (begin
                (JR.send (JR.get-field f_lines this) jm_add_2 (JR.get-field f_cursor this) (JR.substring _value _option))
                (set! _value (JR.trim (JR.substring _value 0 _option)))))
            (when (and (JR.startsWith _value "[[") (JR.contains _value "]]"))
                (begin
                (let/ec jbreak (let jloop () (when (and (JR.startsWith _value "[[") (JR.contains _value "]]"))
                        (let/ec jcontinue
                    (set! _close (JR.indexOf _value "]]"))
                    (set! _item (JR.trim (JR.substring _value 2 _close)))
                    (set! _bar (JR.indexOf _item (char->integer #\|)))
                    (JR.send (JR.get-field f_choices this) jm_add_1 (if (< _bar 0) _item (JR.trim (JR.substring _item 0 _bar))))
                    (JR.send (JR.get-field f_destinations this) jm_add_1 (JR.trim (JR.substring _item (JR.i32 (+ _bar 1)))))
                    (set! _value (JR.trim (JR.substring _value (JR.i32 (+ _close 2)))))) (jloop))))
                (when (and (< (JR.get-field f_cursor this) (JR.send (JR.get-field f_lines this) jm_size_0)) (JR.send (JR.send (JR.get-field f_lines this) jm_get_1 (JR.get-field f_cursor this)) jm_startsWith_1 "[["))
                    (begin
                    (jcontinue (void))))
                (JR.set-field! f_kind this "options")
                (JR.set-field! f_selected this 0)
                (JR.set-field! f_changed this _frame)
                (jreturn (void))))
            (JR.set-field! f_kind this "text")
            (JR.send (JR.get-field f_offsets this) jm_clear_0)
            (JR.send (JR.get-field f_directives this) jm_clear_0)
            (JR.set-field! f_nextDirective this 0)
            (set! _content (StringBuilder.jnew_0))
            (set! _start 0)
            (let/ec jbreak (let jloop () (when (< _start (string-length _value))
                    (let/ec jcontinue
                (set! _open (JR.indexOf _value "<<" _start))
                (set! _close (if (< _open 0) (JR.i32 (- 1)) (JR.indexOf _value ">>" (JR.i32 (+ _open 2)))))
                (when (< _close 0)
                    (begin
                    (JR.send _content jm_append_1 (JR.substring _value _start))
                    (jbreak (void))))
                (JR.send _content jm_append_1 (JR.substring _value _start _open))
                (JR.send (JR.get-field f_offsets this) jm_add_1 (JR.valueCall _content 'jm_length_0))
                (JR.send (JR.get-field f_directives this) jm_add_1 (JR.trim (JR.substring _value (JR.i32 (+ _open 2)) _close)))
                (set! _start (JR.i32 (+ _close 2)))) (jloop))))
            (JR.set-field! f_line this (JR.send _content jm_toString_0))
            (JR.set-field! f_visible this 0)
            (jreturn (void))) (jloop)))))))
    (define/public (jm_optionCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_choices this) jm_size_0)))))
    (define/public (jm_option_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (if (and (>= _index 0) (< _index (JR.send (JR.get-field f_choices this) jm_size_0))) (JR.send (JR.get-field f_choices this) jm_get_1 _index) "")))))
    (define/public (jm_expression_2 _function _argument)
    (let ([_parts JR.null][_index JR.null][_text JR.null][_i JR.null])
      (let/ec jreturn
        (let ([jswitch _function]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.get-field f_line this)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.substring (JR.get-field f_line this) 0 (JR.get-field f_visible this))) (jcase3))]
        [jcase3 (lambda () (void)
                (when (equal? "-1" _argument)
                    (begin
                    (jreturn (JR.get-field f_command this))))
                (set! _parts (JR.split (JR.get-field f_parameters this) " "))
                (set! _index (Integer.jm_parseInt_1 _argument))
                (jreturn (if (and (>= _index 0) (< _index (JR.length _parts))) (vector-ref _parts _index) "")) (jcase4))]
        [jcase4 (lambda () (void)
                (set! _text (StringBuilder.jnew_0))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_choices this) jm_size_0))
                        (let/ec jcontinue
                    (when (> _i 0)
                        (begin
                        (send _text jm_append_1 (JR.charString 10))))
                    (JR.send (JR.send _text jm_append_1 (if (= _i (JR.get-field f_selected this)) _argument " ")) jm_append_1 (JR.send (JR.get-field f_choices this) jm_get_1 _i)))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (jreturn (JR.send _text jm_toString_0)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn ""))]) (cond
        [(or (equal? jswitch "LineText")) (jcase1)]
        [(or (equal? jswitch "ClippedLineText")) (jcase2)]
        [(or (equal? jswitch "CommandParameter")) (jcase3)]
        [(or (equal? jswitch "VerticalOptionsList")) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_select_2 _index _frame)
    (let ([_count JR.null][_next JR.null])
      (let/ec jreturn
        (set! _count (JR.send (JR.get-field f_choices this) jm_size_0))
        (when (= _count 0)
            (begin
            (jreturn (void))))
        (set! _next (JR.irem (JR.i32 (+ (JR.irem _index _count) _count)) _count))
        (when (not (= (JR.get-field f_selected this) _next))
            (begin
            (JR.set-field! f_selected this _next)
            (JR.set-field! f_changed this _frame))))))
    (define/public (jm_runDirectives_1 _frame)
    (let ()
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (and (< (JR.get-field f_nextDirective this) (JR.send (JR.get-field f_offsets this) jm_size_0)) (<= (JR.send (JR.get-field f_offsets this) jm_get_1 (JR.get-field f_nextDirective this)) (JR.get-field f_visible this)))
                (let/ec jcontinue
            (JR.send this jm_command_2 (JR.send (JR.get-field f_directives this) jm_get_1 (JR.update-post! (JR.get-field f_nextDirective this) jold (JR.i32 (+ jold 1)))) _frame)) (jloop)))))))
    (define/public (jm_saveState_0)
    (let ([_data JR.null][_variables JR.null][_seen JR.null][_name JR.null])
      (let/ec jreturn
        (set! _data (JSONObject.jnew_0))
        (set! _variables (JSONObject.jnew_0))
        (set! _seen (JSONObject.jnew_0))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_flags this) jm_keySet_0) (lambda (_name)
                (let/ec jcontinue
            (JR.send _variables jm_put_2 _name (JR.send (JR.get-field f_flags this) jm_get_1 _name))))))
        (let/ec jbreak (JR.forEach (JR.get-field f_visited this) (lambda (_name)
                (let/ec jcontinue
            (JR.send _seen jm_put_2 _name #t)))))
        (JR.send _data jm_put_2 "variables" _variables)
        (JR.send _data jm_put_2 "visited" _seen)
        (jreturn (JR.send _data jm_toString_0)))))
    (define/public (jm_loadState_1 _value)
    (let ([_data JR.null][_variables JR.null][_seen JR.null][_key JR.null])
      (let/ec jreturn
        (when (= (string-length _value) 0)
            (begin
            (jreturn (void))))
        (set! _data (JSONObject.jnew_1 _value))
        (set! _variables (JR.send _data jm_getJSONObject_1 "variables"))
        (set! _seen (JR.send _data jm_getJSONObject_1 "visited"))
        (JR.send (JR.get-field f_flags this) jm_clear_0)
        (JR.send (JR.get-field f_visited this) jm_clear_0)
        (let/ec jbreak (JR.forEach (JR.send _variables jm_keysAsArray_0) (lambda (_key)
                (let/ec jcontinue
            (JR.send (JR.get-field f_flags this) jm_put_2 (JR.toString _key) (Boolean.jm_valueOf_1 (JR.toString (JR.send _variables jm_get_1 (JR.toString _key)))))))))
        (let/ec jbreak (JR.forEach (JR.send _seen jm_keysAsArray_0) (lambda (_key)
                (let/ec jcontinue
            (when (Boolean.jm_parseBoolean_1 (JR.toString (JR.send _seen jm_get_1 (JR.toString _key))))
                (begin
                (JR.send (JR.get-field f_visited this) jm_add_1 (JR.toString _key)))))))))))
    (define/public (jm_execute_3 _instruction _type _frame)
    (let ([_requested JR.null][_first JR.null][_path JR.null][_owner JR.null])
      (let/ec jreturn
        (let ([jswitch _type]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state _instruction) jm_held_1 (JR.send _instruction jm_p_1 1))) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_state _instruction) jm_justReleased_1 (JR.send _instruction jm_p_1 1))) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.send this jm_load_1 (JR.send _instruction jm_p_1 1))
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.send this jm_start_2 (JR.send _instruction jm_text_1 (JR.send _instruction jm_p_1 0)) _frame)
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (not (= (string-length (JR.get-field f_kind this)) 0))) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (equal? (JR.get-field f_kind this) (JR.send _instruction jm_text_1 (JR.send _instruction jm_p_1 0)))) (jcase7))]
        [jcase7 (lambda () (void)
                (set! _requested (JR.send _instruction jm_text_1 (JR.send _instruction jm_p_1 0)))
                (when (or (not (= (JR.get-field f_called this) _frame)) (not (JR.send (JR.get-field f_commands this) jm_containsKey_1 _requested)))
                    (begin
                    (jreturn #f)))
                (JR.set-field! f_command this _requested)
                (JR.set-field! f_parameters this (JR.send (JR.get-field f_commands this) jm_get_1 _requested))
                (jreturn #t) (jcase8))]
        [jcase8 (lambda () (void)
                (JR.send this jm_next_1 _frame)
                (jbreak (void)) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn (>= (JR.get-field f_visible this) (string-length (JR.get-field f_line this)))) (jcase10))]
        [jcase10 (lambda () (void)
                (JR.set-field! f_visible this (string-length (JR.get-field f_line this)))
                (JR.send this jm_runDirectives_1 _frame)
                (jbreak (void)) (jcase11))]
        [jcase11 (lambda () (void)
                (when (and (< (JR.get-field f_visible this) (string-length (JR.get-field f_line this))) (>= (JR.currentTimeMillis) (JR.get-field f_waitUntil this)))
                    (begin
                    (set! _first (JR.charAt (JR.get-field f_line this) (JR.update-post! (JR.get-field f_visible this) jold (JR.i32 (+ jold 1)))))
                    (when (and (and (>= _first #xd800) (<= _first #xdbff)) (< (JR.get-field f_visible this) (string-length (JR.get-field f_line this))))
                        (begin
                        (JR.update! (JR.get-field f_visible this) jold (JR.i32 (+ jold 1)))))
                    (JR.send this jm_runDirectives_1 _frame)))
                (jbreak (void)) (jcase12))]
        [jcase12 (lambda () (void)
                (JR.send this jm_select_2 (JR.i32 (- (JR.get-field f_selected this) 1)) _frame)
                (jbreak (void)) (jcase13))]
        [jcase13 (lambda () (void)
                (JR.send this jm_select_2 (JR.i32 (+ (JR.get-field f_selected this) 1)) _frame)
                (jbreak (void)) (jcase14))]
        [jcase14 (lambda () (void)
                (JR.send this jm_select_2 (JR.castIntegral 'INT (JR.send _instruction jm_n_1 0)) _frame)
                (jbreak (void)) (jcase15))]
        [jcase15 (lambda () (void)
                (when (not (JR.send (JR.get-field f_destinations this) jm_isEmpty_0))
                    (begin
                    (JR.send this jm_start_2 (JR.send (JR.get-field f_destinations this) jm_get_1 (JR.get-field f_selected this)) _frame)))
                (jbreak (void)) (jcase16))]
        [jcase16 (lambda () (void)
                (jreturn (= _frame (JR.get-field f_changed this))) (jcase17))]
        [jcase17 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_visited this) jm_contains_1 (JR.send _instruction jm_text_1 (JR.send _instruction jm_p_1 0)))) (jcase18))]
        [jcase18 (lambda () (void)
                (JR.send (JR.get-field f_flags this) jm_put_2 (JR.send _instruction jm_text_1 (JR.send _instruction jm_p_1 0)) (Boolean.jm_valueOf_1 (JR.send _instruction jm_p_1 1)))
                (jbreak (void)) (jcase19))]
        [jcase19 (lambda () (void)
                (jreturn (eq? (JR.send (JR.get-field f_flags this) jm_getOrDefault_2 (JR.send _instruction jm_text_1 (JR.send _instruction jm_p_1 0)) #f) (Boolean.jm_parseBoolean_1 (JR.send _instruction jm_p_1 1)))) (jcase20))]
        [jcase20 (lambda () (void)
                (JR.send (JR.get-field f_variables _instruction) jm_set_3 (JR.send _instruction jm_owner_1 (JR.send _instruction jm_p_1 0)) (JR.send _instruction jm_p_1 0) (JR.send this jm_saveState_0))
                (jbreak (void)) (jcase21))]
        [jcase21 (lambda () (void)
                (set! _path (JR.send _instruction jm_p_1 0))
                (set! _owner (JR.send _instruction jm_owner_1 _path))
                (when (JR.send (JR.get-field f_variables _instruction) jm_has_2 _owner _path)
                    (begin
                    (JR.send this jm_loadState_1 (JR.toString (JR.send (JR.get-field f_variables _instruction) jm_get_2 _owner _path)))))
                (jbreak (void)) (jcase22))]
        [jcase22 (lambda () (void)
                (JR.send (JR.get-field f_flags this) jm_clear_0)
                (JR.send (JR.get-field f_visited this) jm_clear_0)
                (jbreak (void)) (jcase23))]
        [jcase23 (lambda () (void)
                (jreturn #f))]) (cond
        [(or (equal? jswitch "KeyPressed")) (jcase1)]
        [(or (equal? jswitch "KeyReleased")) (jcase2)]
        [(or (equal? jswitch "LoadDialogueFromJsonFile")) (jcase3)]
        [(or (equal? jswitch "StartDialogueFromBranch")) (jcase4)]
        [(or (equal? jswitch "IsDialogueRunning")) (jcase5)]
        [(or (equal? jswitch "IsDialogueLineType")) (jcase6)]
        [(or (equal? jswitch "IsCommandCalled")) (jcase7)]
        [(or (equal? jswitch "GoToNextLine")) (jcase8)]
        [(or (equal? jswitch "HasClippedTextScrollingCompleted")) (jcase9)]
        [(or (equal? jswitch "CompleteClippedTextScrolling")) (jcase10)]
        [(or (equal? jswitch "ScrollClippedText")) (jcase11)]
        [(or (equal? jswitch "SelectPreviousOption")) (jcase12)]
        [(or (equal? jswitch "SelectNextOption")) (jcase13)]
        [(or (equal? jswitch "SelectOption")) (jcase14)]
        [(or (equal? jswitch "ConfirmSelectOption")) (jcase15)]
        [(or (equal? jswitch "HasSelectedOptionChanged")) (jcase16)]
        [(or (equal? jswitch "WasBranchVisited")) (jcase17)]
        [(or (equal? jswitch "SetBooleanVariable")) (jcase18)]
        [(or (equal? jswitch "CompareDialogueStateBooleanVariable")) (jcase19)]
        [(or (equal? jswitch "SaveState")) (jcase20)]
        [(or (equal? jswitch "LoadState")) (jcase21)]
        [(or (equal? jswitch "ClearState")) (jcase22)] [else (jcase23)]))))
        (jreturn #t))))))
(define (GDDialogueTree.jclassValue) GDDialogueTree%)
(JR.registerType "GDDialogueTree" GDDialogueTree%)

(define GDDialogueTree.jcell_RESOURCES 'jnone)
(define (GDDialogueTree.jstatic_RESOURCES)
  (when (eq? GDDialogueTree.jcell_RESOURCES 'jnone) (set! GDDialogueTree.jcell_RESOURCES (HashMap.jnew_0)))
  GDDialogueTree.jcell_RESOURCES)
(define (GDDialogueTree.jsetstatic_RESOURCES value) (set! GDDialogueTree.jcell_RESOURCES value))

(define GDDialogueTree.jcell_HEX 'jnone)
(define (GDDialogueTree.jstatic_HEX)
  (when (eq? GDDialogueTree.jcell_HEX 'jnone) (set! GDDialogueTree.jcell_HEX "0123456789abcdef"))
  GDDialogueTree.jcell_HEX)
(define (GDDialogueTree.jsetstatic_HEX value) (set! GDDialogueTree.jcell_HEX value))

(define (GDDialogueTree.jinit_0 this)
    (set-field! f_branches this (HashMap.jnew_0))
    (set-field! f_visited this (HashSet.jnew_0))
    (set-field! f_flags this (HashMap.jnew_0))
    (set-field! f_lines this (ArrayList.jnew_0))
    (set-field! f_choices this (ArrayList.jnew_0))
    (set-field! f_destinations this (ArrayList.jnew_0))
    (set-field! f_enabled this (ArrayList.jnew_0))
    (set-field! f_offsets this (ArrayList.jnew_0))
    (set-field! f_directives this (ArrayList.jnew_0))
    (set-field! f_commands this (HashMap.jnew_0))
    
    (set-field! f_kind this "")
    (set-field! f_line this "")
    (set-field! f_command this "")
    (set-field! f_parameters this "")
    
    
    
    (set-field! f_changed this (JR.i32 (- 1)))
    (set-field! f_called this (JR.i32 (- 1)))
    
  (void))
(define (GDDialogueTree.jnew_0)
  (define this (new GDDialogueTree% [jclass "GDDialogueTree"]))
  (GDDialogueTree.jinit_0 this)
  this)

(define (GDDialogueTree.jm_register_2 _name _chunks)
    (let ([_count JR.null][_chunk JR.null][_bytes JR.null][_index JR.null][_high JR.null][_low JR.null][_i JR.null])
      (let/ec jreturn
        (set! _count 0)
        (let/ec jbreak (JR.forEach _chunks (lambda (_chunk)
                (let/ec jcontinue
            (when (not (= (bitwise-and (string-length _chunk) 1) 0))
                (begin
                (raise (JR.newException "IOException" "Incomplete dialogue data"))))
            (set! _count (JR.i32 (+ _count (JR.idiv (string-length _chunk) 2))))))))
        (set! _bytes (JR.newTypedArray #\B 0 _count))
        (set! _index 0)
        (let/ec jbreak (JR.forEach _chunks (lambda (_chunk)
                (let/ec jcontinue
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (string-length _chunk))
                    (let/ec jcontinue
                (set! _high (JR.send (GDDialogueTree.jstatic_HEX) jm_indexOf_1 (JR.charAt _chunk _i)))
                (set! _low (JR.send (GDDialogueTree.jstatic_HEX) jm_indexOf_1 (JR.charAt _chunk (JR.i32 (+ _i 1)))))
                (when (or (< _high 0) (< _low 0))
                    (begin
                    (raise (JR.newException "IOException" "Invalid dialogue data"))))
                (vector-set! _bytes (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue) (JR.castIntegral 'BYTE (bitwise-ior (JR.i32 (arithmetic-shift _high (bitwise-and 4 31))) _low))))
                    (set! _i (JR.i32 (+ _i 2))) (jloop)))))))))
        (JR.send (GDDialogueTree.jstatic_RESOURCES) jm_put_2 _name (JR.fromChars _bytes "UTF-8")))))



