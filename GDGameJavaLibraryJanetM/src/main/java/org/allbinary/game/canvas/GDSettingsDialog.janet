# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_STYLE_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_PLAIN" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(defn- Graphics/jstatic_TOP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_TOP" args))
(defn- Graphics/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_LEFT" args))
(import ../../../../java/lang/Long :as Long)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Original dialog bounds and labels, shared settings by storage name. 
# Java class GDSettingsDialog
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jcell_SLIDER :jnone)
(var jstatic_SLIDER nil)
(var jsetstatic_SLIDER nil)
(var jcell_TOGGLE :jnone)
(var jstatic_TOGGLE nil)
(var jsetstatic_TOGGLE nil)
(var jcell_CHOICE :jnone)
(var jstatic_CHOICE nil)
(var jsetstatic_CHOICE nil)
(var jnew_9 nil)
(var jm_add nil)
(var jm_slider nil)
(var jm_toggle nil)
(var jm_choice nil)
(var jm_describe nil)
(var jm_reset nil)
(var jm_open nil)
(var jm_close nil)
(var jm_page nil)
(var jm_rowCount nil)
(var jm_wasClosed nil)
(var jm_moved nil)
(var jm_changed nil)
(var jm_clicked nil)
(var jm_count nil)
(var jm_row nil)
(var jm_capacity nil)
(var jm_top nil)
(var jm_contains nil)
(var jm_adjust nil)
(var jm_select nil)
(var jm_input nil)
(var jm_box nil)
(var jm_text nil)
(var jm_center nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDSettingsDialog/")
(var Values/jproto nil)
(var Values/jnew_0 nil)
(var Values/jm_bind nil)
(var Values/jm_clear nil)
(var Values/jm_register nil)
(var Values/jm_write nil)
(var Values/jm_number nil)
(var Values/jm_label_1 nil)
(var Item/jproto nil)
(var Item/jnew_8 nil)
(var Item/jm_assign nil)
(var Item/jm_label_0 nil)
(var Row/jproto nil)
(var Row/jnew_3 nil)

# Java member class Values
(def- jenv_Values (make-env (curenv)))
(each jform '[
# Java class Values
(var jproto nil)
(var jnew_0 nil)
(var jm_bind nil)
(var jm_clear nil)
(var jm_register nil)
(var jm_write nil)
(var jm_number nil)
(var jm_label_1 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Values" :jname "org.allbinary.game.canvas.Values" :f_settings nil :f_active nil :f_client nil} jproto))
        (put this :f_settings (HashMap/jnew_0))
        (put this :f_active "")
        
    this))

        
(set jm_bind (fn jm_bind [this _client]
            (set (this :f_client) _client)))
        
(set jm_clear (fn jm_clear [this]
            (JR/invoke (this :f_settings) :jm_clear)
            (set (this :f_active) "")))
        
(set jm_register (fn jm_register [this _state _dialog _item]
            (set (this :f_active) (_dialog :f_storage))
            (var _key (string (string (JR/str (this :f_active)) "/") (JR/str (_item :f_id))))
            (if (JR/invoke (this :f_settings) :jm_containsKey _key)
                (do
                (break (JR/invoke (this :f_settings) :jm_get _key))))
            (if (and (_dialog :f_save) (not (= (this :f_active) "")))
                (do
                (var _record (JR/invoke _state :jm_load (this :f_active) (this :f_client) true))
                (if (JR/invoke _record :jm_has (_item :f_id))
                    (do
                    (var _entry (JR/invoke _record :jm_get (_item :f_id)))
                    (var _number (if (JR/instanceOf _entry "JSONObject") (JR/invoke _entry :jm_get "value") _entry))
                    (JR/invoke _item :jm_assign (Double/jm_parseDouble (JR/toString _number)))))))
            (JR/invoke (this :f_settings) :jm_put _key _item)
            (break _item)))
        
(set jm_write (fn jm_write [this _state _dialog _item]
            (set (this :f_active) (_dialog :f_storage))
            (if (and (_dialog :f_save) (not (= (this :f_active) "")))
                (do
                (JR/invoke _state :jm_storeValue (this :f_active) (JR/invoke _state :jm_load (this :f_active) (this :f_client) false) (_item :f_id) (_item :f_value) (this :f_client))))))
        
(set jm_number (fn jm_number [this _id]
            (var _key (string (string (JR/str (this :f_active)) "/") (JR/str _id)))
            (if (JR/invoke (this :f_settings) :jm_containsKey _key) ((JR/invoke (this :f_settings) :jm_get _key) :f_value) 0)))
        
(set jm_label_1 (fn jm_label_1 [this _id]
            (var _key (string (string (JR/str (this :f_active)) "/") (JR/str _id)))
            (if (JR/invoke (this :f_settings) :jm_containsKey _key) (JR/invoke (JR/invoke (this :f_settings) :jm_get _key) :jm_label) "")))

(set jproto @{:java-type "Values" :java-interfaces [] :jm_bind jm_bind :types_jm_bind_1 ["Any" "AbeClientInformationInterface" ]  :jm_bind_1 jm_bind :jm_clear jm_clear :jm_clear_0 jm_clear :jm_register jm_register :types_jm_register_3 ["Any" "GDInstructionState" "GDSettingsDialog" "Item" ]  :jm_register_3 jm_register :jm_write jm_write :types_jm_write_3 ["Any" "GDInstructionState" "GDSettingsDialog" "Item" ]  :jm_write_3 jm_write :jm_number jm_number :types_jm_number_1 ["Any" "String" ]  :jm_number_1 jm_number :jm_label_1 jm_label_1 :types_jm_label_1 ["Any" "String" ] })

] (eval jform jenv_Values))
(JR/mergeClass (curenv) jenv_Values "Values/")

