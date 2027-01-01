;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
(ns GDDialogueTree)

(JR/register 'GDDialogueTree nil '[])

(def jsv_RESOURCES (atom nil))
(def jsv_HEX (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_RESOURCES [] (JR/ensure-init jclinit-state jclinit) @jsv_RESOURCES)
(defn jstatic_set_RESOURCES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RESOURCES v))
(defn jstatic_HEX [] (JR/ensure-init jclinit-state jclinit) @jsv_HEX)
(defn jstatic_set_HEX [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_HEX v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_RESOURCES (JR/jvm-new java.util.HashMap))
    (reset! jsv_HEX "0123456789abcdef")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :branches nil)
  (JR/fdefault this :visited nil)
  (JR/fdefault this :flags nil)
  (JR/fdefault this :lines nil)
  (JR/fdefault this :choices nil)
  (JR/fdefault this :destinations nil)
  (JR/fdefault this :enabled nil)
  (JR/fdefault this :offsets nil)
  (JR/fdefault this :directives nil)
  (JR/fdefault this :commands nil)
  (JR/fdefault this :nextDirective 0)
  (JR/fdefault this :kind nil)
  (JR/fdefault this :line nil)
  (JR/fdefault this :command nil)
  (JR/fdefault this :parameters nil)
  (JR/fdefault this :cursor 0)
  (JR/fdefault this :visible 0)
  (JR/fdefault this :selected 0)
  (JR/fdefault this :changed 0)
  (JR/fdefault this :called 0)
  (JR/fdefault this :waitUntil 0)
    (JR/fset this :branches (JR/jvm-new java.util.HashMap))
    (JR/fset this :visited (JR/jvm-new java.util.HashSet))
    (JR/fset this :flags (JR/jvm-new java.util.HashMap))
    (JR/fset this :lines (JR/jvm-new java.util.ArrayList))
    (JR/fset this :choices (JR/jvm-new java.util.ArrayList))
    (JR/fset this :destinations (JR/jvm-new java.util.ArrayList))
    (JR/fset this :enabled (JR/jvm-new java.util.ArrayList))
    (JR/fset this :offsets (JR/jvm-new java.util.ArrayList))
    (JR/fset this :directives (JR/jvm-new java.util.ArrayList))
    (JR/fset this :commands (JR/jvm-new java.util.HashMap))
    (JR/fset this :kind "")
    (JR/fset this :line "")
    (JR/fset this :command "")
    (JR/fset this :parameters "")
    (JR/fset this :changed (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :called (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDDialogueTree)] (jinit_0 o) o))

    
(defn jm_register_2 [p_name p_chunks]
  (let [this nil l_name p_name l_chunks p_chunks l_count (volatile! nil) l_ (volatile! nil) l_chunk (volatile! nil) l_bytes (volatile! nil) l_index (volatile! nil) l_high (volatile! nil) l_low (volatile! nil) l_i (volatile! nil) l_ (volatile! nil)]
        (vreset! l_count 0)
        (let [jfe_N77843 l_chunks jfi_N77843 (volatile! 0)]
            (JR/jfor false false (< @jfi_N77843 (JR/alen jfe_N77843)) (vswap! jfi_N77843 inc) (vreset! l_chunk (JR/aget* jfe_N77843 @jfi_N77843))
            (if (not (== (bit-and (JR/slength @l_chunk) 1) 0))
                (do
                (JR/jthrow (JR/jvm-new java.io.IOException "Incomplete dialogue data"))))
            (vreset! l_count (unchecked-int (unchecked-add @l_count (JR/idiv (JR/slength @l_chunk) 2))))))
        (vreset! l_bytes (JR/anew "BYTE" 1 @l_count))
        (vreset! l_index 0)
        (let [jfe_N78091 l_chunks jfi_N78091 (volatile! 0)]
            (JR/jfor false false (< @jfi_N78091 (JR/alen jfe_N78091)) (vswap! jfi_N78091 inc) (vreset! l_chunk (JR/aget* jfe_N78091 @jfi_N78091))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/slength @l_chunk)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 2))))
                (vreset! l_high (JR/invoke (GDDialogueTree/jstatic_HEX) :jm_indexOf_1 (JR/char-at @l_chunk @l_i)))
                (vreset! l_low (JR/invoke (GDDialogueTree/jstatic_HEX) :jm_indexOf_1 (JR/char-at @l_chunk (unchecked-int (unchecked-add @l_i 1)))))
                (if (or (< @l_high 0) (< @l_low 0))
                    (do
                    (JR/jthrow (JR/jvm-new java.io.IOException "Invalid dialogue data"))))
                (JR/aset* @l_bytes (JR/vinc l_index 1 :int true) (JR/i8 (bit-or (JR/ishl @l_high 4) @l_low)))))))
        (JR/invoke (GDDialogueTree/jstatic_RESOURCES) :jm_put_2 l_name (JR/new-string @l_bytes "UTF-8"))))

    
