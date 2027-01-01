# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/IOException :as IOException)
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/HashSet :as HashSet)
(defn- JSONArray/jnew_1 [& args] (JR/call jfile "../../../../org/json/me/JSONArray" "jnew_1" args))
(defn- JSONObject/jnew_0 [& args] (JR/call jfile "../../../../org/json/me/JSONObject" "jnew_0" args))
(defn- JSONObject/jnew_1 [& args] (JR/call jfile "../../../../org/json/me/JSONObject" "jnew_1" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/StringBuilder :as StringBuilder)

# Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
# Java class GDDialogueTree
(var jproto nil)
(var jcell_RESOURCES :jnone)
(var jstatic_RESOURCES nil)
(var jsetstatic_RESOURCES nil)
(var jcell_HEX :jnone)
(var jstatic_HEX nil)
(var jsetstatic_HEX nil)
(var jnew_0 nil)
(var jm_register nil)
(var jm_load nil)
(var jm_read nil)
(var jm_condition nil)
(var jm_active nil)
(var jm_start nil)
(var jm_command nil)
(var jm_next nil)
(var jm_optionCount nil)
(var jm_option nil)
(var jm_expression nil)
(var jm_select nil)
(var jm_runDirectives nil)
(var jm_saveState nil)
(var jm_loadState nil)
(var jm_execute nil)

(set jstatic_RESOURCES (fn jstatic_RESOURCES []
  (when (= jcell_RESOURCES :jnone) (set jcell_RESOURCES (HashMap/jnew_0)))
  jcell_RESOURCES))
(set jsetstatic_RESOURCES (fn jsetstatic_RESOURCES [value] (set jcell_RESOURCES value)))

(set jstatic_HEX (fn jstatic_HEX []
  (when (= jcell_HEX :jnone) (set jcell_HEX "0123456789abcdef"))
  jcell_HEX))
(set jsetstatic_HEX (fn jsetstatic_HEX [value] (set jcell_HEX value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDDialogueTree" :jname "org.allbinary.game.canvas.GDDialogueTree" :f_branches nil :f_visited nil :f_flags nil :f_lines nil :f_choices nil :f_destinations nil :f_enabled nil :f_offsets nil :f_directives nil :f_commands nil :f_nextDirective 0 :f_kind nil :f_line nil :f_command nil :f_parameters nil :f_cursor 0 :f_visible 0 :f_selected 0 :f_changed 0 :f_called 0 :f_waitUntil 0} jproto))
    (put this :f_branches (HashMap/jnew_0))
    (put this :f_visited (HashSet/jnew_0))
    (put this :f_flags (HashMap/jnew_0))
    (put this :f_lines (ArrayList/jnew_0))
    (put this :f_choices (ArrayList/jnew_0))
    (put this :f_destinations (ArrayList/jnew_0))
    (put this :f_enabled (ArrayList/jnew_0))
    (put this :f_offsets (ArrayList/jnew_0))
    (put this :f_directives (ArrayList/jnew_0))
    (put this :f_commands (HashMap/jnew_0))
    
    (put this :f_kind "")
    (put this :f_line "")
    (put this :f_command "")
    (put this :f_parameters "")
    
    
    
    (put this :f_changed (JR/i32 (- 1)))
    (put this :f_called (JR/i32 (- 1)))
    
    this))

    
(set jm_register (fn jm_register [_name _chunks]
        (var _count 0)
        (do (def jeach (JR/iterableValues _chunks)) (var jindex 0)
            (while (< jindex (length jeach)) (var _chunk (jeach jindex)) (++ jindex)
                (do
            (if (not= (JR/bitAnd (length _chunk) 1) 0)
                (do
                (error (JR/newException "IOException" "Incomplete dialogue data"))))
            (set _count (JR/i32 (+ _count (JR/idiv (length _chunk) 2)))))))
        (var _bytes (JR/tagArray "B" (array/new-filled _count 0)))
        (var _index 0)
        (do (def jeach (JR/iterableValues _chunks)) (var jindex 0)
            (while (< jindex (length jeach)) (var _chunk (jeach jindex)) (++ jindex)
                (do
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length _chunk))
                    (do
                (var _high (JR/invoke (jstatic_HEX) :jm_indexOf (get _chunk _i)))
                (var _low (JR/invoke (jstatic_HEX) :jm_indexOf (get _chunk (JR/i32 (+ _i 1)))))
                (if (or (< _high 0) (< _low 0))
                    (do
                    (error (JR/newException "IOException" "Invalid dialogue data"))))
                (set (_bytes (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold)) (JR/i8 (JR/bitOr (JR/i32 (blshift _high 4)) _low))))
                    (do (set _i (JR/i32 (+ _i 2)))))))))
        (JR/invoke (jstatic_RESOURCES) :jm_put _name (JR/fromChars _bytes "UTF-8"))))
    