# Java member class Item
(def- jenv_Item (make-env (curenv)))
(each jform '[
# Java class Item
(var jproto nil)
(var jnew_8 nil)
(var jm_assign nil)
(var jm_label_0 nil)

        
(set jnew_8 (fn jnew_8 [_kind _id _low _high _step _initial _choices _suffix]
    (var this (JR/constructorTable @{:jclass "Item" :jname "org.allbinary.game.canvas.Item" :f_kind 0 :f_id nil :f_low 0.0 :f_high 0.0 :f_step 0.0 :f_initial 0.0 :f_choices nil :f_suffix nil :f_value 0.0} jproto))
        
        
        
        
        
        
        
        
        
            (set (this :f_kind) _kind)
            (set (this :f_id) _id)
            (set (this :f_low) _low)
            (set (this :f_high) (max _low _high))
            (set (this :f_step) (if (> _step 0) _step 1))
            (set (this :f_initial) _initial)
            (set (this :f_choices) _choices)
            (set (this :f_suffix) _suffix)
            (JR/invoke this :jm_assign _initial)
    this))
        
(set jm_assign (fn jm_assign [this _requested]
            (var _snapped (+ (this :f_low) (* (JR/l2d (JR/javaRound (/ (- _requested (this :f_low)) (this :f_step)) false)) (this :f_step))))
            (set (this :f_value) (max (this :f_low) (min (this :f_high) (/ (JR/l2d (JR/javaRound (* _snapped 1000000.0) false)) 1000000.0))))))
        
(set jm_label_0 (fn jm_label_0 [this]
            (if (= (this :f_kind) (GDSettingsDialog/jstatic_TOGGLE))
                (do
                (break (if (>= (this :f_value) 0.5) "On" "Off"))))
            (if (and (= (this :f_kind) (GDSettingsDialog/jstatic_CHOICE)) (> (length (this :f_choices)) 0))
                (do
                (break (JR/invoke ((this :f_choices) (JR/d2i (this :f_value))) :jm_trim))))
            (break (string (JR/str (if (= (this :f_value) (JR/l2d (JR/d2l (this :f_value)))) (JR/str (JR/d2l (this :f_value))) (JR/float (this :f_value)))) (JR/str (this :f_suffix))))))

(set jproto @{:java-type "Item" :java-interfaces [] :jm_assign jm_assign :jm_assign_1 jm_assign :jm_label_0 jm_label_0})

] (eval jform jenv_Item))
(JR/mergeClass (curenv) jenv_Item "Item/")

# Java member class Row
(def- jenv_Row (make-env (curenv)))
(each jform '[
# Java class Row
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_item _caption _category]
    (var this (JR/constructorTable @{:jclass "Row" :jname "org.allbinary.game.canvas.Row" :f_item nil :f_caption nil :f_category nil :f_description nil} jproto))
        
        
        
        (put this :f_description "")
            (set (this :f_item) _item)
            (set (this :f_caption) _caption)
            (set (this :f_category) _category)
    this))