(defn jm_load_1 [this p_file]
  (let [ l_file p_file]
        (if (or (or (or (or (JR/invoke l_file :jm_isEmpty_0) (JR/invoke l_file :jm_contains_1 "..")) (JR/invoke l_file :jm_contains_1 ":")) (JR/invoke l_file :jm_contains_1 "/")) (JR/invoke l_file :jm_contains_1 "\\"))
            (do
            (JR/jthrow (JR/jvm-new java.io.IOException "Expected a local dialogue resource"))))
        (if (not (JR/invoke (GDDialogueTree/jstatic_RESOURCES) :jm_containsKey_1 l_file))
            (do
            (JR/jthrow (JR/jvm-new java.io.IOException (str (JR/s "Missing dialogue file ") (JR/s l_file))))))
        (GDDialogueTree/jm_read_1 this (JR/invoke (GDDialogueTree/jstatic_RESOURCES) :jm_get_1 l_file))))
(JR/signature 'GDDialogueTree :jm_load_1 "Ljava/lang/String;" 'jm_load_1)

    
(defn jm_read_1 [this p_data]
  (let [ l_data p_data l_tree (volatile! nil) l_node (volatile! nil) l_i (volatile! nil)]
        (vreset! l_tree (JSONArray/jnew_1 l_data))
        (JR/invoke (JR/fget this :branches) :jm_clear_0)
        (JR/fset this :kind "")
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke @l_tree :jm_length_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_node (JR/invoke @l_tree :jm_getJSONObject_1 @l_i))
            (JR/invoke (JR/fget this :branches) :jm_put_2 (JR/invoke (JR/invoke @l_node :jm_getString_1 "title") :jm_trim_0) (JR/invoke @l_node :jm_getString_1 "body"))))))
(JR/signature 'GDDialogueTree :jm_read_1 "Ljava/lang/String;" 'jm_read_1)

    
(defn jm_condition_1 [this p_text]
  (let [ l_text p_text l_and (volatile! nil) l_eq (volatile! nil) l_key (volatile! nil) l_expected (volatile! nil)](JR/method
        (vreset! l_and (JR/invoke l_text :jm_indexOf_1 " and "))
        (if (>= @l_and 0)
            (do
            (JR/jreturn (and (GDDialogueTree/jm_condition_1 this (JR/invoke l_text :jm_substring_2 0 @l_and)) (GDDialogueTree/jm_condition_1 this (JR/invoke l_text :jm_substring_1 (unchecked-int (unchecked-add @l_and 5))))))))
        (vreset! l_eq (JR/invoke l_text :jm_indexOf_1 "=="))
        (vreset! l_key (JR/invoke (JR/invoke (if (< @l_eq 0) l_text (JR/invoke l_text :jm_substring_2 0 @l_eq)) :jm_replace_2 "$" "") :jm_trim_0))
        (vreset! l_expected (or (< @l_eq 0) (JR/invoke "true" :jm_equalsIgnoreCase_1 (JR/invoke (JR/invoke l_text :jm_substring_1 (unchecked-int (unchecked-add @l_eq 2))) :jm_trim_0))))
        (= (JR/invoke (JR/fget this :flags) :jm_getOrDefault_2 @l_key false) @l_expected))))