(set jm_load (fn jm_load [this _file]
        (if (or (or (or (or (= _file "") (JR/contains _file "..")) (JR/contains _file ":")) (JR/contains _file "/")) (JR/contains _file "\\"))
            (do
            (error (JR/newException "IOException" "Expected a local dialogue resource"))))
        (if (not (JR/invoke (jstatic_RESOURCES) :jm_containsKey _file))
            (do
            (error (JR/newException "IOException" (string "Missing dialogue file " (JR/str _file))))))
        (JR/invoke this :jm_read (JR/invoke (jstatic_RESOURCES) :jm_get _file))))
    
(set jm_read (fn jm_read [this _data]
        (var _tree (JSONArray/jnew_1 _data))
        (JR/invoke (this :f_branches) :jm_clear)
        (set (this :f_kind) "")
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _tree :jm_length))
                (do
            (var _node (JR/invoke _tree :jm_getJSONObject _i))
            (JR/invoke (this :f_branches) :jm_put (JR/invoke (JR/invoke _node :jm_getString "title") :jm_trim) (JR/invoke _node :jm_getString "body")))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_condition (fn jm_condition [this _text]
        (var _and (JR/indexOf _text " and "))
        (if (>= _and 0)
            (do
            (break (and (JR/invoke this :jm_condition (JR/substring _text 0 _and)) (JR/invoke this :jm_condition (JR/substring _text (JR/i32 (+ _and 5))))))))
        (var _eq (JR/indexOf _text "=="))
        (var _key (JR/trim (JR/invoke (if (< _eq 0) _text (JR/substring _text 0 _eq)) :jm_replace "$" "")))
        (var _expected (or (< _eq 0) (JR/equalsIgnoreCase "true" (JR/trim (JR/substring _text (JR/i32 (+ _eq 2)))))))
        (break (= (JR/invoke (this :f_flags) :jm_getOrDefault _key false) _expected))))
    
(set jm_active (fn jm_active [this]
        (or (JR/invoke (this :f_enabled) :jm_isEmpty) (JR/invoke (this :f_enabled) :jm_get (JR/i32 (- (JR/invoke (this :f_enabled) :jm_size) 1))))))
    
(set jm_start (fn jm_start [this _title _frame]
    (label jreturn
        (set (this :f_kind) "")
        (if (not (JR/invoke (this :f_branches) :jm_containsKey _title))
            (do
            (return jreturn)))
        (JR/invoke (this :f_visited) :jm_add _title)
        (JR/invoke (this :f_lines) :jm_clear)
        (JR/invoke (this :f_enabled) :jm_clear)
        (JR/invoke (this :f_choices) :jm_clear)
        (JR/invoke (this :f_destinations) :jm_clear)
        (set (this :f_cursor) 0)
        (set (this :f_waitUntil) 0)
        (set (this :f_line) "")
        (set (this :f_visible) 0)
        (var _body (JR/invoke (this :f_branches) :jm_get _title))
        (do
            (var _at 0)
            (while (< _at (length _body))
                (do
            (var _end (JR/indexOf _body (get "\n" 0) _at))
            (var _line (JR/trim (JR/substring _body _at (if (< _end 0) (length _body) _end))))
            (if (not (= _line ""))
                (do
                (JR/invoke (this :f_lines) :jm_add _line)))
            (set _at (if (< _end 0) (length _body) (JR/i32 (+ _end 1)))))))
        (JR/invoke this :jm_next _frame))))
    