(set jproto @{:java-type "Row" :java-interfaces [] })

] (eval jform jenv_Row))
(JR/mergeClass (curenv) jenv_Row "Row/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_9 false false false false "" "" "" (JR/tagArray "I" (array/new-filled 0 0)) (array/new-filled 0 nil))))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jstatic_SLIDER (fn jstatic_SLIDER []
  (when (= jcell_SLIDER :jnone) (set jcell_SLIDER 0))
  jcell_SLIDER))
(set jsetstatic_SLIDER (fn jsetstatic_SLIDER [value] (set jcell_SLIDER value)))

(set jstatic_TOGGLE (fn jstatic_TOGGLE []
  (when (= jcell_TOGGLE :jnone) (set jcell_TOGGLE 1))
  jcell_TOGGLE))
(set jsetstatic_TOGGLE (fn jsetstatic_TOGGLE [value] (set jcell_TOGGLE value)))

(set jstatic_CHOICE (fn jstatic_CHOICE []
  (when (= jcell_CHOICE :jnone) (set jcell_CHOICE 2))
  jcell_CHOICE))
(set jsetstatic_CHOICE (fn jsetstatic_CHOICE [value] (set jcell_CHOICE value)))

    
(set jnew_9 (fn jnew_9 [_pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons]
    (var this (JR/constructorTable @{:jclass "GDSettingsDialog" :jname "org.allbinary.game.canvas.GDSettingsDialog" :f_pause false :f_freeze false :f_save false :f_closeOnEscape false :f_title nil :f_storage nil :f_resetLabel nil :f_bounds nil :f_buttons nil :f_rows nil :f_categories nil :f_page 0 :f_selection 0 :f_first 0 :f_previousScale 0.0 :f_lastInput 0 :f_changed 0 :f_moved 0 :f_closed 0 :f_clicked nil} jproto))
    
    
    
    
    
    
    
    
    
    (put this :f_rows (ArrayList/jnew_0))
    (put this :f_categories (ArrayList/jnew_0))
    
    
    
    (put this :f_previousScale 1)
    (put this :f_lastInput (JR/i32 (- 1)))
    (put this :f_changed (JR/i32 (- 1)))
    (put this :f_moved (JR/i32 (- 1)))
    (put this :f_closed (JR/i32 (- 1)))
    (put this :f_clicked "")
        (set (this :f_pause) _pause)
        (set (this :f_freeze) _freeze)
        (set (this :f_save) _save)
        (set (this :f_closeOnEscape) _closeOnEscape)
        (set (this :f_title) _title)
        (set (this :f_storage) _storage)
        (set (this :f_resetLabel) _resetLabel)
        (set (this :f_bounds) _bounds)
        (set (this :f_buttons) _buttons)
    this))
    
(set jm_add (fn jm_add [this _state _item _caption _category]
    (label jreturn
        (do (def jeach (JR/iterableValues (this :f_rows))) (var jindex 0)
            (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                (do
            (if (= ((_row :f_item) :f_id) (_item :f_id))
                (do
                (return jreturn))))))
        (var _shared (JR/invoke (_state :f_dialogs) :jm_register _state this _item))
        (JR/invoke (this :f_rows) :jm_add (Row/jnew_3 _shared _caption _category))
        (if (not (JR/invoke (this :f_categories) :jm_contains _category))
            (do
            (JR/invoke (this :f_categories) :jm_add _category))))))
    
(set jm_slider (fn jm_slider [this _state _id _label _low _high _initial _step _suffix _group]
        (JR/invoke this :jm_add _state (Item/jnew_8 (jstatic_SLIDER) _id _low _high _step _initial (array/new-filled 0 nil) _suffix) _label _group)))
    
(set jm_toggle (fn jm_toggle [this _state _id _label _on _group]
        (JR/invoke this :jm_add _state (Item/jnew_8 (jstatic_TOGGLE) _id 0 1 1 (if _on 1 0) (array/new-filled 0 nil) "") _label _group)))
    
(set jm_choice (fn jm_choice [this _state _id _label _values _initial _group]
        (var _options (JR/split _values ","))
        (JR/invoke this :jm_add _state (Item/jnew_8 (jstatic_CHOICE) _id 0 (JR/i32 (- (length _options) 1)) 1 _initial _options "") _label _group)))
    
(set jm_describe (fn jm_describe [this _id _text]
        (do (def jeach (JR/iterableValues (this :f_rows))) (var jindex 0)
            (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                (do
            (if (= ((_row :f_item) :f_id) _id)
                (do
                (set (_row :f_description) _text))))))))
    
