# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_STYLE_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_PLAIN" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Math :as Math)
(defn- GDSettingsDialog/jm_box [& args] (JR/call jfile "./GDSettingsDialog" "jm_box" args))
(defn- GDSettingsDialog/jm_center [& args] (JR/call jfile "./GDSettingsDialog" "jm_center" args))

# CharacterSelector carousel. The selected item is distinct from the currently focused card. 
# Java class GDCharacterSelector
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_3 nil)
(var jm_reset nil)
(var jm_find nil)
(var jm_add nil)
(var jm_confirm nil)
(var jm_input nil)
(var jm_process nil)
(var jm_selected nil)
(var jm_lockedChoice nil)
(var jm_focused nil)
(var jm_button nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDCharacterSelector/")
(var Card/jproto nil)
(var Card/jnew_4 nil)

# Java member class Card
(def- jenv_Card (make-env (curenv)))
(each jform '[
# Java class Card
(var jproto nil)
(var jnew_4 nil)

        
(set jnew_4 (fn jnew_4 [_id _name _description _animation]
    (var this (JR/constructorTable @{:jclass "Card" :jname "org.allbinary.game.canvas.Card" :f_id nil :f_name nil :f_description nil :f_animation nil :f_stats nil :f_images nil :f_locked false :f_price 0} jproto))
        
        
        
        
        (put this :f_stats (JR/tagArray "I" (array/new-filled 3 0)))
        (put this :f_images (array/new-filled 0 nil))
        
        
            (set (this :f_id) _id)
            (set (this :f_name) _name)
            (set (this :f_description) _description)
            (set (this :f_animation) _animation)
    this))

(set jproto @{:java-type "Card" :java-interfaces [] })

] (eval jform jenv_Card))
(JR/mergeClass (curenv) jenv_Card "Card/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_3 (array/new-filled 0 nil) (JR/tagArray "I" (array/new-filled 0 0)) (array/new-filled 0 nil))))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_3 (fn jnew_3 [_labels _bounds _animations]
    (var this (JR/constructorTable @{:jclass "GDCharacterSelector" :jname "org.allbinary.game.canvas.GDCharacterSelector" :f_cards nil :f_labels nil :f_bounds nil :f_animations nil :f_focused 0 :f_selected nil :f_lockedChoice nil :f_selectedFrame 0 :f_lockedFrame 0 :f_inputFrame 0} jproto))
    (put this :f_cards (ArrayList/jnew_0))
    
    
    
    
    (put this :f_selected "")
    (put this :f_lockedChoice "")
    (put this :f_selectedFrame (JR/i32 (- 1)))
    (put this :f_lockedFrame (JR/i32 (- 1)))
    (put this :f_inputFrame (JR/i32 (- 1)))
        (set (this :f_labels) _labels)
        (set (this :f_bounds) _bounds)
        (set (this :f_animations) _animations)
    this))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_cards) :jm_clear)
        (set (this :f_focused) 0)
        (set (this :f_selected) "")
        (set (this :f_lockedChoice) "")
        (set (this :f_selectedFrame) (JR/i32 (- 1)))
        (set (this :f_lockedFrame) (JR/i32 (- 1)))
        (set (this :f_inputFrame) (JR/i32 (- 1)))))
    