(set jm_command (fn jm_command [this _token _frame]
        (var _space (JR/indexOf _token (get " " 0)))
        (var _name (if (< _space 0) _token (JR/substring _token 0 _space)))
        (var _arguments (if (< _space 0) "" (JR/trim (JR/substring _token (JR/i32 (+ _space 1))))))
        (if (= "if" _name)
            (do
            (JR/invoke (this :f_enabled) :jm_add (and (JR/invoke this :jm_active) (JR/invoke this :jm_condition _arguments))))
            (if (and (= "else" _name) (not (JR/invoke (this :f_enabled) :jm_isEmpty)))
            (do
            (var _prior (JR/invoke (this :f_enabled) :jm_remove (JR/i32 (- (JR/invoke (this :f_enabled) :jm_size) 1))))
            (JR/invoke (this :f_enabled) :jm_add (and (JR/invoke this :jm_active) (not _prior))))
            (if (and (= "endif" _name) (not (JR/invoke (this :f_enabled) :jm_isEmpty)))
            (do
            (JR/invoke (this :f_enabled) :jm_remove (JR/i32 (- (JR/invoke (this :f_enabled) :jm_size) 1))))
            (if (JR/invoke this :jm_active)
            (do
            (var _separator (JR/indexOf _arguments " to "))
            (if (and (= "set" _name) (> _separator 0))
                (do
                (JR/invoke (this :f_flags) :jm_put (JR/trim (JR/replace (JR/substring _arguments 0 _separator) "$" "")) (= (string/ascii-lower (JR/trim (JR/substring _arguments (JR/i32 (+ _separator 4))))) "true")))
                (if (= "wait" _name)
                (do
                (set (this :f_waitUntil) (JR/ladd (JR/currentTimeMillis) (Integer/jm_parseInt _arguments))))
                (do
                (if (not= (this :f_called) _frame)
                    (do
                    (JR/invoke (this :f_commands) :jm_clear)))
                (JR/invoke (this :f_commands) :jm_put _name _arguments)
                (set (this :f_command) _name)
                (set (this :f_parameters) _arguments)
                (set (this :f_called) _frame)))))))))))
    
(set jm_next (fn jm_next [this _frame]
    (label jreturn
        (set (this :f_kind) "")
        (JR/invoke (this :f_choices) :jm_clear)
        (JR/invoke (this :f_destinations) :jm_clear)
        (do
            (while (< (this :f_cursor) (JR/invoke (this :f_lines) :jm_size))
                (while true
            (var _value (JR/invoke (this :f_lines) :jm_get (do (def jold (this :f_cursor)) (set (this :f_cursor) (JR/i32 (+ (this :f_cursor) 1))) jold)))
            (do
                (while (and (JR/startsWith _value "<<") (JR/contains _value ">>"))
                    (do
                (var _end (JR/indexOf _value ">>"))
                (JR/invoke this :jm_command (JR/trim (JR/substring _value 2 _end)) _frame)
                (set _value (JR/trim (JR/substring _value (JR/i32 (+ _end 2))))))))
            (if (or (not (JR/invoke this :jm_active)) (= _value ""))
                (do
                (break)))
            (var _option (JR/indexOf _value "[["))
            (if (> _option 0)
                (do
                (JR/invoke (this :f_lines) :jm_add (this :f_cursor) (JR/substring _value _option))
                (set _value (JR/trim (JR/substring _value 0 _option)))))
            (if (and (JR/startsWith _value "[[") (JR/contains _value "]]"))
                (do
                (do
                    (while (and (JR/startsWith _value "[[") (JR/contains _value "]]"))
                        (do
                    (var _close (JR/indexOf _value "]]"))
                    (var _item (JR/trim (JR/substring _value 2 _close)))
                    (var _bar (JR/indexOf _item (get "|" 0)))
                    (JR/invoke (this :f_choices) :jm_add (if (< _bar 0) _item (JR/trim (JR/substring _item 0 _bar))))
                    (JR/invoke (this :f_destinations) :jm_add (JR/trim (JR/substring _item (JR/i32 (+ _bar 1)))))
                    (set _value (JR/trim (JR/substring _value (JR/i32 (+ _close 2))))))))
                (if (and (< (this :f_cursor) (JR/invoke (this :f_lines) :jm_size)) (JR/invoke (JR/invoke (this :f_lines) :jm_get (this :f_cursor)) :jm_startsWith "[["))
                    (do
                    (break)))
                (set (this :f_kind) "options")
                (set (this :f_selected) 0)
                (set (this :f_changed) _frame)
                (return jreturn)))
            (set (this :f_kind) "text")
            (JR/invoke (this :f_offsets) :jm_clear)
            (JR/invoke (this :f_directives) :jm_clear)
            (set (this :f_nextDirective) 0)
            (var _content (StringBuilder/jnew_0))
            (var _start 0)
            (do
                (var jbreak false)
                (while (and (not jbreak) (< _start (length _value)))
                    (while true
                (var _open (JR/indexOf _value "<<" _start))
                (var _close (if (< _open 0) (JR/i32 (- 1)) (JR/indexOf _value ">>" (JR/i32 (+ _open 2)))))
                (if (< _close 0)
                    (do
                    (JR/invoke _content :jm_append (JR/substring _value _start))
                    (do (set jbreak true) (break))))
                (JR/invoke _content :jm_append (JR/substring _value _start _open))
                (JR/invoke (this :f_offsets) :jm_add (JR/invoke _content :jm_length))
                (JR/invoke (this :f_directives) :jm_add (JR/trim (JR/substring _value (JR/i32 (+ _open 2)) _close)))
                (set _start (JR/i32 (+ _close 2))) (break))))
            (set (this :f_line) (JR/invoke _content :jm_toString))
            (set (this :f_visible) 0)
            (return jreturn) (break)))))))
    