(set jm_reset (fn jm_reset [this _layer]
        (JR/invoke (this :f_rows) :jm_clear)
        (JR/invoke (this :f_categories) :jm_clear)
        (set (this :f_lastInput) (JR/i32 (- 1)))
        (set (this :f_closed) (JR/i32 (- 1)))
        (set (this :f_moved) (JR/i32 (- 1)))
        (set (this :f_changed) (JR/i32 (- 1)))
        (set (this :f_clicked) "")
        (JR/invoke _layer :jm_setVisible false)))
    
(set jm_open (fn jm_open [this _state _layer]
        (if (and (not (JR/invoke _layer :jm_isVisible)) (this :f_freeze))
            (do
            (set (this :f_previousScale) (_state :f_timeScale))
            (set (_state :f_timeScale) 0)))
        (if (not (this :f_pause))
            (do
            (set ((_state :f_dialogs) :f_active) (this :f_storage))))
        (set (this :f_page) 0)
        (set (this :f_selection) 0)
        (set (this :f_first) 0)
        (set (this :f_lastInput) (JR/invoke _state :jm_frameIndex))
        (set (this :f_closed) (JR/i32 (- 1)))
        (set (this :f_clicked) "")
        (JR/invoke _layer :jm_setVisible true)))
    
(set jm_close (fn jm_close [this _state _layer]
        (if (this :f_freeze)
            (do
            (set (_state :f_timeScale) (this :f_previousScale))))
        (set (this :f_closed) (JR/invoke _state :jm_frameIndex))
        (JR/invoke _layer :jm_setVisible false)))
    
(set jm_page (fn jm_page [this]
        (this :f_page)))
    
(set jm_rowCount (fn jm_rowCount [this]
        (JR/invoke (this :f_rows) :jm_size)))
    
(set jm_wasClosed (fn jm_wasClosed [this _frame]
        (= (this :f_closed) _frame)))
    
(set jm_moved (fn jm_moved [this _frame]
        (= (this :f_moved) _frame)))
    
(set jm_changed (fn jm_changed [this _frame]
        (= (this :f_changed) _frame)))
    
(set jm_clicked (fn jm_clicked [this _name]
        (and (not (= _name "")) (JR/equalsIgnoreCase (this :f_clicked) _name))))
    
(set jm_count (fn jm_count [this]
    (label jreturn
        (if (this :f_pause)
            (do
            (return jreturn (length (this :f_buttons)))))
        (if (JR/invoke (this :f_categories) :jm_isEmpty)
            (do
            (return jreturn 0)))
        (var _count 0)
        (var _category (JR/invoke (this :f_categories) :jm_get (this :f_page)))
        (do (def jeach (JR/iterableValues (this :f_rows))) (var jindex 0)
            (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                (do
            (if (= (_row :f_category) _category)
                (do
                (set _count (JR/i32 (+ _count 1))))))))
        (return jreturn _count))))
    
(set jm_row (fn jm_row [this _index]
    (label jreturn
        (var _category (JR/invoke (this :f_categories) :jm_get (this :f_page)))
        (var _current 0)
        (do (def jeach (JR/iterableValues (this :f_rows))) (var jindex 0)
            (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                (do
            (if (and (= (_row :f_category) _category) (= (do (def jold _current) (set _current (JR/i32 (+ _current 1))) jold) _index))
                (do
                (return jreturn _row))))))
        (error (JR/newException "IndexOutOfBoundsException" (string "Settings row " (JR/str _index)))))))
    
(set jm_capacity (fn jm_capacity [this]
        (if (this :f_pause)
            (do
            (break (length (this :f_buttons)))))
        (break (max 1 (JR/idiv (JR/i32 (+ ((this :f_bounds) 22) ((this :f_bounds) 2))) (JR/i32 (+ ((this :f_bounds) 6) ((this :f_bounds) 2))))))))
    
(set jm_top (fn jm_top [this _index]
        (JR/i32 (+ ((this :f_bounds) 4) (JR/imul (JR/i32 (- _index (this :f_first))) (JR/i32 (+ ((this :f_bounds) 6) ((this :f_bounds) 2))))))))
    
(set jm_contains (fn jm_contains [_bounds _offset _x _y]
        (and (and (and (>= _x (_bounds _offset)) (>= _y (_bounds (JR/i32 (+ _offset 1))))) (< _x (JR/i32 (+ (_bounds _offset) (_bounds (JR/i32 (+ _offset 2))))))) (< _y (JR/i32 (+ (_bounds (JR/i32 (+ _offset 1))) (_bounds (JR/i32 (+ _offset 3)))))))))
    