(JR/signature 'GDDialogueTree :jm_condition_1 "Ljava/lang/String;" 'jm_condition_1)

    
(defn jm_active_0 [this]
  (let []
        (or (JR/invoke (JR/fget this :enabled) :jm_isEmpty_0) (JR/invoke (JR/fget this :enabled) :jm_get_1 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :enabled) :jm_size_0) 1))))))

    
(defn jm_start_2 [this p_title p_frame]
  (let [ l_title p_title l_frame p_frame l_body (volatile! nil) l_end (volatile! nil) l_line (volatile! nil) l_at (volatile! nil)](JR/method
        (JR/fset this :kind "")
        (if (not (JR/invoke (JR/fget this :branches) :jm_containsKey_1 l_title))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/fget this :visited) :jm_add_1 l_title)
        (JR/invoke (JR/fget this :lines) :jm_clear_0)
        (JR/invoke (JR/fget this :enabled) :jm_clear_0)
        (JR/invoke (JR/fget this :choices) :jm_clear_0)
        (JR/invoke (JR/fget this :destinations) :jm_clear_0)
        (JR/fset this :cursor 0)
        (JR/fset this :waitUntil 0)
        (JR/fset this :line "")
        (JR/fset this :visible 0)
        (vreset! l_body (JR/invoke (JR/fget this :branches) :jm_get_1 l_title))
        (do (vreset! l_at 0)
            (JR/jfor false false (< @l_at (JR/slength @l_body)) (do )
            (vreset! l_end (JR/invoke @l_body :jm_indexOf_2 \newline @l_at))
            (vreset! l_line (JR/invoke (JR/invoke @l_body :jm_substring_2 @l_at (if (< @l_end 0) (JR/slength @l_body) @l_end)) :jm_trim_0))
            (if (not (JR/invoke @l_line :jm_isEmpty_0))
                (do
                (JR/invoke (JR/fget this :lines) :jm_add_1 @l_line)))
            (vreset! l_at (if (< @l_end 0) (JR/slength @l_body) (unchecked-int (unchecked-add @l_end 1))))))
        (GDDialogueTree/jm_next_1 this l_frame))))
(JR/signature 'GDDialogueTree :jm_start_2 "Ljava/lang/String;J" 'jm_start_2)

    
(defn jm_command_2 [this p_token p_frame]
  (let [ l_token p_token l_frame p_frame l_space (volatile! nil) l_name (volatile! nil) l_arguments (volatile! nil) l_separator (volatile! nil) l_prior (volatile! nil)]
        (vreset! l_space (JR/invoke l_token :jm_indexOf_1 \space))
        (vreset! l_name (if (< @l_space 0) l_token (JR/invoke l_token :jm_substring_2 0 @l_space)))
        (vreset! l_arguments (if (< @l_space 0) "" (JR/invoke (JR/invoke l_token :jm_substring_1 (unchecked-int (unchecked-add @l_space 1))) :jm_trim_0)))
        (if (JR/sequals "if" @l_name)
            (do
            (JR/invoke (JR/fget this :enabled) :jm_add_1 (and (GDDialogueTree/jm_active_0 this) (GDDialogueTree/jm_condition_1 this @l_arguments))))
            (if (and (JR/sequals "else" @l_name) (not (JR/invoke (JR/fget this :enabled) :jm_isEmpty_0)))
            (do
            (vreset! l_prior (JR/remove-at (JR/fget this :enabled) (int (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :enabled) :jm_size_0) 1)))))
            (JR/invoke (JR/fget this :enabled) :jm_add_1 (and (GDDialogueTree/jm_active_0 this) (not @l_prior))))
            (if (and (JR/sequals "endif" @l_name) (not (JR/invoke (JR/fget this :enabled) :jm_isEmpty_0)))
            (do
            (JR/remove-at (JR/fget this :enabled) (int (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :enabled) :jm_size_0) 1)))))
            (if (GDDialogueTree/jm_active_0 this)
            (do
            (vreset! l_separator (JR/invoke @l_arguments :jm_indexOf_1 " to "))
            (if (and (JR/sequals "set" @l_name) (> @l_separator 0))
                (do
                (JR/invoke (JR/fget this :flags) :jm_put_2 (JR/invoke (JR/invoke (JR/invoke @l_arguments :jm_substring_2 0 @l_separator) :jm_replace_2 "$" "") :jm_trim_0) (JR/s (JR/invoke (JR/invoke @l_arguments :jm_substring_1 (unchecked-int (unchecked-add @l_separator 4))) :jm_trim_0))))
                (if (JR/sequals "wait" @l_name)
                (do
                (JR/fset this :waitUntil (unchecked-add (java.lang.System/currentTimeMillis) (java.lang.Integer/parseInt @l_arguments))))
                (do
                (if (not (== (JR/fget this :called) l_frame))
                    (do
                    (JR/invoke (JR/fget this :commands) :jm_clear_0)))
                (JR/invoke (JR/fget this :commands) :jm_put_2 @l_name @l_arguments)
                (JR/fset this :command @l_name)
                (JR/fset this :parameters @l_arguments)
                (JR/fset this :called l_frame)))))))))))
