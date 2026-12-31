;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
(defclass GDDialogueTree (JObject)
  ((f_branches :initform nil)
   (f_visited :initform nil)
   (f_flags :initform nil)
   (f_lines :initform nil)
   (f_choices :initform nil)
   (f_destinations :initform nil)
   (f_enabled :initform nil)
   (f_offsets :initform nil)
   (f_directives :initform nil)
   (f_commands :initform nil)
   (f_nextDirective :initform 0)
   (f_kind :initform nil)
   (f_line :initform nil)
   (f_command :initform nil)
   (f_parameters :initform nil)
   (f_cursor :initform 0)
   (f_visible :initform 0)
   (f_selected :initform 0)
   (f_changed :initform 0)
   (f_called :initform 0)
   (f_waitUntil :initform 0)))

(defvar GDDialogueTree.jcell_RESOURCES :jnone)
(defun GDDialogueTree.jstatic_RESOURCES ()
  (when (eq GDDialogueTree.jcell_RESOURCES :jnone) (setf GDDialogueTree.jcell_RESOURCES (HashMap.jnew_0)))
  GDDialogueTree.jcell_RESOURCES)
(defun (setf GDDialogueTree.jstatic_RESOURCES) (value) (setf GDDialogueTree.jcell_RESOURCES value))

(defvar GDDialogueTree.jcell_HEX :jnone)
(defun GDDialogueTree.jstatic_HEX ()
  (when (eq GDDialogueTree.jcell_HEX :jnone) (setf GDDialogueTree.jcell_HEX "0123456789abcdef"))
  GDDialogueTree.jcell_HEX)
(defun (setf GDDialogueTree.jstatic_HEX) (value) (setf GDDialogueTree.jcell_HEX value))