(set jm_adjust (fn jm_adjust [this _state _item _desired]
        (var _previous (_item :f_value))
        (JR/invoke _item :jm_assign _desired)
        (if (not= _previous (_item :f_value))
            (do
            (set (this :f_changed) (JR/invoke _state :jm_frameIndex))
            (JR/invoke (_state :f_dialogs) :jm_write _state this _item)))))
    
(set jm_select (fn jm_select [this _state _index]
        (if (not= (this :f_selection) _index)
            (do
            (set (this :f_moved) (JR/invoke _state :jm_frameIndex))))
        (set (this :f_selection) _index)
        (set (this :f_first) (max 0 (min (this :f_first) _index)))
        (if (>= _index (JR/i32 (+ (this :f_first) (JR/invoke this :jm_capacity))))
            (do
            (set (this :f_first) (JR/i32 (+ (JR/i32 (- _index (JR/invoke this :jm_capacity))) 1)))))))
    
(set jm_input (fn jm_input [this _state _layer]
    (label jreturn
        (var _frame (JR/invoke _state :jm_frameIndex))
        (if (= (this :f_lastInput) _frame)
            (do
            (return jreturn)))
        (set (this :f_lastInput) _frame)
        (set (this :f_clicked) "")
        (if (not (JR/invoke _layer :jm_isVisible))
            (do
            (return jreturn)))
        (var _px (JR/invoke _state :jm_dialogCoordinate _layer true))
        (var _py (JR/invoke _state :jm_dialogCoordinate _layer false))
        (if (or (and (this :f_closeOnEscape) (JR/invoke _state :jm_justPressed "Escape")) (and (not (this :f_pause)) (jm_contains (this :f_bounds) 11 _px _py)))
            (do
            (JR/invoke this :jm_close _state _layer)
            (return jreturn)))
        (if (not (this :f_pause))
            (do
            (if (jm_contains (this :f_bounds) 15 _px _py)
                (do
                (do (def jeach (JR/iterableValues (this :f_rows))) (var jindex 0)
                    (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                        (do
                    (JR/invoke this :jm_adjust _state (_row :f_item) ((_row :f_item) :f_initial)))))
                (return jreturn)))
            (if (and (and (and (> (JR/invoke (this :f_categories) :jm_size) 1) (>= _py ((this :f_bounds) 8))) (< _py (JR/i32 (+ ((this :f_bounds) 8) ((this :f_bounds) 10))))) (>= _px ((this :f_bounds) 7)))
                (do
                (var _requested (JR/idiv (JR/i32 (- _px ((this :f_bounds) 7))) (JR/i32 (+ ((this :f_bounds) 9) ((this :f_bounds) 2)))))
                (if (and (< _requested (JR/invoke (this :f_categories) :jm_size)) (not= _requested (this :f_page)))
                    (do
                    (set (this :f_page) _requested)
                    (set (this :f_first) 0)
                    (set (this :f_selection) 0)
                    (set (this :f_moved) _frame)))
                (return jreturn)))))
        (var _count (JR/invoke this :jm_count))
        (if (= _count 0)
            (do
            (return jreturn)))
        (if (or (JR/invoke _state :jm_justPressed "Up") (JR/invoke _state :jm_justPressed "w"))
            (do
            (JR/invoke this :jm_select _state (JR/irem (JR/i32 (- (JR/i32 (+ (this :f_selection) _count)) 1)) _count))))
        (if (or (JR/invoke _state :jm_justPressed "Down") (JR/invoke _state :jm_justPressed "s"))
            (do
            (JR/invoke this :jm_select _state (JR/irem (JR/i32 (+ (this :f_selection) 1)) _count))))
        (var _left ((this :f_bounds) 3))
        (var _width ((this :f_bounds) 5))
        (var _hit false)
        (if (and (>= _px _left) (< _px (JR/i32 (+ _left _width))))
            (do
            (do
                (var _i (this :f_first))
                (var jbreak false)
                (while (and (not jbreak) (< (let [jv _i] jv) (min _count (JR/i32 (+ (this :f_first) (JR/invoke this :jm_capacity))))))
                    (while true
                (if (and (>= _py (JR/invoke this :jm_top _i)) (< _py (JR/i32 (+ (JR/invoke this :jm_top _i) ((this :f_bounds) 6)))))
                    (do
                    (JR/invoke this :jm_select _state _i)
                    (set _hit true)
                    (do (set jbreak true) (break)))) (break))
                    (unless jbreak (set _i (JR/i32 (+ _i 1))))))))
        (var _confirm (or (JR/invoke _state :jm_justPressed "Return") (JR/invoke _state :jm_justPressed "Space")))
        (if (this :f_pause)
            (do
            (if (or _hit _confirm)
                (do
                (set (this :f_clicked) ((this :f_buttons) (this :f_selection)))
                (JR/invoke this :jm_close _state _layer)))
            (return jreturn)))
        (var _previous (or (JR/invoke _state :jm_justPressed "Left") (JR/invoke _state :jm_justPressed "a")))
        (var _next (or (JR/invoke _state :jm_justPressed "Right") (JR/invoke _state :jm_justPressed "d")))
        (if (and (and (and (not _hit) (not _previous)) (not _next)) (not _confirm))
            (do
            (return jreturn)))
        (var _item ((JR/invoke this :jm_row (this :f_selection)) :f_item))
        (if (= (_item :f_kind) (jstatic_TOGGLE))
            (do
            (JR/invoke this :jm_adjust _state _item (if (>= (_item :f_value) 0.5) 0 1)))
            (if (= (_item :f_kind) (jstatic_CHOICE))
            (do
            (var _step (if (or _previous (and _hit (< _px (JR/i32 (+ _left (JR/idiv (JR/i32 (* _width 3)) 5)))))) (JR/i32 (- 1)) 1))
            (var _size (length (_item :f_choices)))
            (if (> _size 0)
                (do
                (JR/invoke this :jm_adjust _state _item (JR/irem (JR/i32 (+ (JR/i32 (+ (JR/d2i (_item :f_value)) _size)) _step)) _size)))))
            (if _hit
            (do
            (var _sliderLeft (JR/i32 (+ _left (JR/idiv _width 2))))
            (var _fraction (/ (JR/i32 (- _px _sliderLeft)) (max 1 (JR/i32 (- (JR/idiv _width 2) 100)))))
            (JR/invoke this :jm_adjust _state _item (+ (_item :f_low) (* (- (_item :f_high) (_item :f_low)) (max 0 (min 1 _fraction))))))
            (if (not _confirm)
            (do
            (JR/invoke this :jm_adjust _state _item (+ (_item :f_value) (if _previous (- (_item :f_step)) (_item :f_step))))))))))))
    