(JR/signature 'GDDialogueTree :jm_command_2 "Ljava/lang/String;J" 'jm_command_2)

    
(defn jm_next_1 [this p_frame]
  (let [ l_frame p_frame l_value (volatile! nil) l_end (volatile! nil) l_option (volatile! nil) l_close (volatile! nil) l_item (volatile! nil) l_bar (volatile! nil) l_content (volatile! nil) l_start (volatile! nil) l_open (volatile! nil)](JR/method
        (JR/fset this :kind "")
        (JR/invoke (JR/fget this :choices) :jm_clear_0)
        (JR/invoke (JR/fget this :destinations) :jm_clear_0)
        (JR/jwhile false true (< (JR/fget this :cursor) (JR/invoke (JR/fget this :lines) :jm_size_0))
            (vreset! l_value (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/finc this :cursor 1 :int true)))
            (JR/jwhile false false (and (JR/invoke @l_value :jm_startsWith_1 "<<") (JR/invoke @l_value :jm_contains_1 ">>"))
                (vreset! l_end (JR/invoke @l_value :jm_indexOf_1 ">>"))
                (GDDialogueTree/jm_command_2 this (JR/invoke (JR/invoke @l_value :jm_substring_2 2 @l_end) :jm_trim_0) l_frame)
                (vreset! l_value (JR/invoke (JR/invoke @l_value :jm_substring_1 (unchecked-int (unchecked-add @l_end 2))) :jm_trim_0)))
            (if (or (not (GDDialogueTree/jm_active_0 this)) (JR/invoke @l_value :jm_isEmpty_0))
                (do
                (JR/jcontinue)))
            (vreset! l_option (JR/invoke @l_value :jm_indexOf_1 "[["))
            (if (> @l_option 0)
                (do
                (JR/invoke (JR/fget this :lines) :jm_add_2 (JR/fget this :cursor) (JR/invoke @l_value :jm_substring_1 @l_option))
                (vreset! l_value (JR/invoke (JR/invoke @l_value :jm_substring_2 0 @l_option) :jm_trim_0))))
            (if (and (JR/invoke @l_value :jm_startsWith_1 "[[") (JR/invoke @l_value :jm_contains_1 "]]"))
                (do
                (JR/jwhile false false (and (JR/invoke @l_value :jm_startsWith_1 "[[") (JR/invoke @l_value :jm_contains_1 "]]"))
                    (vreset! l_close (JR/invoke @l_value :jm_indexOf_1 "]]"))
                    (vreset! l_item (JR/invoke (JR/invoke @l_value :jm_substring_2 2 @l_close) :jm_trim_0))
                    (vreset! l_bar (JR/invoke @l_item :jm_indexOf_1 \|))
                    (JR/invoke (JR/fget this :choices) :jm_add_1 (if (< @l_bar 0) @l_item (JR/invoke (JR/invoke @l_item :jm_substring_2 0 @l_bar) :jm_trim_0)))
                    (JR/invoke (JR/fget this :destinations) :jm_add_1 (JR/invoke (JR/invoke @l_item :jm_substring_1 (unchecked-int (unchecked-add @l_bar 1))) :jm_trim_0))
                    (vreset! l_value (JR/invoke (JR/invoke @l_value :jm_substring_1 (unchecked-int (unchecked-add @l_close 2))) :jm_trim_0)))
                (if (and (< (JR/fget this :cursor) (JR/invoke (JR/fget this :lines) :jm_size_0)) (JR/invoke (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/fget this :cursor)) :jm_startsWith_1 "[["))
                    (do
                    (JR/jcontinue)))
                (JR/fset this :kind "options")
                (JR/fset this :selected 0)
                (JR/fset this :changed l_frame)
                (JR/jreturn)))
            (JR/fset this :kind "text")
            (JR/invoke (JR/fget this :offsets) :jm_clear_0)
            (JR/invoke (JR/fget this :directives) :jm_clear_0)
            (JR/fset this :nextDirective 0)
            (vreset! l_content (JR/jvm-new java.lang.StringBuilder))
            (vreset! l_start 0)
            (JR/jwhile true false (< @l_start (JR/slength @l_value))
                (vreset! l_open (JR/invoke @l_value :jm_indexOf_2 "<<" @l_start))
                (vreset! l_close (if (< @l_open 0) (unchecked-int (unchecked-negate (JR/c2i 1))) (JR/invoke @l_value :jm_indexOf_2 ">>" (unchecked-int (unchecked-add @l_open 2)))))
                (if (< @l_close 0)
                    (do
                    (JR/invoke @l_content :jm_append_1 (JR/invoke @l_value :jm_substring_1 @l_start))
                    (JR/jbreak)))
                (JR/invoke @l_content :jm_append_1 (JR/invoke @l_value :jm_substring_2 @l_start @l_open))
                (JR/invoke (JR/fget this :offsets) :jm_add_1 (JR/invoke @l_content :jm_length_0))
                (JR/invoke (JR/fget this :directives) :jm_add_1 (JR/invoke (JR/invoke @l_value :jm_substring_2 (unchecked-int (unchecked-add @l_open 2)) @l_close) :jm_trim_0))
                (vreset! l_start (unchecked-int (unchecked-add @l_close 2))))
            (JR/fset this :line (JR/to-string-of @l_content))
            (JR/fset this :visible 0)
            (JR/jreturn)))))