(defun GDDialogueTree.jnew_0 ()
  (let ((this (make-instance 'GDDialogueTree)))
    (GDDialogueTree.jinit_0 this)
    this))

(defun GDDialogueTree.jinit_0 (this)
    (setf (slot-value this 'f_branches) (HashMap.jnew_0))
    (setf (slot-value this 'f_visited) (HashSet.jnew_0))
    (setf (slot-value this 'f_flags) (HashMap.jnew_0))
    (setf (slot-value this 'f_lines) (ArrayList.jnew_0))
    (setf (slot-value this 'f_choices) (ArrayList.jnew_0))
    (setf (slot-value this 'f_destinations) (ArrayList.jnew_0))
    (setf (slot-value this 'f_enabled) (ArrayList.jnew_0))
    (setf (slot-value this 'f_offsets) (ArrayList.jnew_0))
    (setf (slot-value this 'f_directives) (ArrayList.jnew_0))
    (setf (slot-value this 'f_commands) (HashMap.jnew_0))
    
    (setf (slot-value this 'f_kind) "")
    (setf (slot-value this 'f_line) "")
    (setf (slot-value this 'f_command) "")
    (setf (slot-value this 'f_parameters) "")
    
    
    
    (setf (slot-value this 'f_changed) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_called) (JR.i64 (JR.i32 (- 1))))
    
  this)

    
(defun GDDialogueTree.jm_register_2 (_name _chunks)
  (declare (ignorable _name _chunks))
  (let (_count _chunk _bytes _index _high _low _i)
  (declare (ignorable _count _chunk _bytes _index _high _low _i))
    (block jreturn
        (setf _count 0)
        (let* ((jitems _chunks) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_chunk (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (/= (logand (length _chunk) 1) 0)
                (progn
                (JR.throw (JR.newException "IOException" "Incomplete dialogue data"))))
            (setf _count (JR.i32 (+ _count (JR.idiv (length _chunk) 2)))))))))
        (setf _bytes (JR.tagArray "B" (JR.newArray 0 _count)))
        (setf _index 0)
        (let* ((jitems _chunks) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_chunk (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length _chunk)) do
                    (block jcontinue
                (setf _high (jm_indexOf_1 (GDDialogueTree.jstatic_HEX) (JR.charAt _chunk _i)))
                (setf _low (jm_indexOf_1 (GDDialogueTree.jstatic_HEX) (JR.charAt _chunk (JR.i32 (+ _i 1)))))
                (if (or (< _high 0) (< _low 0))
                    (progn
                    (JR.throw (JR.newException "IOException" "Invalid dialogue data"))))
                (setf (aref _bytes (prog1 _index (setf _index (JR.i32 (+ _index 1))))) (JR.i8 (logior (JR.i32 (ash _high (logand 4 31))) _low))))
                    (setf _i (JR.i32 (+ _i 2)))))))))))
        (jm_put_2 (GDDialogueTree.jstatic_RESOURCES) _name (JR.fromChars _bytes "UTF-8")))))

    
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this GDDialogueTree) _file)
  (declare (ignorable this _file))
  (let ()
    (block jreturn
        (if (or (or (or (or (= (length _file) 0) (JR.contains _file "..")) (JR.contains _file ":")) (JR.contains _file "/")) (JR.contains _file (JR.unescape "\\\\")))
            (progn
            (JR.throw (JR.newException "IOException" "Expected a local dialogue resource"))))
        (if (not (jm_containsKey_1 (GDDialogueTree.jstatic_RESOURCES) _file))
            (progn
            (JR.throw (JR.newException "IOException" (JR.concat "Missing dialogue file " _file)))))
        (jm_read_1 this (jm_get_1 (GDDialogueTree.jstatic_RESOURCES) _file)))))

    
(unless (fboundp 'jm_read_1) (defgeneric jm_read_1 (this p1)))
(defmethod jm_read_1 ((this GDDialogueTree) _data)
  (declare (ignorable this _data))
  (let (_tree _node _i)
  (declare (ignorable _tree _node _i))
    (block jreturn
        (setf _tree (JSONArray.jnew_1 _data))
        (jm_clear_0 (JR.lexicalField this 'f_branches))
        (setf (JR.lexicalField this 'f_kind) "")
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_length_0 _tree)) do
                (block jcontinue
            (setf _node (jm_getJSONObject_1 _tree _i))
            (jm_put_2 (JR.lexicalField this 'f_branches) (jm_trim_0 (jm_getString_1 _node "title")) (jm_getString_1 _node "body")))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_condition_1) (defgeneric jm_condition_1 (this p1)))
(defmethod jm_condition_1 ((this GDDialogueTree) _text)
  (declare (ignorable this _text))
  (let (_and _eq _key _expected)
  (declare (ignorable _and _eq _key _expected))
    (block jreturn
        (setf _and (JR.indexOf _text " and "))
        (if (>= _and 0)
            (progn
            (return-from jreturn (and (jm_condition_1 this (JR.substring _text 0 _and)) (jm_condition_1 this (JR.substring _text (JR.i32 (+ _and 5))))))))
        (setf _eq (JR.indexOf _text "=="))
        (setf _key (JR.trim (jm_replace_2 (if (< _eq 0) _text (JR.substring _text 0 _eq)) "$" "")))
        (setf _expected (or (< _eq 0) (JR.equalsIgnoreCase "true" (JR.trim (JR.substring _text (JR.i32 (+ _eq 2)))))))
        (return-from jreturn (eq (jm_getOrDefault_2 (JR.lexicalField this 'f_flags) _key nil) _expected)))))

    
(unless (fboundp 'jm_active_0) (defgeneric jm_active_0 (this)))
(defmethod jm_active_0 ((this GDDialogueTree))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (or (jm_isEmpty_0 (JR.lexicalField this 'f_enabled)) (jm_get_1 (JR.lexicalField this 'f_enabled) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_enabled)) 1))))))))

    
(unless (fboundp 'jm_start_2) (defgeneric jm_start_2 (this p1 p2)))
(defmethod jm_start_2 ((this GDDialogueTree) _title _frame)
  (declare (ignorable this _title _frame))
  (let (_body _end _line _at)
  (declare (ignorable _body _end _line _at))
    (block jreturn
        (setf (JR.lexicalField this 'f_kind) "")
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_branches) _title))
            (progn
            (return-from jreturn)))
        (jm_add_1 (JR.lexicalField this 'f_visited) _title)
        (jm_clear_0 (JR.lexicalField this 'f_lines))
        (jm_clear_0 (JR.lexicalField this 'f_enabled))
        (jm_clear_0 (JR.lexicalField this 'f_choices))
        (jm_clear_0 (JR.lexicalField this 'f_destinations))
        (setf (JR.lexicalField this 'f_cursor) 0)
        (setf (JR.lexicalField this 'f_waitUntil) 0)
        (setf (JR.lexicalField this 'f_line) "")
        (setf (JR.lexicalField this 'f_visible) 0)
        (setf _body (jm_get_1 (JR.lexicalField this 'f_branches) _title))
        (progn
            (setf _at 0)
            (block jbreak (loop while (< _at (length _body)) do
                (block jcontinue
            (setf _end (JR.indexOf _body 10 _at))
            (setf _line (JR.trim (JR.substring _body _at (if (< _end 0) (length _body) _end))))
            (if (not (= (length _line) 0))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_lines) _line)))
            (setf _at (if (< _end 0) (length _body) (JR.i32 (+ _end 1))))))))
        (jm_next_1 this _frame))))

    
(unless (fboundp 'jm_command_2) (defgeneric jm_command_2 (this p1 p2)))
(defmethod jm_command_2 ((this GDDialogueTree) _token _frame)
  (declare (ignorable this _token _frame))
  (let (_space _name _arguments _separator _prior)
  (declare (ignorable _space _name _arguments _separator _prior))
    (block jreturn
        (setf _space (JR.indexOf _token (char-code #\ )))
        (setf _name (if (< _space 0) _token (JR.substring _token 0 _space)))
        (setf _arguments (if (< _space 0) "" (JR.trim (JR.substring _token (JR.i32 (+ _space 1))))))
        (if (equal "if" _name)
            (progn
            (jm_add_1 (JR.lexicalField this 'f_enabled) (and (jm_active_0 this) (jm_condition_1 this _arguments))))
            (if (and (equal "else" _name) (not (jm_isEmpty_0 (JR.lexicalField this 'f_enabled))))
            (progn
            (setf _prior (jm_remove_1 (JR.lexicalField this 'f_enabled) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_enabled)) 1))))
            (jm_add_1 (JR.lexicalField this 'f_enabled) (and (jm_active_0 this) (not _prior))))
            (if (and (equal "endif" _name) (not (jm_isEmpty_0 (JR.lexicalField this 'f_enabled))))
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_enabled) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_enabled)) 1))))
            (if (jm_active_0 this)
            (progn
            (setf _separator (JR.indexOf _arguments " to "))
            (if (and (equal "set" _name) (> _separator 0))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_flags) (JR.trim (JR.replace (JR.substring _arguments 0 _separator) "$" "")) (JR.trim (JR.substring _arguments (JR.i32 (+ _separator 4))))))
                (if (equal "wait" _name)
                (progn
                (setf (JR.lexicalField this 'f_waitUntil) (JR.i64 (+ (JR.currentTimeMillis) (Integer.jm_parseInt_1 _arguments)))))
                (progn
                (if (/= (JR.lexicalField this 'f_called) _frame)
                    (progn
                    (jm_clear_0 (JR.lexicalField this 'f_commands))))
                (jm_put_2 (JR.lexicalField this 'f_commands) _name _arguments)
                (setf (JR.lexicalField this 'f_command) _name)
                (setf (JR.lexicalField this 'f_parameters) _arguments)
                (setf (JR.lexicalField this 'f_called) _frame))))))))))))

    
(unless (fboundp 'jm_next_1) (defgeneric jm_next_1 (this p1)))
(defmethod jm_next_1 ((this GDDialogueTree) _frame)
  (declare (ignorable this _frame))
  (let (_value _end _option _close _item _bar _content _start _open)
  (declare (ignorable _value _end _option _close _item _bar _content _start _open))
    (block jreturn
        (setf (JR.lexicalField this 'f_kind) "")
        (jm_clear_0 (JR.lexicalField this 'f_choices))
        (jm_clear_0 (JR.lexicalField this 'f_destinations))
        (block jbreak (loop while (< (JR.lexicalField this 'f_cursor) (jm_size_0 (JR.lexicalField this 'f_lines))) do
                (block jcontinue
            (setf _value (jm_get_1 (JR.lexicalField this 'f_lines) (prog1 (JR.lexicalField this 'f_cursor) (setf (JR.lexicalField this 'f_cursor) (JR.i32 (+ (JR.lexicalField this 'f_cursor) 1))))))
            (block jbreak (loop while (and (JR.startsWith _value "<<") (JR.contains _value ">>")) do
                    (block jcontinue
                (setf _end (JR.indexOf _value ">>"))
                (jm_command_2 this (JR.trim (JR.substring _value 2 _end)) _frame)
                (setf _value (JR.trim (JR.substring _value (JR.i32 (+ _end 2))))))))
            (if (or (not (jm_active_0 this)) (= (length _value) 0))
                (progn
                (return-from jcontinue)))
            (setf _option (JR.indexOf _value "[["))
            (if (> _option 0)
                (progn
                (jm_add_2 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_cursor) (JR.substring _value _option))
                (setf _value (JR.trim (JR.substring _value 0 _option)))))
            (if (and (JR.startsWith _value "[[") (JR.contains _value "]]"))
                (progn
                (block jbreak (loop while (and (JR.startsWith _value "[[") (JR.contains _value "]]")) do
                        (block jcontinue
                    (setf _close (JR.indexOf _value "]]"))
                    (setf _item (JR.trim (JR.substring _value 2 _close)))
                    (setf _bar (JR.indexOf _item (char-code #\|)))
                    (jm_add_1 (JR.lexicalField this 'f_choices) (if (< _bar 0) _item (JR.trim (JR.substring _item 0 _bar))))
                    (jm_add_1 (JR.lexicalField this 'f_destinations) (JR.trim (JR.substring _item (JR.i32 (+ _bar 1)))))
                    (setf _value (JR.trim (JR.substring _value (JR.i32 (+ _close 2))))))))
                (if (and (< (JR.lexicalField this 'f_cursor) (jm_size_0 (JR.lexicalField this 'f_lines))) (jm_startsWith_1 (jm_get_1 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_cursor)) "[["))
                    (progn
                    (return-from jcontinue)))
                (setf (JR.lexicalField this 'f_kind) "options")
                (setf (JR.lexicalField this 'f_selected) 0)
                (setf (JR.lexicalField this 'f_changed) _frame)
                (return-from jreturn)))
            (setf (JR.lexicalField this 'f_kind) "text")
            (jm_clear_0 (JR.lexicalField this 'f_offsets))
            (jm_clear_0 (JR.lexicalField this 'f_directives))
            (setf (JR.lexicalField this 'f_nextDirective) 0)
            (setf _content (StringBuilder.jnew_0))
            (setf _start 0)
            (block jbreak (loop while (< _start (length _value)) do
                    (block jcontinue
                (setf _open (JR.indexOf _value "<<" _start))
                (setf _close (if (< _open 0) (JR.i32 (- 1)) (JR.indexOf _value ">>" (JR.i32 (+ _open 2)))))
                (if (< _close 0)
                    (progn
                    (jm_append_1 _content (JR.substring _value _start))
                    (return-from jbreak)))
                (jm_append_1 _content (JR.substring _value _start _open))
                (jm_add_1 (JR.lexicalField this 'f_offsets) (jm_length_0 _content))
                (jm_add_1 (JR.lexicalField this 'f_directives) (JR.trim (JR.substring _value (JR.i32 (+ _open 2)) _close)))
                (setf _start (JR.i32 (+ _close 2))))))
            (setf (JR.lexicalField this 'f_line) (jm_toString_0 _content))
            (setf (JR.lexicalField this 'f_visible) 0)
            (return-from jreturn)))))))

    
(unless (fboundp 'jm_optionCount_0) (defgeneric jm_optionCount_0 (this)))
(defmethod jm_optionCount_0 ((this GDDialogueTree))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_choices))))))

    
(unless (fboundp 'jm_option_1) (defgeneric jm_option_1 (this p1)))
(defmethod jm_option_1 ((this GDDialogueTree) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (if (and (>= _index 0) (< _index (jm_size_0 (JR.lexicalField this 'f_choices)))) (jm_get_1 (JR.lexicalField this 'f_choices) _index) "")))))

    
(unless (fboundp 'jm_expression_2) (defgeneric jm_expression_2 (this p1 p2)))
(defmethod jm_expression_2 ((this GDDialogueTree) _function _argument)
  (declare (ignorable this _function _argument))
  (let (_parts _index _text _i)
  (declare (ignorable _parts _index _text _i))
    (block jreturn
        (let ((jswitch _function))
            (cond
                ((or (equal jswitch "LineText"))
                (return-from jreturn (JR.lexicalField this 'f_line)))
                ((or (equal jswitch "ClippedLineText"))
                (return-from jreturn (JR.substring (JR.lexicalField this 'f_line) 0 (JR.lexicalField this 'f_visible))))
                ((or (equal jswitch "CommandParameter"))
                (if (equal "-1" _argument)
                    (progn
                    (return-from jreturn (JR.lexicalField this 'f_command))))
                (setf _parts (JR.split (JR.lexicalField this 'f_parameters) " "))
                (setf _index (Integer.jm_parseInt_1 _argument))
                (return-from jreturn (if (and (>= _index 0) (< _index (length _parts))) (aref _parts _index) "")))
                ((or (equal jswitch "VerticalOptionsList"))
                (setf _text (StringBuilder.jnew_0))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_choices))) do
                        (block jcontinue
                    (if (> _i 0)
                        (progn
                        (jm_append_1 _text (code-char (logand #xffff 10)))))
                    (jm_append_1 (jm_append_1 _text (if (= _i (JR.lexicalField this 'f_selected)) _argument " ")) (jm_get_1 (JR.lexicalField this 'f_choices) _i)))
                        (setf _i (JR.i32 (+ _i 1))))))
                (return-from jreturn (jm_toString_0 _text)))
                (t
                (return-from jreturn "")))))))

    
(unless (fboundp 'jm_select_2) (defgeneric jm_select_2 (this p1 p2)))
(defmethod jm_select_2 ((this GDDialogueTree) _index _frame)
  (declare (ignorable this _index _frame))
  (let (_count _next)
  (declare (ignorable _count _next))
    (block jreturn
        (setf _count (jm_size_0 (JR.lexicalField this 'f_choices)))
        (if (= _count 0)
            (progn
            (return-from jreturn)))
        (setf _next (rem (JR.i32 (+ (rem _index _count) _count)) _count))
        (if (/= (JR.lexicalField this 'f_selected) _next)
            (progn
            (setf (JR.lexicalField this 'f_selected) _next)
            (setf (JR.lexicalField this 'f_changed) _frame))))))

    
(unless (fboundp 'jm_runDirectives_1) (defgeneric jm_runDirectives_1 (this p1)))
(defmethod jm_runDirectives_1 ((this GDDialogueTree) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (block jbreak (loop while (and (< (JR.lexicalField this 'f_nextDirective) (jm_size_0 (JR.lexicalField this 'f_offsets))) (<= (jm_get_1 (JR.lexicalField this 'f_offsets) (JR.lexicalField this 'f_nextDirective)) (JR.lexicalField this 'f_visible))) do
                (block jcontinue
            (jm_command_2 this (jm_get_1 (JR.lexicalField this 'f_directives) (prog1 (JR.lexicalField this 'f_nextDirective) (setf (JR.lexicalField this 'f_nextDirective) (JR.i32 (+ (JR.lexicalField this 'f_nextDirective) 1))))) _frame)))))))

    
(unless (fboundp 'jm_saveState_0) (defgeneric jm_saveState_0 (this)))
(defmethod jm_saveState_0 ((this GDDialogueTree))
  (declare (ignorable this))
  (let (_data _variables _seen _name)
  (declare (ignorable _data _variables _seen _name))
    (block jreturn
        (setf _data (JSONObject.jnew_0))
        (setf _variables (JSONObject.jnew_0))
        (setf _seen (JSONObject.jnew_0))
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_flags))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_name (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_put_2 _variables _name (jm_get_1 (JR.lexicalField this 'f_flags) _name)))))))
        (let* ((jitems (JR.lexicalField this 'f_visited)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_name (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_put_2 _seen _name t))))))
        (jm_put_2 _data "variables" _variables)
        (jm_put_2 _data "visited" _seen)
        (return-from jreturn (jm_toString_0 _data)))))

    
(unless (fboundp 'jm_loadState_1) (defgeneric jm_loadState_1 (this p1)))
(defmethod jm_loadState_1 ((this GDDialogueTree) _value)
  (declare (ignorable this _value))
  (let (_data _variables _seen _key)
  (declare (ignorable _data _variables _seen _key))
    (block jreturn
        (if (= (length _value) 0)
            (progn
            (return-from jreturn)))
        (setf _data (JSONObject.jnew_1 _value))
        (setf _variables (jm_getJSONObject_1 _data "variables"))
        (setf _seen (jm_getJSONObject_1 _data "visited"))
        (jm_clear_0 (JR.lexicalField this 'f_flags))
        (jm_clear_0 (JR.lexicalField this 'f_visited))
        (let* ((jitems (jm_keysAsArray_0 _variables)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_put_2 (JR.lexicalField this 'f_flags) (JR.toString _key) (JR.toString (jm_get_1 _variables (JR.toString _key)))))))))
        (let* ((jitems (jm_keysAsArray_0 _seen)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (Boolean.jm_parseBoolean_1 (JR.toString (jm_get_1 _seen (JR.toString _key))))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_visited) (JR.toString _key))))))))))))

    
(unless (fboundp 'jm_execute_3) (defgeneric jm_execute_3 (this p1 p2 p3)))
(defmethod jm_execute_3 ((this GDDialogueTree) _instruction _type _frame)
  (declare (ignorable this _instruction _type _frame))
  (let (_requested _first _path _owner)
  (declare (ignorable _requested _first _path _owner))
    (block jreturn
        (let ((jswitch _type))
            (cond
                ((or (equal jswitch "KeyPressed"))
                (return-from jreturn (jm_held_1 (slot-value _instruction 'f_state) (jm_p_1 _instruction 1))))
                ((or (equal jswitch "KeyReleased"))
                (return-from jreturn (jm_justReleased_1 (slot-value _instruction 'f_state) (jm_p_1 _instruction 1))))
                ((or (equal jswitch "LoadDialogueFromJsonFile"))
                (jm_load_1 this (jm_p_1 _instruction 1))
                nil)
                ((or (equal jswitch "StartDialogueFromBranch"))
                (jm_start_2 this (jm_text_1 _instruction (jm_p_1 _instruction 0)) _frame)
                nil)
                ((or (equal jswitch "IsDialogueRunning"))
                (return-from jreturn (not (= (length (JR.lexicalField this 'f_kind)) 0))))
                ((or (equal jswitch "IsDialogueLineType"))
                (return-from jreturn (equal (JR.lexicalField this 'f_kind) (jm_text_1 _instruction (jm_p_1 _instruction 0)))))
                ((or (equal jswitch "IsCommandCalled"))
                (setf _requested (jm_text_1 _instruction (jm_p_1 _instruction 0)))
                (if (or (/= (JR.lexicalField this 'f_called) _frame) (not (jm_containsKey_1 (JR.lexicalField this 'f_commands) _requested)))
                    (progn
                    (return-from jreturn nil)))
                (setf (JR.lexicalField this 'f_command) _requested)
                (setf (JR.lexicalField this 'f_parameters) (jm_get_1 (JR.lexicalField this 'f_commands) _requested))
                (return-from jreturn t))
                ((or (equal jswitch "GoToNextLine"))
                (jm_next_1 this _frame)
                nil)
                ((or (equal jswitch "HasClippedTextScrollingCompleted"))
                (return-from jreturn (>= (JR.lexicalField this 'f_visible) (length (JR.lexicalField this 'f_line)))))
                ((or (equal jswitch "CompleteClippedTextScrolling"))
                (setf (JR.lexicalField this 'f_visible) (length (JR.lexicalField this 'f_line)))
                (jm_runDirectives_1 this _frame)
                nil)
                ((or (equal jswitch "ScrollClippedText"))
                (if (and (< (JR.lexicalField this 'f_visible) (length (JR.lexicalField this 'f_line))) (>= (JR.currentTimeMillis) (JR.lexicalField this 'f_waitUntil)))
                    (progn
                    (setf _first (JR.charAt (JR.lexicalField this 'f_line) (prog1 (JR.lexicalField this 'f_visible) (setf (JR.lexicalField this 'f_visible) (JR.i32 (+ (JR.lexicalField this 'f_visible) 1))))))
                    (if (and (and (>= _first #xd800) (<= _first #xdbff)) (< (JR.lexicalField this 'f_visible) (length (JR.lexicalField this 'f_line))))
                        (progn
                        (setf (JR.lexicalField this 'f_visible) (JR.i32 (+ (JR.lexicalField this 'f_visible) 1)))))
                    (jm_runDirectives_1 this _frame)))
                nil)
                ((or (equal jswitch "SelectPreviousOption"))
                (jm_select_2 this (JR.i32 (- (JR.lexicalField this 'f_selected) 1)) _frame)
                nil)
                ((or (equal jswitch "SelectNextOption"))
                (jm_select_2 this (JR.i32 (+ (JR.lexicalField this 'f_selected) 1)) _frame)
                nil)
                ((or (equal jswitch "SelectOption"))
                (jm_select_2 this (JR.i32 (jm_n_1 _instruction 0)) _frame)
                nil)
                ((or (equal jswitch "ConfirmSelectOption"))
                (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_destinations)))
                    (progn
                    (jm_start_2 this (jm_get_1 (JR.lexicalField this 'f_destinations) (JR.lexicalField this 'f_selected)) _frame)))
                nil)
                ((or (equal jswitch "HasSelectedOptionChanged"))
                (return-from jreturn (= _frame (JR.lexicalField this 'f_changed))))
                ((or (equal jswitch "WasBranchVisited"))
                (return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_visited) (jm_text_1 _instruction (jm_p_1 _instruction 0)))))
                ((or (equal jswitch "SetBooleanVariable"))
                (jm_put_2 (JR.lexicalField this 'f_flags) (jm_text_1 _instruction (jm_p_1 _instruction 0)) (jm_p_1 _instruction 1))
                nil)
                ((or (equal jswitch "CompareDialogueStateBooleanVariable"))
                (return-from jreturn (eq (jm_getOrDefault_2 (JR.lexicalField this 'f_flags) (jm_text_1 _instruction (jm_p_1 _instruction 0)) nil) (Boolean.jm_parseBoolean_1 (jm_p_1 _instruction 1)))))
                ((or (equal jswitch "SaveState"))
                (jm_set_3 (slot-value _instruction 'f_variables) (jm_owner_1 _instruction (jm_p_1 _instruction 0)) (jm_p_1 _instruction 0) (jm_saveState_0 this))
                nil)
                ((or (equal jswitch "LoadState"))
                (setf _path (jm_p_1 _instruction 0))
                (setf _owner (jm_owner_1 _instruction _path))
                (if (jm_has_2 (slot-value _instruction 'f_variables) _owner _path)
                    (progn
                    (jm_loadState_1 this (JR.toString (jm_get_2 (slot-value _instruction 'f_variables) _owner _path)))))
                nil)
                ((or (equal jswitch "ClearState"))
                (jm_clear_0 (JR.lexicalField this 'f_flags))
                (jm_clear_0 (JR.lexicalField this 'f_visited))
                nil)
                (t
                (return-from jreturn nil))))
        (return-from jreturn t))))


(JR.classPackage "GDDialogueTree" "org.allbinary.game.canvas")