(set jm_box (fn jm_box [_g _left _top _w _h _color]
        (if (or (<= _w 0) (<= _h 0))
            (do
            (break)))
        (JR/invoke _g :jm_setColor (JR/bitOr (JR/i32 0xff000000) _color))
        (if (or (< _w 12) (< _h 12))
            (do
            (JR/invoke _g :jm_fillRect _left _top _w _h)
            (break)))
        (JR/invoke _g :jm_fillRect _left (JR/i32 (+ _top 4)) _w (JR/i32 (- _h 8)))
        (JR/invoke _g :jm_fillRect (JR/i32 (+ _left 1)) (JR/i32 (+ _top 2)) (JR/i32 (- _w 2)) 2)
        (JR/invoke _g :jm_fillRect (JR/i32 (+ _left 1)) (JR/i32 (- (JR/i32 (+ _top _h)) 4)) (JR/i32 (- _w 2)) 2)
        (JR/invoke _g :jm_fillRect (JR/i32 (+ _left 2)) (JR/i32 (+ _top 1)) (JR/i32 (- _w 4)) 1)
        (JR/invoke _g :jm_fillRect (JR/i32 (+ _left 2)) (JR/i32 (- (JR/i32 (+ _top _h)) 2)) (JR/i32 (- _w 4)) 1)
        (JR/invoke _g :jm_fillRect (JR/i32 (+ _left 4)) _top (JR/i32 (- _w 8)) 1)
        (JR/invoke _g :jm_fillRect (JR/i32 (+ _left 4)) (JR/i32 (- (JR/i32 (+ _top _h)) 1)) (JR/i32 (- _w 8)) 1)))
    
(set jm_text (fn jm_text [_g _label _left _middle _color]
        (JR/invoke _g :jm_setColor (JR/bitOr (JR/i32 0xff000000) _color))
        (JR/invoke _g :jm_drawString _label _left (JR/i32 (- _middle (JR/idiv (JR/invoke (JR/invoke _g :jm_getFont) :jm_getHeight) 2))) (JR/bitOr (Graphics/jstatic_TOP) (Graphics/jstatic_LEFT)))))
    