(set jm_find (fn jm_find [this _id]
    (label jreturn
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (JR/invoke (this :f_cards) :jm_size))
                (do
            (if (= _id ((JR/invoke (this :f_cards) :jm_get _index) :f_id))
                (do
                (return jreturn _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn (JR/i32 (- 1))))))
    
(set jm_add (fn jm_add [this _state _card]
        (do (def jeach (JR/iterableValues (this :f_animations))) (var jindex 0) (var jbreak false)
            (while (and (not jbreak) (< jindex (length jeach))) (var _frames (jeach jindex)) (++ jindex)
                (while true
            (if (and (> (length _frames) 1) (= (_frames 0) (_card :f_animation)))
                (do
                (set (_card :f_images) (array/new-filled (JR/i32 (- (length _frames) 1)) nil))
                (do
                    (var _i 1)
                    (while (< (let [jv _i] jv) (length _frames))
                        (do
                    (set ((_card :f_images) (JR/i32 (- _i 1))) ((JR/invoke _state :jm_worldImage (_frames _i)) 0)))
                        (do (set _i (JR/i32 (+ _i 1))))))
                (do (set jbreak true) (break)))) (break))))
        (var _index (JR/invoke this :jm_find (_card :f_id)))
        (if (< _index 0)
            (do
            (JR/invoke (this :f_cards) :jm_add _card))
            (do
            (JR/invoke (this :f_cards) :jm_set _index _card)))))
    
(set jm_confirm (fn jm_confirm [this _card _frame]
        (if (_card :f_locked)
            (do
            (set (this :f_lockedChoice) (_card :f_id))
            (set (this :f_lockedFrame) _frame))
            (do
            (set (this :f_selected) (_card :f_id))
            (set (this :f_selectedFrame) _frame)))))
    
(set jm_input (fn jm_input [this _state _layer]
        (var _frame (JR/invoke _state :jm_frameIndex))
        (if (or (or (= (this :f_inputFrame) _frame) (JR/invoke (this :f_cards) :jm_isEmpty)) (not (JR/invoke _layer :jm_isVisible)))
            (do
            (break)))
        (set (this :f_inputFrame) _frame)
        (var _hit (JR/invoke _state :jm_titleHit _layer (this :f_bounds)))
        (if (or (or (= _hit 0) (JR/invoke _state :jm_justPressed "Left")) (JR/invoke _state :jm_justPressed "a"))
            (do
            (set (this :f_focused) (JR/irem (JR/i32 (- (JR/i32 (+ (this :f_focused) (JR/invoke (this :f_cards) :jm_size))) 1)) (JR/invoke (this :f_cards) :jm_size))))
            (if (or (or (= _hit 1) (JR/invoke _state :jm_justPressed "Right")) (JR/invoke _state :jm_justPressed "d"))
            (do
            (set (this :f_focused) (JR/irem (JR/i32 (+ (this :f_focused) 1)) (JR/invoke (this :f_cards) :jm_size))))))
        (if (or (or (or (= _hit 2) (JR/invoke _state :jm_justPressed "Return")) (JR/invoke _state :jm_justPressed "Space")) (JR/invoke _state :jm_justPressed "NumpadReturn"))
            (do
            (JR/invoke this :jm_confirm (JR/invoke (this :f_cards) :jm_get (this :f_focused)) _frame)))))
    
(set jm_process (fn jm_process [this _data _layer _operation]
    (label jreturn
        (var _frame (JR/invoke (_data :f_state) :jm_frameIndex))
        (if (or (= "WasItemSelected" _operation) (= "WasLockedItemChosen" _operation))
            (do
            (JR/invoke this :jm_input (_data :f_state) _layer)
            (return jreturn (if (= "WasItemSelected" _operation) (= (this :f_selectedFrame) _frame) (= (this :f_lockedFrame) _frame)))))
        (var _id (JR/invoke _data :jm_text (JR/invoke _data :jm_p 1)))
        (if (= "AddItem" _operation)
            (do
            (JR/invoke this :jm_add (_data :f_state) (Card/jnew_4 _id (JR/invoke _data :jm_text (JR/invoke _data :jm_p 2)) (JR/invoke _data :jm_text (JR/invoke _data :jm_p 3)) (JR/invoke _data :jm_text (JR/invoke _data :jm_p 4))))
            (return jreturn true)))
        (var _index (JR/invoke this :jm_find _id))
        (if (< _index 0)
            (do
            (return jreturn false)))
        (var _card (JR/invoke (this :f_cards) :jm_get _index))
        (do (def jswitch _operation)
            (cond
                (or (= jswitch "SetItemStats")) (do
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (length (_card :f_stats)))
                        (do
                    (set ((_card :f_stats) _i) (max 0 (min 100 (JR/l2i (JR/javaRound (JR/invoke _data :jm_n (JR/i32 (+ _i 2))) false))))))
                        (do (set _i (JR/i32 (+ _i 1))))))
                nil)
                (or (= jswitch "LockItem")) (do
                (set (_card :f_locked) (or (JR/equalsIgnoreCase "yes" (JR/invoke _data :jm_p 2)) (JR/equalsIgnoreCase "true" (JR/invoke _data :jm_p 2))))
                (set (_card :f_price) (JR/d2i (JR/invoke _data :jm_n 3)))
                nil)
                (or (= jswitch "SelectItem")) (do
                (set (this :f_selected) _id)
                (set (this :f_focused) _index)
                nil)
                (or (= jswitch "FocusItem")) (do
                (set (this :f_focused) _index)
                nil)
                (or (= jswitch "ChooseItem")) (do
                (JR/invoke this :jm_confirm _card _frame)
                nil)
                (or (= jswitch "IsItemLocked")) (do
                (return jreturn (_card :f_locked)))
                (do
                (return jreturn false))))
        (return jreturn true))))
    