(set jm_optionCount (fn jm_optionCount [this]
        (JR/invoke (this :f_choices) :jm_size)))
    
(set jm_option (fn jm_option [this _index]
        (if (and (>= _index 0) (< _index (JR/invoke (this :f_choices) :jm_size))) (JR/invoke (this :f_choices) :jm_get _index) "")))
    
(set jm_expression (fn jm_expression [this _function _argument]
    (label jreturn
        (do (def jswitch _function) (var _parts nil) (var _index nil) (var _text nil)
            (cond
                (or (= jswitch "LineText")) (do
                (return jreturn (this :f_line)))
                (or (= jswitch "ClippedLineText")) (do
                (return jreturn (JR/substring (this :f_line) 0 (this :f_visible))))
                (or (= jswitch "CommandParameter")) (do
                (if (= "-1" _argument)
                    (do
                    (return jreturn (this :f_command))))
                (var _parts (JR/split (this :f_parameters) " "))
                (var _index (Integer/jm_parseInt _argument))
                (return jreturn (if (and (>= _index 0) (< _index (length _parts))) (_parts _index) "")))
                (or (= jswitch "VerticalOptionsList")) (do
                (var _text (StringBuilder/jnew_0))
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (JR/invoke (this :f_choices) :jm_size))
                        (do
                    (if (> _i 0)
                        (do
                        (JR/invoke _text :jm_append (JR/charString (get "\n" 0)))))
                    (JR/invoke (JR/invoke _text :jm_append (if (= _i (this :f_selected)) _argument " ")) :jm_append (JR/invoke (this :f_choices) :jm_get _i)))
                        (do (set _i (JR/i32 (+ _i 1))))))
                (return jreturn (JR/invoke _text :jm_toString)))
                (do
                (return jreturn "")))))))
    
(set jm_select (fn jm_select [this _index _frame]
        (var _count (JR/invoke (this :f_choices) :jm_size))
        (if (= _count 0)
            (do
            (break)))
        (var _next (JR/irem (JR/i32 (+ (JR/irem _index _count) _count)) _count))
        (if (not= (this :f_selected) _next)
            (do
            (set (this :f_selected) _next)
            (set (this :f_changed) _frame)))))
    
(set jm_runDirectives (fn jm_runDirectives [this _frame]
        (do
            (while (and (< (this :f_nextDirective) (JR/invoke (this :f_offsets) :jm_size)) (<= (JR/invoke (this :f_offsets) :jm_get (this :f_nextDirective)) (this :f_visible)))
                (do
            (JR/invoke this :jm_command (JR/invoke (this :f_directives) :jm_get (do (def jold (this :f_nextDirective)) (set (this :f_nextDirective) (JR/i32 (+ (this :f_nextDirective) 1))) jold)) _frame))))))
    
(set jm_saveState (fn jm_saveState [this]
        (var _data (JSONObject/jnew_0))
        (var _variables (JSONObject/jnew_0))
        (var _seen (JSONObject/jnew_0))
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_flags) :jm_keySet))) (var jindex 0)
            (while (< jindex (length jeach)) (var _name (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _variables :jm_put _name (JR/invoke (this :f_flags) :jm_get _name)))))
        (do (def jeach (JR/iterableValues (this :f_visited))) (var jindex 0)
            (while (< jindex (length jeach)) (var _name (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _seen :jm_put _name true))))
        (JR/invoke _data :jm_put "variables" _variables)
        (JR/invoke _data :jm_put "visited" _seen)
        (JR/invoke _data :jm_toString)))
    