(set jm_center (fn jm_center [_g _label _x _middle]
        (jm_text _g _label (JR/i32 (- _x (JR/idiv (JR/invoke (JR/invoke _g :jm_getFont) :jm_stringWidth _label) 2))) _middle 0xffffff)))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (var _original (JR/invoke _graphics :jm_getFont))
        (var _color (JR/invoke _graphics :jm_getColor))
        (var _width ((this :f_bounds) 0))
        (var _height ((this :f_bounds) 1))
        (var _accent (if (this :f_pause) 0x9959ba 0x316eaf))
        (defer (do
            (JR/invoke _graphics :jm_setFont _original)
            (JR/invoke _graphics :jm_setColor _color))
            (try
            (do
            (jm_box _graphics (JR/i32 (+ _x 16)) (JR/i32 (+ _y 16)) (JR/i32 (- _width 32)) (JR/i32 (- _height 32)) 0x172640)
            (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 30))
            (jm_center _graphics (this :f_title) (JR/i32 (+ _x (JR/idiv _width 2))) (JR/i32 (+ _y 58)))
            (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 22))
            (if (not (this :f_pause))
                (do
                (jm_box _graphics (JR/i32 (+ _x ((this :f_bounds) 11))) (JR/i32 (+ _y ((this :f_bounds) 12))) ((this :f_bounds) 13) ((this :f_bounds) 14) 0x953a64)
                (jm_center _graphics "X" (JR/i32 (+ (JR/i32 (+ _x ((this :f_bounds) 11))) (JR/idiv ((this :f_bounds) 13) 2))) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) 12))) (JR/idiv ((this :f_bounds) 14) 2))))
                (if (> (JR/invoke (this :f_categories) :jm_size) 1)
                    (do
                    (do
                        (var _i 0)
                        (while (< (let [jv _i] jv) (JR/invoke (this :f_categories) :jm_size))
                            (do
                        (var _left (JR/i32 (+ (JR/i32 (+ _x ((this :f_bounds) 7))) (JR/imul _i (JR/i32 (+ ((this :f_bounds) 9) ((this :f_bounds) 2)))))))
                        (jm_box _graphics _left (JR/i32 (+ _y ((this :f_bounds) 8))) ((this :f_bounds) 9) ((this :f_bounds) 10) (if (= _i (this :f_page)) _accent 0x324763))
                        (jm_center _graphics (JR/invoke (this :f_categories) :jm_get _i) (JR/i32 (+ _left (JR/idiv ((this :f_bounds) 9) 2))) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) 8))) (JR/idiv ((this :f_bounds) 10) 2)))))
                            (do (set _i (JR/i32 (+ _i 1))))))))
                (jm_box _graphics (JR/i32 (+ _x ((this :f_bounds) 15))) (JR/i32 (+ _y ((this :f_bounds) 16))) ((this :f_bounds) 17) ((this :f_bounds) 18) 0x804666)
                (jm_center _graphics (this :f_resetLabel) (JR/i32 (+ (JR/i32 (+ _x ((this :f_bounds) 15))) (JR/idiv ((this :f_bounds) 17) 2))) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) 16))) (JR/idiv ((this :f_bounds) 18) 2))))
                (if (and (and (> (JR/invoke this :jm_count) 0) (not (JR/invoke ((JR/invoke this :jm_row (this :f_selection)) :f_description) :jm_isEmpty))) (> _width 700))
                    (do
                    (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_PLAIN) 18))
                    (jm_text _graphics ((JR/invoke this :jm_row (this :f_selection)) :f_description) (JR/i32 (+ (JR/i32 (+ (JR/i32 (+ _x ((this :f_bounds) 15))) ((this :f_bounds) 17))) 14)) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) 16))) (JR/idiv ((this :f_bounds) 18) 2))) 0xbbcde4)
                    (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 22))))))
            (var _left (JR/i32 (+ _x ((this :f_bounds) 3))))
            (var _w ((this :f_bounds) 5))
            (var _h ((this :f_bounds) 6))
            (do
                (var _i (this :f_first))
                (while (< (let [jv _i] jv) (min (JR/invoke this :jm_count) (JR/i32 (+ (this :f_first) (JR/invoke this :jm_capacity)))))
                    (do
                (var _top (JR/i32 (+ _y (JR/invoke this :jm_top _i))))
                (var _middle (JR/i32 (+ _top (JR/idiv _h 2))))
                (jm_box _graphics _left _top _w _h (if (= _i (this :f_selection)) _accent 0x2a415e))
                (if (this :f_pause)
                    (do
                    (jm_center _graphics ((this :f_buttons) _i) (JR/i32 (+ _left (JR/idiv _w 2))) _middle))
                    (do
                    (var _row (JR/invoke this :jm_row _i))
                    (var _item (_row :f_item))
                    (jm_text _graphics (_row :f_caption) (JR/i32 (+ _left 16)) _middle 0xffffff)
                    (if (= (_item :f_kind) (jstatic_SLIDER))
                        (do
                        (var _track (JR/i32 (+ _left (JR/idiv _w 2))))
                        (var _range (JR/i32 (- (JR/idiv _w 2) 100)))
                        (var _fill (JR/l2i (JR/javaRound (/ (* _range (- (_item :f_value) (_item :f_low))) (max 0.000001 (- (_item :f_high) (_item :f_low)))) false)))
                        (jm_box _graphics _track (JR/i32 (- _middle 4)) _range 8 0x101c2b)
                        (if (> _fill 0)
                            (do
                            (jm_box _graphics _track (JR/i32 (- _middle 4)) _fill 8 0x88d9ed)))
                        (JR/invoke _graphics :jm_setColor (JR/i32 0xffffffff))
                        (JR/invoke _graphics :jm_fillArc (JR/i32 (- (JR/i32 (+ _track _fill)) 8)) (JR/i32 (- _middle 8)) 16 16 0 360)
                        (jm_center _graphics (JR/invoke _item :jm_label) (JR/i32 (- (JR/i32 (+ _left _w)) 51)) _middle))
                        (if (= (_item :f_kind) (jstatic_TOGGLE))
                        (do
                        (jm_box _graphics (JR/i32 (- (JR/i32 (+ _left _w)) 108)) (JR/i32 (+ _top 14)) 90 (JR/i32 (- _h 28)) (if (>= (_item :f_value) 0.5) 0x267958 0x536079))
                        (jm_center _graphics (JR/invoke _item :jm_label) (JR/i32 (- (JR/i32 (+ _left _w)) 63)) _middle))
                        (do
                        (jm_center _graphics (string (string "<  " (JR/str (JR/invoke _item :jm_label))) "  >") (JR/i32 (+ _left (JR/idiv (JR/i32 (* 3 _w)) 4))) _middle)))))))
                    (do (set _i (JR/i32 (+ _i 1)))))))
            ([jerror jfiber] (propagate jerror jfiber))))))

