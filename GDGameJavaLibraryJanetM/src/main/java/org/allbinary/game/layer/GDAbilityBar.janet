# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Long :as Long)
(import ../../../../java/lang/Character :as Character)
(import ../../../../java/lang/Math :as Math)
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
# Java class GDAbilityBar
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_10 nil)
(var jm_slot nil)
(var jm_add nil)
(var jm_reset_0 nil)
(var jm_lock nil)
(var jm_highlight nil)
(var jm_triggered nil)
(var jm_locked nil)
(var jm_charges nil)
(var jm_count nil)
(var jm_key nil)
(var jm_keys nil)
(var jm_remaining nil)
(var jm_begin nil)
(var jm_input nil)
(var jm_at nil)
(var jm_click nil)
(var jm_draw nil)
(var jm_label nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDAbilityBar/")
(var Slot/jproto nil)
(var Slot/jnew_0 nil)
(var Slot/jm_reset_0 nil)
(var Slot/jm_advance nil)
(var Slot/jm_trigger nil)

# Java member class Slot
(def- jenv_Slot (make-env (curenv)))
(each jform '[
# Java class Slot
(var jproto nil)
(var jnew_0 nil)
(var jm_reset_0 nil)
(var jm_advance nil)
(var jm_trigger nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Slot" :jname "org.allbinary.game.layer.Slot" :f_id nil :f_name nil :f_key nil :f_icon 0 :f_interval 0 :f_deadline 0 :f_maximum 0 :f_charges 0 :f_locked false :f_highlighted false :f_triggered false :f_held false} jproto))
        (put this :f_id "")
        (put this :f_name "")
        (put this :f_key "")
        
        
        
        
        
        
        
        
        
    this))

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (set (this :f_deadline) 0)
            (set (this :f_charges) (this :f_maximum))))
        
(set jm_advance (fn jm_advance [this _now]
            (set (this :f_triggered) false)
            (if (or (= (this :f_deadline) 0) (JR/lgt (this :f_deadline) _now))
                (do
                (break)))
            (if (and (> (this :f_maximum) 0) (< (this :f_charges) (this :f_maximum)))
                (do
                (set (this :f_charges) (JR/i32 (+ (this :f_charges) 1)))))
            (set (this :f_deadline) (if (< (this :f_charges) (this :f_maximum)) (JR/ladd _now (this :f_interval)) 0))))
        
(set jm_trigger (fn jm_trigger [this _now]
            (if (or (or (this :f_locked) (this :f_triggered)) (if (= (this :f_maximum) 0) (JR/lgt (this :f_deadline) _now) (= (this :f_charges) 0)))
                (do
                (break)))
            (if (> (this :f_maximum) 0)
                (do
                (set (this :f_charges) (JR/i32 (- (this :f_charges) 1)))))
            (if (and (JR/lgt (this :f_interval) 0) (= (this :f_deadline) 0))
                (do
                (set (this :f_deadline) (JR/ladd _now (this :f_interval)))))
            (set (this :f_triggered) true)))

(set jproto @{:java-type "Slot" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_advance jm_advance :jm_advance_1 jm_advance :jm_trigger jm_trigger :jm_trigger_1 jm_trigger})

] (eval jform jenv_Slot))
(JR/mergeClass (curenv) jenv_Slot "Slot/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDAbilityBar" :jname "org.allbinary.game.layer.GDAbilityBar" :f_slots nil :f_icons nil :f_startX 0 :f_startY 0 :f_stepX 0 :f_stepY 0 :f_size 0 :f_width 0 :f_height 0 :f_stride 0 :f_pixels nil :f_useKeys false :f_time 0} jproto))
    (put this :f_slots (ArrayList/jnew_0))
    (put this :f_icons (ArrayList/jnew_0))
    
    
    
    
    
    
    
    
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    this))
    