(set jm_loadState (fn jm_loadState [this _value]
    (label jreturn
        (if (= _value "")
            (do
            (return jreturn)))
        (var _data (JSONObject/jnew_1 _value))
        (var _variables (JR/invoke _data :jm_getJSONObject "variables"))
        (var _seen (JR/invoke _data :jm_getJSONObject "visited"))
        (JR/invoke (this :f_flags) :jm_clear)
        (JR/invoke (this :f_visited) :jm_clear)
        (do (def jeach (JR/iterableValues (JR/invoke _variables :jm_keysAsArray))) (var jindex 0)
            (while (< jindex (length jeach)) (var _key (jeach jindex)) (++ jindex)
                (do
            (JR/invoke (this :f_flags) :jm_put (JR/toString _key) (= (string/ascii-lower (JR/toString (JR/invoke _variables :jm_get (JR/toString _key)))) "true")))))
        (do (def jeach (JR/iterableValues (JR/invoke _seen :jm_keysAsArray))) (var jindex 0)
            (while (< jindex (length jeach)) (var _key (jeach jindex)) (++ jindex)
                (do
            (if (Boolean/jm_parseBoolean (JR/toString (JR/invoke _seen :jm_get (JR/toString _key))))
                (do
                (JR/invoke (this :f_visited) :jm_add (JR/toString _key))))))))))
    
(set jm_execute (fn jm_execute [this _instruction _type _frame]
    (label jreturn
        (do (def jswitch _type) (var _requested nil) (var _first nil) (var _path nil) (var _owner nil)
            (cond
                (or (= jswitch "KeyPressed")) (do
                (return jreturn (JR/invoke (_instruction :f_state) :jm_held (JR/invoke _instruction :jm_p 1))))
                (or (= jswitch "KeyReleased")) (do
                (return jreturn (JR/invoke (_instruction :f_state) :jm_justReleased (JR/invoke _instruction :jm_p 1))))
                (or (= jswitch "LoadDialogueFromJsonFile")) (do
                (JR/invoke this :jm_load (JR/invoke _instruction :jm_p 1))
                nil)
                (or (= jswitch "StartDialogueFromBranch")) (do
                (JR/invoke this :jm_start (JR/invoke _instruction :jm_text (JR/invoke _instruction :jm_p 0)) _frame)
                nil)
                (or (= jswitch "IsDialogueRunning")) (do
                (return jreturn (not (= (this :f_kind) ""))))
                (or (= jswitch "IsDialogueLineType")) (do
                (return jreturn (= (this :f_kind) (JR/invoke _instruction :jm_text (JR/invoke _instruction :jm_p 0)))))
                (or (= jswitch "IsCommandCalled")) (do
                (var _requested (JR/invoke _instruction :jm_text (JR/invoke _instruction :jm_p 0)))
                (if (or (not= (this :f_called) _frame) (not (JR/invoke (this :f_commands) :jm_containsKey _requested)))
                    (do
                    (return jreturn false)))
                (set (this :f_command) _requested)
                (set (this :f_parameters) (JR/invoke (this :f_commands) :jm_get _requested))
                (return jreturn true))
                (or (= jswitch "GoToNextLine")) (do
                (JR/invoke this :jm_next _frame)
                nil)
                (or (= jswitch "HasClippedTextScrollingCompleted")) (do
                (return jreturn (>= (this :f_visible) (length (this :f_line)))))
                (or (= jswitch "CompleteClippedTextScrolling")) (do
                (set (this :f_visible) (length (this :f_line)))
                (JR/invoke this :jm_runDirectives _frame)
                nil)
                (or (= jswitch "ScrollClippedText")) (do
                (if (and (< (this :f_visible) (length (this :f_line))) (JR/lge (JR/currentTimeMillis) (this :f_waitUntil)))
                    (do
                    (var _first (get (this :f_line) (do (def jold (this :f_visible)) (set (this :f_visible) (JR/i32 (+ (this :f_visible) 1))) jold)))
                    (if (and (and (>= _first 0xd800) (<= _first 0xdbff)) (< (this :f_visible) (length (this :f_line))))
                        (do
                        (set (this :f_visible) (JR/i32 (+ (this :f_visible) 1)))))
                    (JR/invoke this :jm_runDirectives _frame)))
                nil)
                (or (= jswitch "SelectPreviousOption")) (do
                (JR/invoke this :jm_select (JR/i32 (- (this :f_selected) 1)) _frame)
                nil)
                (or (= jswitch "SelectNextOption")) (do
                (JR/invoke this :jm_select (JR/i32 (+ (this :f_selected) 1)) _frame)
                nil)
                (or (= jswitch "SelectOption")) (do
                (JR/invoke this :jm_select (JR/d2i (JR/invoke _instruction :jm_n 0)) _frame)
                nil)
                (or (= jswitch "ConfirmSelectOption")) (do
                (if (not (JR/invoke (this :f_destinations) :jm_isEmpty))
                    (do
                    (JR/invoke this :jm_start (JR/invoke (this :f_destinations) :jm_get (this :f_selected)) _frame)))
                nil)
                (or (= jswitch "HasSelectedOptionChanged")) (do
                (return jreturn (= _frame (this :f_changed))))
                (or (= jswitch "WasBranchVisited")) (do
                (return jreturn (JR/invoke (this :f_visited) :jm_contains (JR/invoke _instruction :jm_text (JR/invoke _instruction :jm_p 0)))))
                (or (= jswitch "SetBooleanVariable")) (do
                (JR/invoke (this :f_flags) :jm_put (JR/invoke _instruction :jm_text (JR/invoke _instruction :jm_p 0)) (= (string/ascii-lower (JR/invoke _instruction :jm_p 1)) "true"))
                nil)
                (or (= jswitch "CompareDialogueStateBooleanVariable")) (do
                (return jreturn (= (JR/invoke (this :f_flags) :jm_getOrDefault (JR/invoke _instruction :jm_text (JR/invoke _instruction :jm_p 0)) false) (Boolean/jm_parseBoolean (JR/invoke _instruction :jm_p 1)))))
                (or (= jswitch "SaveState")) (do
                (JR/invoke (_instruction :f_variables) :jm_set (JR/invoke _instruction :jm_owner (JR/invoke _instruction :jm_p 0)) (JR/invoke _instruction :jm_p 0) (JR/invoke this :jm_saveState))
                nil)
                (or (= jswitch "LoadState")) (do
                (var _path (JR/invoke _instruction :jm_p 0))
                (var _owner (JR/invoke _instruction :jm_owner _path))
                (if (JR/invoke (_instruction :f_variables) :jm_has _owner _path)
                    (do
                    (JR/invoke this :jm_loadState (JR/toString (JR/invoke (_instruction :f_variables) :jm_get _owner _path)))))
                nil)
                (or (= jswitch "ClearState")) (do
                (JR/invoke (this :f_flags) :jm_clear)
                (JR/invoke (this :f_visited) :jm_clear)
                nil)
                (do
                (return jreturn false))))
        (return jreturn true))))