(set jproto @{:java-type "GDSettingsDialog" :java-interfaces [] :jm_add jm_add :types_jm_add_4 ["Any" "GDInstructionState" "Item" "String" "String" ]  :jm_add_4 jm_add :jm_slider jm_slider :types_jm_slider_9 ["Any" "GDInstructionState" "String" "String" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "String" "String" ]  :jm_slider_9 jm_slider :jm_toggle jm_toggle :types_jm_toggle_5 ["Any" "GDInstructionState" "String" "String" "BOOLEAN" "String" ]  :jm_toggle_5 jm_toggle :jm_choice jm_choice :types_jm_choice_6 ["Any" "GDInstructionState" "String" "String" "String" "INT" "String" ]  :jm_choice_6 jm_choice :jm_describe jm_describe :types_jm_describe_2 ["Any" "String" "String" ]  :jm_describe_2 jm_describe :jm_reset jm_reset :types_jm_reset_1 ["Any" "GDGameLayer" ]  :jm_reset_1 jm_reset :jm_open jm_open :types_jm_open_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_open_2 jm_open :jm_close jm_close :types_jm_close_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_close_2 jm_close :jm_page jm_page :jm_page_0 jm_page :jm_rowCount jm_rowCount :jm_rowCount_0 jm_rowCount :jm_wasClosed jm_wasClosed :jm_wasClosed_1 jm_wasClosed :jm_moved jm_moved :jm_moved_1 jm_moved :jm_changed jm_changed :jm_changed_1 jm_changed :jm_clicked jm_clicked :types_jm_clicked_1 ["Any" "String" ]  :jm_clicked_1 jm_clicked :jm_count jm_count :jm_count_0 jm_count :jm_row jm_row :jm_row_1 jm_row :jm_capacity jm_capacity :jm_capacity_0 jm_capacity :jm_top jm_top :jm_top_1 jm_top :jm_adjust jm_adjust :types_jm_adjust_3 ["Any" "GDInstructionState" "Item" "DOUBLE" ]  :jm_adjust_3 jm_adjust :jm_select jm_select :types_jm_select_2 ["Any" "GDInstructionState" "INT" ]  :jm_select_2 jm_select :jm_input jm_input :types_jm_input_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_input_2 jm_input :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