(set jnew_10 (fn jnew_10 [_atlas _names _width _height _x _y _size _spacing _vertical _keys]
    (var this (JR/constructorTable @{:jclass "GDAbilityBar" :jname "org.allbinary.game.layer.GDAbilityBar" :f_slots nil :f_icons nil :f_startX 0 :f_startY 0 :f_stepX 0 :f_stepY 0 :f_size 0 :f_width 0 :f_height 0 :f_stride 0 :f_pixels nil :f_useKeys false :f_time 0} jproto))
    (put this :f_slots (ArrayList/jnew_0))
    (put this :f_icons (ArrayList/jnew_0))
    
    
    
    
    
    
    
    
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_startX) _x)
        (set (this :f_startY) _y)
        (set (this :f_size) _size)
        (set (this :f_stepX) (if _vertical 0 (JR/i32 (+ _size _spacing))))
        (set (this :f_stepY) (if _vertical (JR/i32 (+ _size _spacing)) 0))
        (set (this :f_useKeys) _keys)
        (do (def jeach (JR/iterableValues (JR/split _names ","))) (var jindex 0)
            (while (< jindex (length jeach)) (var _icon (jeach jindex)) (++ jindex)
                (do
            (JR/invoke (this :f_icons) :jm_add _icon))))
        (var _image (GDWorldImage/jm_load _atlas))
        (set (this :f_stride) (JR/invoke _image :jm_getWidth))
        (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_stride) (JR/invoke _image :jm_getHeight)) 0)))
        (JR/invoke _image :jm_getRGB (this :f_pixels) 0 (this :f_stride) 0 0 (this :f_stride) (JR/invoke _image :jm_getHeight))
    this))
    
(set jm_slot (fn jm_slot [this _id]
    (label jreturn
        (do (def jeach (JR/iterableValues (this :f_slots))) (var jindex 0)
            (while (< jindex (length jeach)) (var _slot (jeach jindex)) (++ jindex)
                (do
            (if (= (_slot :f_id) _id)
                (do
                (return jreturn _slot))))))
        (error (JR/newException "IllegalArgumentException" (string "Unknown ability " (JR/str _id)))))))
    
(set jm_add (fn jm_add [this _id _name _icon _key _seconds _maximum]
        (if (= this (jstatic_EMPTY))
            (do
            (error (JR/newException "IllegalStateException" "Uninitialized ability bar"))))
        (var _found false)
        (do (def jeach (JR/iterableValues (this :f_slots))) (var jindex 0) (var jbreak false)
            (while (and (not jbreak) (< jindex (length jeach))) (var _existing (jeach jindex)) (++ jindex)
                (while true
            (if (= (_existing :f_id) _id)
                (do
                (set _found true)
                (do (set jbreak true) (break)))) (break))))
        (var _slot (if _found (JR/invoke this :jm_slot _id) (Slot/jnew_0)))
        (set (_slot :f_id) _id)
        (set (_slot :f_name) _name)
        (set (_slot :f_key) _key)
        (set (_slot :f_icon) (JR/invoke (this :f_icons) :jm_indexOf _icon))
        (if (< (_slot :f_icon) 0)
            (do
            (error (JR/newException "IllegalArgumentException" (string "Missing ability icon " (JR/str _icon))))))
        (set (_slot :f_interval) (max 0 (JR/javaRound (* _seconds 1000) false)))
        (set (_slot :f_maximum) (max 0 _maximum))
        (JR/invoke _slot :jm_reset)
        (if (not _found)
            (do
            (JR/invoke (this :f_slots) :jm_add _slot)))))
    
(set jm_reset_0 (fn jm_reset_0 [this]
        (do (def jeach (JR/iterableValues (this :f_slots))) (var jindex 0)
            (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _item :jm_reset))))))
    
(set jm_lock (fn jm_lock [this _id _locked]
        (set ((JR/invoke this :jm_slot _id) :f_locked) _locked)))
    
(set jm_highlight (fn jm_highlight [this _id _active]
        (set ((JR/invoke this :jm_slot _id) :f_highlighted) _active)))
    
(set jm_triggered (fn jm_triggered [this _id]
        ((JR/invoke this :jm_slot _id) :f_triggered)))
    