(set jm_selected (fn jm_selected [this]
        (this :f_selected)))
    
(set jm_lockedChoice (fn jm_lockedChoice [this]
        (this :f_lockedChoice)))
    
(set jm_focused (fn jm_focused [this]
        (if (JR/invoke (this :f_cards) :jm_isEmpty) "" ((JR/invoke (this :f_cards) :jm_get (this :f_focused)) :f_id))))
    
(set jm_button (fn jm_button [_g _bounds _index _x _y _label]
        (var _start (JR/i32 (+ 2 (JR/i32 (* _index 4)))))
        (var _left (JR/i32 (+ _x (_bounds _start))))
        (var _top (JR/i32 (+ _y (_bounds (JR/i32 (+ _start 1))))))
        (var _width (_bounds (JR/i32 (+ _start 2))))
        (var _height (_bounds (JR/i32 (+ _start 3))))
        (GDSettingsDialog/jm_box _g _left _top _width _height 0x3967a0)
        (GDSettingsDialog/jm_center _g _label (JR/i32 (+ _left (JR/idiv _width 2))) (JR/i32 (+ _top (JR/idiv _height 2))))))
    
(set jm_paint (fn jm_paint [this _g _x _y]
    (label jreturn
        (if (JR/invoke (this :f_cards) :jm_isEmpty)
            (do
            (return jreturn)))
        (var _original (JR/invoke _g :jm_getFont))
        (var _color (JR/invoke _g :jm_getColor))
        (defer (do
            (JR/invoke _g :jm_setFont _original)
            (JR/invoke _g :jm_setColor _color))
            (try
            (do
            (var _center (JR/i32 (+ _x (JR/idiv ((this :f_bounds) 0) 2))))
            (GDSettingsDialog/jm_box _g _x _y ((this :f_bounds) 0) ((this :f_bounds) 1) 0x14263e)
            (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 32))
            (GDSettingsDialog/jm_center _g ((this :f_labels) 0) _center (JR/i32 (+ _y 66)))
            (do
                (var _delta (JR/i32 (- 1)))
                (while (<= (let [jv _delta] jv) 1)
                    (while true
                (if (>= (JR/i32 (math/abs _delta)) (JR/invoke (this :f_cards) :jm_size))
                    (do
                    (break)))
                (var _card (JR/invoke (this :f_cards) :jm_get (JR/math_floorMod (JR/i32 (+ (this :f_focused) _delta)) (JR/invoke (this :f_cards) :jm_size))))
                (var _mid (JR/i32 (+ _center (JR/i32 (* _delta 258)))))
                (var _top (JR/i32 (+ (JR/i32 (+ _y 128)) (JR/i32 (* 28 (JR/i32 (math/abs _delta)))))))
                (var _width (if (= _delta 0) 268 190))
                (var _height (if (= _delta 0) 362 304))
                (GDSettingsDialog/jm_box _g (JR/i32 (- (JR/i32 (- _mid (JR/idiv _width 2))) 3)) (JR/i32 (- _top 3)) (JR/i32 (+ _width 6)) (JR/i32 (+ _height 6)) (if (= _delta 0) 0xe9c064 0x344869))
                (GDSettingsDialog/jm_box _g (JR/i32 (- _mid (JR/idiv _width 2))) _top _width _height 0x223957)
                (if (> (length (_card :f_images)) 0)
                    (do
                    (var _image ((_card :f_images) (JR/l2i (JR/lrem (JR/ldiv (JR/currentTimeMillis) 120) (length (_card :f_images))))))
                    (var _size (if (= _delta 0) 128 92))
                    (var _imageWidth (JR/invoke (JR/invoke _image :jm_getSource) :jm_getWidth))
                    (var _imageHeight (JR/invoke (JR/invoke _image :jm_getSource) :jm_getHeight))
                    (var _largest (max 1 (max _imageWidth _imageHeight)))
                    (var _w (JR/idiv (JR/imul _imageWidth _size) _largest))
                    (var _h (JR/idiv (JR/imul _imageHeight _size) _largest))
                    (JR/invoke _image :jm_draw _g (JR/i32 (- _mid (JR/idiv _w 2))) (JR/i32 (+ (JR/i32 (+ _top 20)) (JR/idiv (JR/i32 (- _size _h)) 2))) 0 _w _h)))
                (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 21))
                (GDSettingsDialog/jm_center _g (_card :f_name) _mid (JR/i32 (- (JR/i32 (+ _top _height)) 176)))
                (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_PLAIN) 15))
                (GDSettingsDialog/jm_center _g (_card :f_description) _mid (JR/i32 (- (JR/i32 (+ _top _height)) 148)))
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (length (_card :f_stats)))
                        (do
                    (var _row (JR/i32 (+ (JR/i32 (- (JR/i32 (+ _top _height)) 112)) (JR/i32 (* 27 _i)))))
                    (var _start (JR/i32 (+ (JR/i32 (- _mid (JR/idiv _width 2))) 82)))
                    (GDSettingsDialog/jm_center _g ((this :f_labels) (JR/i32 (+ _i 1))) (JR/i32 (+ (JR/i32 (- _mid (JR/idiv _width 2))) 44)) _row)
                    (GDSettingsDialog/jm_box _g _start (JR/i32 (- _row 5)) (JR/i32 (- _width 100)) 10 0x14263e)
                    (GDSettingsDialog/jm_box _g _start (JR/i32 (- _row 5)) (JR/idiv (JR/imul (JR/i32 (- _width 100)) ((_card :f_stats) _i)) 100) 10 0x50d6bc))
                        (do (set _i (JR/i32 (+ _i 1))))))
                (if (or (_card :f_locked) (= (this :f_selected) (_card :f_id)))
                    (do
                    (GDSettingsDialog/jm_center _g (if (_card :f_locked) (string (string (JR/str ((this :f_labels) 6)) " ") (JR/str (_card :f_price))) ((this :f_labels) 5)) _mid (JR/i32 (- (JR/i32 (+ _top _height)) 24))))) (break))
                    (do (set _delta (JR/i32 (+ _delta 1))))))
            (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 23))
            (jm_button _g (this :f_bounds) 0 _x _y "<")
            (jm_button _g (this :f_bounds) 1 _x _y ">")
            (jm_button _g (this :f_bounds) 2 _x _y (if ((JR/invoke (this :f_cards) :jm_get (this :f_focused)) :f_locked) ((this :f_labels) 6) ((this :f_labels) 4))))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto @{:java-type "GDCharacterSelector" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_find jm_find :types_jm_find_1 ["Any" "String" ]  :jm_find_1 jm_find :jm_add jm_add :types_jm_add_2 ["Any" "GDInstructionState" "Card" ]  :jm_add_2 jm_add :jm_confirm jm_confirm :types_jm_confirm_2 ["Any" "Card" "LONG" ]  :jm_confirm_2 jm_confirm :jm_input jm_input :types_jm_input_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_input_2 jm_input :jm_process jm_process :types_jm_process_3 ["Any" "GDInstruction" "GDGameLayer" "String" ]  :jm_process_3 jm_process :jm_selected jm_selected :jm_selected_0 jm_selected :jm_lockedChoice jm_lockedChoice :jm_lockedChoice_0 jm_lockedChoice :jm_focused jm_focused :jm_focused_0 jm_focused :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