(JR/signature 'GDDialogueTree :jm_next_1 "J" 'jm_next_1)

    
(defn jm_optionCount_0 [this]
  (let []
        (JR/invoke (JR/fget this :choices) :jm_size_0)))

    
(defn jm_option_1 [this p_index]
  (let [ l_index p_index]
        (if (and (>= l_index 0) (< l_index (JR/invoke (JR/fget this :choices) :jm_size_0))) (JR/invoke (JR/fget this :choices) :jm_get_1 l_index) "")))
(JR/signature 'GDDialogueTree :jm_option_1 "I" 'jm_option_1)

    
(defn jm_expression_2 [this p_function p_argument]
  (let [ l_function p_function l_argument p_argument l_parts (volatile! nil) l_index (volatile! nil) l_text (volatile! nil) l_i (volatile! nil)](JR/method
        (let [jswitch l_function]
            (cond
            (or (JR/case-eq jswitch "LineText")) (do
                (JR/jreturn (JR/fget this :line)))
            (or (JR/case-eq jswitch "ClippedLineText")) (do
                (JR/jreturn (JR/invoke (JR/fget this :line) :jm_substring_2 0 (JR/fget this :visible))))
            (or (JR/case-eq jswitch "CommandParameter")) (do
                (if (JR/sequals "-1" l_argument)
                    (do
                    (JR/jreturn (JR/fget this :command))))
                (vreset! l_parts (JR/invoke (JR/fget this :parameters) :jm_split_1 " "))
                (vreset! l_index (java.lang.Integer/parseInt l_argument))
                (JR/jreturn (if (and (>= @l_index 0) (< @l_index (JR/alen @l_parts))) (JR/aget* @l_parts @l_index) "")))
            (or (JR/case-eq jswitch "VerticalOptionsList")) (do
                (vreset! l_text (JR/jvm-new java.lang.StringBuilder))
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :choices) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                    (if (> @l_i 0)
                        (do
                        (JR/invoke @l_text :jm_append_1 \newline)))
                    (JR/invoke (JR/invoke @l_text :jm_append_1 (if (== @l_i (JR/fget this :selected)) l_argument " ")) :jm_append_1 (JR/invoke (JR/fget this :choices) :jm_get_1 @l_i))))
                (JR/jreturn (JR/to-string-of @l_text)))
            :else (do
                (JR/jreturn "")))))))