(set jproto @{:java-type "GDDialogueTree" :java-interfaces [] :jm_load jm_load :types_jm_load_1 ["Any" "String" ]  :jm_load_1 jm_load :jm_read jm_read :types_jm_read_1 ["Any" "String" ]  :jm_read_1 jm_read :jm_condition jm_condition :types_jm_condition_1 ["Any" "String" ]  :jm_condition_1 jm_condition :jm_active jm_active :jm_active_0 jm_active :jm_start jm_start :types_jm_start_2 ["Any" "String" "LONG" ]  :jm_start_2 jm_start :jm_command jm_command :types_jm_command_2 ["Any" "String" "LONG" ]  :jm_command_2 jm_command :jm_next jm_next :jm_next_1 jm_next :jm_optionCount jm_optionCount :jm_optionCount_0 jm_optionCount :jm_option jm_option :jm_option_1 jm_option :jm_expression jm_expression :types_jm_expression_2 ["Any" "String" "String" ]  :jm_expression_2 jm_expression :jm_select jm_select :jm_select_2 jm_select :jm_runDirectives jm_runDirectives :jm_runDirectives_1 jm_runDirectives :jm_saveState jm_saveState :jm_saveState_0 jm_saveState :jm_loadState jm_loadState :types_jm_loadState_1 ["Any" "String" ]  :jm_loadState_1 jm_loadState :jm_execute jm_execute :types_jm_execute_3 ["Any" "GDInstruction" "String" "LONG" ]  :jm_execute_3 jm_execute})