(set jm_locked (fn jm_locked [this _id]
        ((JR/invoke this :jm_slot _id) :f_locked)))
    
(set jm_charges (fn jm_charges [this _id]
        ((JR/invoke this :jm_slot _id) :f_charges)))
    
(set jm_count (fn jm_count [this]
        (JR/invoke (this :f_slots) :jm_size)))
    
(set jm_key (fn jm_key [this _index]
        ((JR/invoke (this :f_slots) :jm_get _index) :f_key)))
    
(set jm_keys (fn jm_keys [this]
        (this :f_useKeys)))
    
(set jm_remaining (fn jm_remaining [this _id]
        (max 0 (JR/lsub ((JR/invoke this :jm_slot _id) :f_deadline) (this :f_time)))))
    
(set jm_begin (fn jm_begin [this _now]
        (set (this :f_time) _now)
        (do (def jeach (JR/iterableValues (this :f_slots))) (var jindex 0)
            (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _item :jm_advance _now))))))
    
(set jm_input (fn jm_input [this _index _held _pressed]
        (var _slot (JR/invoke (this :f_slots) :jm_get _index))
        (if (or _pressed (and _held (not (_slot :f_held))))
            (do
            (JR/invoke _slot :jm_trigger (this :f_time))))
        (set (_slot :f_held) _held)))
    