(JR/signature 'GDDialogueTree :jm_expression_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_expression_2)

    
(defn jm_select_2 [this p_index p_frame]
  (let [ l_index p_index l_frame p_frame l_count (volatile! nil) l_next (volatile! nil)](JR/method
        (vreset! l_count (JR/invoke (JR/fget this :choices) :jm_size_0))
        (if (== @l_count 0)
            (do
            (JR/jreturn)))
        (vreset! l_next (rem (unchecked-int (unchecked-add (rem l_index @l_count) @l_count)) @l_count))
        (if (not (== (JR/fget this :selected) @l_next))
            (do
            (JR/fset this :selected @l_next)
            (JR/fset this :changed l_frame))))))
(JR/signature 'GDDialogueTree :jm_select_2 "IJ" 'jm_select_2)

    
(defn jm_runDirectives_1 [this p_frame]
  (let [ l_frame p_frame]
        (JR/jwhile false false (and (< (JR/fget this :nextDirective) (JR/invoke (JR/fget this :offsets) :jm_size_0)) (<= (JR/invoke (JR/fget this :offsets) :jm_get_1 (JR/fget this :nextDirective)) (JR/fget this :visible)))
            (GDDialogueTree/jm_command_2 this (JR/invoke (JR/fget this :directives) :jm_get_1 (JR/finc this :nextDirective 1 :int true)) l_frame))))
(JR/signature 'GDDialogueTree :jm_runDirectives_1 "J" 'jm_runDirectives_1)

    
(defn jm_saveState_0 [this]
  (let [ l_data (volatile! nil) l_variables (volatile! nil) l_seen (volatile! nil) l_ (volatile! nil) l_name (volatile! nil) l_ (volatile! nil)]
        (vreset! l_data (JSONObject/jnew_0))
        (vreset! l_variables (JSONObject/jnew_0))
        (vreset! l_seen (JSONObject/jnew_0))
        (let [jfe_N87139 (JR/invoke (JR/invoke (JR/fget this :flags) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N87139 :jm_hasNext_0) (vreset! l_name (JR/invoke jfe_N87139 :jm_next_0))
            (JR/invoke @l_variables :jm_put_2 @l_name (JR/invoke (JR/fget this :flags) :jm_get_1 @l_name))))
        (let [jfe_N87260 (JR/invoke (JR/fget this :visited) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N87260 :jm_hasNext_0) (vreset! l_name (JR/invoke jfe_N87260 :jm_next_0))
            (JR/invoke @l_seen :jm_put_2 @l_name true)))
        (JR/invoke @l_data :jm_put_2 "variables" @l_variables)
        (JR/invoke @l_data :jm_put_2 "visited" @l_seen)
        (JR/to-string-of @l_data)))

    
(defn jm_loadState_1 [this p_value]
  (let [ l_value p_value l_data (volatile! nil) l_variables (volatile! nil) l_seen (volatile! nil) l_ (volatile! nil) l_key (volatile! nil) l_ (volatile! nil)](JR/method
        (if (JR/invoke l_value :jm_isEmpty_0)
            (do
            (JR/jreturn)))
        (vreset! l_data (JSONObject/jnew_1 l_value))
        (vreset! l_variables (JR/invoke @l_data :jm_getJSONObject_1 "variables"))
        (vreset! l_seen (JR/invoke @l_data :jm_getJSONObject_1 "visited"))
        (JR/invoke (JR/fget this :flags) :jm_clear_0)
        (JR/invoke (JR/fget this :visited) :jm_clear_0)
        (let [jfe_N87725 (JR/invoke (JR/invoke @l_variables :jm_keysAsArray_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N87725 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N87725 :jm_next_0))
            (JR/invoke (JR/fget this :flags) :jm_put_2 (JR/to-string-of @l_key) (JR/s (JR/to-string-of (JR/invoke @l_variables :jm_get_1 (JR/to-string-of @l_key)))))))
        (let [jfe_N87886 (JR/invoke (JR/invoke @l_seen :jm_keysAsArray_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N87886 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N87886 :jm_next_0))
            (if (java.lang.Boolean/parseBoolean (JR/to-string-of (JR/invoke @l_seen :jm_get_1 (JR/to-string-of @l_key))))
                (do
                (JR/invoke (JR/fget this :visited) :jm_add_1 (JR/to-string-of @l_key)))))))))
(JR/signature 'GDDialogueTree :jm_loadState_1 "Ljava/lang/String;" 'jm_loadState_1)

    
(defn jm_execute_3 [this p_instruction p_type p_frame]
  (let [ l_instruction p_instruction l_type p_type l_frame p_frame l_requested (volatile! nil) l_first (volatile! nil) l_path (volatile! nil) l_owner (volatile! nil)](JR/method
        (let [jswitch l_type]
            (cond
            (or (JR/case-eq jswitch "KeyPressed")) (do
                (JR/jreturn (JR/invoke (JR/fget l_instruction :state) :jm_held_1 (JR/invoke l_instruction :jm_p_1 1))))
            (or (JR/case-eq jswitch "KeyReleased")) (do
                (JR/jreturn (JR/invoke (JR/fget l_instruction :state) :jm_justReleased_1 (JR/invoke l_instruction :jm_p_1 1))))
            (or (JR/case-eq jswitch "LoadDialogueFromJsonFile")) (do
                (GDDialogueTree/jm_load_1 this (JR/invoke l_instruction :jm_p_1 1))
                nil)
            (or (JR/case-eq jswitch "StartDialogueFromBranch")) (do
                (GDDialogueTree/jm_start_2 this (JR/invoke l_instruction :jm_text_1 (JR/invoke l_instruction :jm_p_1 0)) l_frame)
                nil)
            (or (JR/case-eq jswitch "IsDialogueRunning")) (do
                (JR/jreturn (not (JR/invoke (JR/fget this :kind) :jm_isEmpty_0))))
            (or (JR/case-eq jswitch "IsDialogueLineType")) (do
                (JR/jreturn (JR/sequals (JR/fget this :kind) (JR/invoke l_instruction :jm_text_1 (JR/invoke l_instruction :jm_p_1 0)))))
            (or (JR/case-eq jswitch "IsCommandCalled")) (do
                (vreset! l_requested (JR/invoke l_instruction :jm_text_1 (JR/invoke l_instruction :jm_p_1 0)))
                (if (or (not (== (JR/fget this :called) l_frame)) (not (JR/invoke (JR/fget this :commands) :jm_containsKey_1 @l_requested)))
                    (do
                    (JR/jreturn false)))
                (JR/fset this :command @l_requested)
                (JR/fset this :parameters (JR/invoke (JR/fget this :commands) :jm_get_1 @l_requested))
                (JR/jreturn true))
            (or (JR/case-eq jswitch "GoToNextLine")) (do
                (GDDialogueTree/jm_next_1 this l_frame)
                nil)
            (or (JR/case-eq jswitch "HasClippedTextScrollingCompleted")) (do
                (JR/jreturn (>= (JR/fget this :visible) (JR/slength (JR/fget this :line)))))
            (or (JR/case-eq jswitch "CompleteClippedTextScrolling")) (do
                (JR/fset this :visible (JR/slength (JR/fget this :line)))
                (GDDialogueTree/jm_runDirectives_1 this l_frame)
                nil)
            (or (JR/case-eq jswitch "ScrollClippedText")) (do
                (if (and (< (JR/fget this :visible) (JR/slength (JR/fget this :line))) (>= (java.lang.System/currentTimeMillis) (JR/fget this :waitUntil)))
                    (do
                    (vreset! l_first (JR/char-at (JR/fget this :line) (JR/finc this :visible 1 :int true)))
                    (if (and (and (>= (JR/c2i @l_first) (unchecked-int 0xd800)) (<= (JR/c2i @l_first) (unchecked-int 0xdbff))) (< (JR/fget this :visible) (JR/slength (JR/fget this :line))))
                        (do
                        (JR/finc this :visible 1 :int false)))
                    (GDDialogueTree/jm_runDirectives_1 this l_frame)))
                nil)
            (or (JR/case-eq jswitch "SelectPreviousOption")) (do
                (GDDialogueTree/jm_select_2 this (unchecked-int (unchecked-subtract (JR/fget this :selected) 1)) l_frame)
                nil)
            (or (JR/case-eq jswitch "SelectNextOption")) (do
                (GDDialogueTree/jm_select_2 this (unchecked-int (unchecked-add (JR/fget this :selected) 1)) l_frame)
                nil)
            (or (JR/case-eq jswitch "SelectOption")) (do
                (GDDialogueTree/jm_select_2 this (JR/d2i (JR/invoke l_instruction :jm_n_1 0)) l_frame)
                nil)
            (or (JR/case-eq jswitch "ConfirmSelectOption")) (do
                (if (not (JR/invoke (JR/fget this :destinations) :jm_isEmpty_0))
                    (do
                    (GDDialogueTree/jm_start_2 this (JR/invoke (JR/fget this :destinations) :jm_get_1 (JR/fget this :selected)) l_frame)))
                nil)
            (or (JR/case-eq jswitch "HasSelectedOptionChanged")) (do
                (JR/jreturn (== l_frame (JR/fget this :changed))))
            (or (JR/case-eq jswitch "WasBranchVisited")) (do
                (JR/jreturn (JR/invoke (JR/fget this :visited) :jm_contains_1 (JR/invoke l_instruction :jm_text_1 (JR/invoke l_instruction :jm_p_1 0)))))
            (or (JR/case-eq jswitch "SetBooleanVariable")) (do
                (JR/invoke (JR/fget this :flags) :jm_put_2 (JR/invoke l_instruction :jm_text_1 (JR/invoke l_instruction :jm_p_1 0)) (JR/s (JR/invoke l_instruction :jm_p_1 1)))
                nil)
            (or (JR/case-eq jswitch "CompareDialogueStateBooleanVariable")) (do
                (JR/jreturn (JR/eq (JR/invoke (JR/fget this :flags) :jm_getOrDefault_2 (JR/invoke l_instruction :jm_text_1 (JR/invoke l_instruction :jm_p_1 0)) false) (java.lang.Boolean/parseBoolean (JR/invoke l_instruction :jm_p_1 1)))))
            (or (JR/case-eq jswitch "SaveState")) (do
                (JR/invoke (JR/fget l_instruction :variables) :jm_set_3 (JR/invoke l_instruction :jm_owner_1 (JR/invoke l_instruction :jm_p_1 0)) (JR/invoke l_instruction :jm_p_1 0) (GDDialogueTree/jm_saveState_0 this))
                nil)
            (or (JR/case-eq jswitch "LoadState")) (do
                (vreset! l_path (JR/invoke l_instruction :jm_p_1 0))
                (vreset! l_owner (JR/invoke l_instruction :jm_owner_1 @l_path))
                (if (JR/invoke (JR/fget l_instruction :variables) :jm_has_2 @l_owner @l_path)
                    (do
                    (GDDialogueTree/jm_loadState_1 this (JR/to-string-of (JR/invoke (JR/fget l_instruction :variables) :jm_get_2 @l_owner @l_path)))))
                nil)
            (or (JR/case-eq jswitch "ClearState")) (do
                (JR/invoke (JR/fget this :flags) :jm_clear_0)
                (JR/invoke (JR/fget this :visited) :jm_clear_0)
                nil)
            :else (do
                (JR/jreturn false))))
        true)))
(JR/signature 'GDDialogueTree :jm_execute_3 "Lorg/allbinary/game/canvas/GDInstruction;Ljava/lang/String;J" 'jm_execute_3)