(set jm_at (fn jm_at [this _x _y]
    (label jreturn
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (JR/invoke (this :f_slots) :jm_size))
                (do
            (var _dx (JR/i32 (- (JR/i32 (- _x (this :f_startX))) (JR/imul _index (this :f_stepX)))))
            (var _dy (JR/i32 (- (JR/i32 (- _y (this :f_startY))) (JR/imul _index (this :f_stepY)))))
            (if (and (and (and (>= _dx 0) (< _dx (this :f_size))) (>= _dy 0)) (< _dy (this :f_size)))
                (do
                (return jreturn _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn (JR/i32 (- 1))))))
    
(set jm_click (fn jm_click [this _x1 _y1 _x2 _y2]
        (var _index (JR/invoke this :jm_at _x1 _y1))
        (if (and (>= _index 0) (= _index (JR/invoke this :jm_at _x2 _y2)))
            (do
            (JR/invoke (JR/invoke (this :f_slots) :jm_get _index) :jm_trigger (this :f_time))))))
    
(set jm_draw (fn jm_draw [this _graphics _index _x _y _rows]
        (var _start (JR/i32 (- (this :f_size) _rows)))
        (if (> _rows 0)
            (do
            (var _offset (JR/i32 (+ (JR/imul (JR/i32 (+ (JR/i32 (+ (this :f_height) (JR/imul (JR/idiv _index 4) (this :f_size)))) _start)) (this :f_stride)) (JR/imul (% _index 4) (this :f_size)))))
            (JR/invoke _graphics :jm_drawRGB (this :f_pixels) _offset (this :f_stride) _x (JR/i32 (+ _y _start)) (this :f_size) _rows true)))))
    
(set jm_label (fn jm_label [this _graphics _value _kind _x _y]
        (var _first (JR/i32 (+ (this :f_height) (JR/imul (this :f_size) (JR/idiv (JR/i32 (+ (JR/invoke (this :f_icons) :jm_size) 6)) 4)))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length _value))
                (while true
            (var _glyph (JR/indexOf "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" (Character/jm_toUpperCase (get _value _i))))
            (if (< _glyph 0)
                (do
                (break)))
            (var _offset (JR/i32 (+ (JR/imul (JR/i32 (+ _first (JR/i32 (* (JR/i32 (+ _kind (JR/idiv _glyph 10))) 30)))) (this :f_stride)) (JR/i32 (* (% _glyph 10) 28)))))
            (JR/invoke _graphics :jm_drawRGB (this :f_pixels) _offset (this :f_stride) (JR/i32 (+ _x (JR/i32 (* _i 16)))) _y 28 30 true) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 (this :f_stride) _x _y (this :f_width) (this :f_height) true)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (JR/invoke (this :f_slots) :jm_size))
                (do
            (var _slot (JR/invoke (this :f_slots) :jm_get _index))
            (var _left (JR/i32 (+ (JR/i32 (+ _x (this :f_startX))) (JR/imul _index (this :f_stepX)))))
            (var _top (JR/i32 (+ (JR/i32 (+ _y (this :f_startY))) (JR/imul _index (this :f_stepY)))))
            (JR/invoke this :jm_draw _graphics (_slot :f_icon) _left _top (this :f_size))
            (if (_slot :f_highlighted)
                (do
                (JR/invoke this :jm_draw _graphics (JR/i32 (+ (JR/invoke (this :f_icons) :jm_size) 1)) _left _top (this :f_size))))
            (if (_slot :f_locked)
                (do
                (JR/invoke this :jm_draw _graphics (JR/invoke (this :f_icons) :jm_size) _left _top (this :f_size))))
            (var _remaining (max 0 (JR/lsub (_slot :f_deadline) (this :f_time))))
            (if (and (JR/lgt _remaining 0) (JR/lgt (_slot :f_interval) 0))
                (do
                (JR/invoke this :jm_draw _graphics (JR/i32 (+ (JR/invoke (this :f_icons) :jm_size) 2)) _left _top (JR/l2i (min (this :f_size) (JR/ldiv (JR/lmul _remaining (this :f_size)) (_slot :f_interval)))))
                (JR/invoke this :jm_label _graphics (JR/str (JR/ldiv (JR/ladd _remaining 999) 1000)) 5 (JR/i32 (- (JR/i32 (+ _left (JR/idiv (this :f_size) 2))) 14)) (JR/i32 (- (JR/i32 (+ _top (JR/idiv (this :f_size) 2))) 12)))))
            (if (this :f_useKeys)
                (do
                (JR/invoke this :jm_label _graphics (_slot :f_key) 0 _left (JR/i32 (- _top 3)))))
            (if (> (_slot :f_maximum) 0)
                (do
                (JR/invoke this :jm_label _graphics (JR/str (_slot :f_charges)) 4 (JR/i32 (- (JR/i32 (+ _left (this :f_size))) 29)) (JR/i32 (- (JR/i32 (+ _top (this :f_size))) 31))))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "GDAbilityBar" :java-interfaces [] :jm_slot jm_slot :types_jm_slot_1 ["Any" "String" ]  :jm_slot_1 jm_slot :jm_add jm_add :types_jm_add_6 ["Any" "String" "String" "String" "String" "DOUBLE" "INT" ]  :jm_add_6 jm_add :jm_reset_0 jm_reset_0 :jm_lock jm_lock :types_jm_lock_2 ["Any" "String" "BOOLEAN" ]  :jm_lock_2 jm_lock :jm_highlight jm_highlight :types_jm_highlight_2 ["Any" "String" "BOOLEAN" ]  :jm_highlight_2 jm_highlight :jm_triggered jm_triggered :types_jm_triggered_1 ["Any" "String" ]  :jm_triggered_1 jm_triggered :jm_locked jm_locked :types_jm_locked_1 ["Any" "String" ]  :jm_locked_1 jm_locked :jm_charges jm_charges :types_jm_charges_1 ["Any" "String" ]  :jm_charges_1 jm_charges :jm_count jm_count :jm_count_0 jm_count :jm_key jm_key :jm_key_1 jm_key :jm_keys jm_keys :jm_keys_0 jm_keys :jm_remaining jm_remaining :types_jm_remaining_1 ["Any" "String" ]  :jm_remaining_1 jm_remaining :jm_begin jm_begin :jm_begin_1 jm_begin :jm_input jm_input :jm_input_3 jm_input :jm_at jm_at :jm_at_2 jm_at :jm_click jm_click :jm_click_4 jm_click :jm_draw jm_draw :types_jm_draw_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_draw_5 jm_draw :jm_label jm_label :types_jm_label_5 ["Any" "Graphics" "String" "INT" "INT" "INT" ]  :jm_label_5 jm_label :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


