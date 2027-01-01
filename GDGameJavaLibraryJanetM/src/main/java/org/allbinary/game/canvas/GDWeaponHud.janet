# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDSettingsDialog/jm_box [& args] (JR/call jfile "./GDSettingsDialog" "jm_box" args))
(defn- GDSettingsDialog/jm_text [& args] (JR/call jfile "./GDSettingsDialog" "jm_text" args))

# Local weapon HUD. The firing behavior remains the source of ammunition counts. 
# Java class GDWeaponHud
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jcell_PANEL :jnone)
(var jstatic_PANEL nil)
(var jsetstatic_PANEL nil)
(var jcell_TEXT :jnone)
(var jstatic_TEXT nil)
(var jsetstatic_TEXT nil)
(var jcell_ACTIVE :jnone)
(var jstatic_ACTIVE nil)
(var jsetstatic_ACTIVE nil)
(var jcell_LOW :jnone)
(var jstatic_LOW nil)
(var jsetstatic_LOW nil)
(var jcell_DISABLED :jnone)
(var jstatic_DISABLED nil)
(var jsetstatic_DISABLED nil)
(var jcell_FLASH_MILLIS :jnone)
(var jstatic_FLASH_MILLIS nil)
(var jsetstatic_FLASH_MILLIS nil)
(var jnew_3 nil)
(var jm_setSlot nil)
(var jm_ammo_4 nil)
(var jm_select nil)
(var jm_selected nil)
(var jm_changed nil)
(var jm_ammo_3 nil)
(var jm_reload nil)
(var jm_flash nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDWeaponHud/")
(var Slot/jproto nil)
(var Slot/jnew_0 nil)

# Java member class Slot
(def- jenv_Slot (make-env (curenv)))
(each jform '[
# Java class Slot
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Slot" :jname "org.allbinary.game.canvas.Slot" :f_name nil :f_magazine 0 :f_capacity 0 :f_reserve 0 :f_locked false} jproto))
        (put this :f_name "")
        
        
        
        
    this))


(set jproto @{:java-type "Slot" :java-interfaces [] })

] (eval jform jenv_Slot))
(JR/mergeClass (curenv) jenv_Slot "Slot/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_3 0 0 false)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jstatic_PANEL (fn jstatic_PANEL []
  (when (= jcell_PANEL :jnone) (set jcell_PANEL 0x142231))
  jcell_PANEL))
(set jsetstatic_PANEL (fn jsetstatic_PANEL [value] (set jcell_PANEL value)))

(set jstatic_TEXT (fn jstatic_TEXT []
  (when (= jcell_TEXT :jnone) (set jcell_TEXT 0xf3f6ff))
  jcell_TEXT))
(set jsetstatic_TEXT (fn jsetstatic_TEXT [value] (set jcell_TEXT value)))

(set jstatic_ACTIVE (fn jstatic_ACTIVE []
  (when (= jcell_ACTIVE :jnone) (set jcell_ACTIVE 0x52dcff))
  jcell_ACTIVE))
(set jsetstatic_ACTIVE (fn jsetstatic_ACTIVE [value] (set jcell_ACTIVE value)))

(set jstatic_LOW (fn jstatic_LOW []
  (when (= jcell_LOW :jnone) (set jcell_LOW 0xff9455))
  jcell_LOW))
(set jsetstatic_LOW (fn jsetstatic_LOW [value] (set jcell_LOW value)))

(set jstatic_DISABLED (fn jstatic_DISABLED []
  (when (= jcell_DISABLED :jnone) (set jcell_DISABLED 0x405063))
  jcell_DISABLED))
(set jsetstatic_DISABLED (fn jsetstatic_DISABLED [value] (set jcell_DISABLED value)))

(set jstatic_FLASH_MILLIS (fn jstatic_FLASH_MILLIS []
  (when (= jcell_FLASH_MILLIS :jnone) (set jcell_FLASH_MILLIS 120))
  jcell_FLASH_MILLIS))
(set jsetstatic_FLASH_MILLIS (fn jsetstatic_FLASH_MILLIS [value] (set jcell_FLASH_MILLIS value)))

    
(set jnew_3 (fn jnew_3 [_width _height _hotkeys]
    (var this (JR/constructorTable @{:jclass "GDWeaponHud" :jname "org.allbinary.game.canvas.GDWeaponHud" :f_slots nil :f_hotkeys false :f_width 0 :f_height 0 :f_bounds nil :f_selected 0 :f_changedFrame 0 :f_lastInput 0 :f_flashUntil 0 :f_flashColor 0 :f_remaining 0.0 :f_duration 0.0} jproto))
    (put this :f_slots (ArrayList/jnew_0))
    
    
    
    (put this :f_bounds (JR/tagArray "I" (array/new-filled 2 0)))
    
    (put this :f_changedFrame (JR/i32 (- 1)))
    (put this :f_lastInput (JR/i32 (- 1)))
    
    
    
    
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_hotkeys) _hotkeys)
    this))
    
(set jm_setSlot (fn jm_setSlot [this _index _name _magazine _capacity _reserve _locked]
    (label jreturn
        (if (or (< _index 1) (> _index 64))
            (do
            (return jreturn)))
        (do
            (while (< (JR/invoke (this :f_slots) :jm_size) _index)
                (do
            (JR/invoke (this :f_slots) :jm_add (Slot/jnew_0)))))
        (var _slot (JR/invoke (this :f_slots) :jm_get (JR/i32 (- _index 1))))
        (set (_slot :f_name) _name)
        (set (_slot :f_locked) _locked)
        (jm_ammo_4 _slot _magazine _capacity _reserve)
        (if (and (= (this :f_selected) 0) (not _locked))
            (do
            (set (this :f_selected) _index)))
        (set (this :f_bounds) (JR/tagArray "I" (array/new-filled (JR/i32 (+ 2 (JR/i32 (* (JR/invoke (this :f_slots) :jm_size) 4)))) 0)))
        (var _step (JR/idiv (this :f_width) (JR/invoke (this :f_slots) :jm_size)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke (this :f_slots) :jm_size))
                (do
            (var _at (JR/i32 (+ 2 (JR/i32 (* 4 _i)))))
            (set ((this :f_bounds) _at) (JR/imul _step _i))
            (set ((this :f_bounds) (JR/i32 (+ _at 1))) (JR/idiv (JR/i32 (* (this :f_height) 2)) 3))
            (set ((this :f_bounds) (JR/i32 (+ _at 2))) (JR/i32 (- _step 2)))
            (set ((this :f_bounds) (JR/i32 (+ _at 3))) (JR/idiv (this :f_height) 3)))
                (do (set _i (JR/i32 (+ _i 1)))))))))
    
(set jm_ammo_4 (fn jm_ammo_4 [_slot _magazine _capacity _reserve]
        (set (_slot :f_capacity) (max 1 _capacity))
        (set (_slot :f_magazine) (min (_slot :f_capacity) _magazine))
        (set (_slot :f_reserve) _reserve)))
    
(set jm_select (fn jm_select [this _index _frame]
        (if (or (or (or (< _index 1) (> _index (JR/invoke (this :f_slots) :jm_size))) (= (this :f_selected) _index)) ((JR/invoke (this :f_slots) :jm_get (JR/i32 (- _index 1))) :f_locked))
            (do
            (break)))
        (set (this :f_selected) _index)
        (set (this :f_changedFrame) _frame)))
    
(set jm_selected (fn jm_selected [this]
        (this :f_selected)))
    
(set jm_changed (fn jm_changed [this _state _layer]
        (var _frame (JR/invoke _state :jm_frameIndex))
        (if (and (not= (this :f_lastInput) _frame) (JR/invoke _state :jm_layerVisible ((_layer :f_gdObject) :f_gdLayerName)))
            (do
            (set (this :f_lastInput) _frame)
            (var _hit (JR/invoke _state :jm_titleHit _layer (this :f_bounds)))
            (if (>= _hit 0)
                (do
                (JR/invoke this :jm_select (JR/i32 (+ _hit 1)) _frame))
                (if (this :f_hotkeys)
                (do
                (if (and (JR/invoke _state :jm_justPressed "q") (not (JR/invoke (this :f_slots) :jm_isEmpty)))
                    (do
                    (JR/invoke this :jm_select (JR/i32 (+ (JR/irem (this :f_selected) (JR/invoke (this :f_slots) :jm_size)) 1)) _frame)))
                (do
                    (var _i 1)
                    (while (<= (let [jv _i] jv) (JR/invoke (this :f_slots) :jm_size))
                        (do
                    (if (JR/invoke _state :jm_justPressed (string "Num" (JR/str _i)))
                        (do
                        (JR/invoke this :jm_select _i _frame))))
                        (do (set _i (JR/i32 (+ _i 1)))))))))))
        (= (this :f_changedFrame) _frame)))
    
(set jm_ammo_3 (fn jm_ammo_3 [this _magazine _capacity _reserve]
        (if (> (this :f_selected) 0)
            (do
            (jm_ammo_4 (JR/invoke (this :f_slots) :jm_get (JR/i32 (- (this :f_selected) 1))) _magazine _capacity _reserve)))))
    
(set jm_reload (fn jm_reload [this _remaining _duration]
        (set (this :f_remaining) (max 0 _remaining))
        (set (this :f_duration) (max 0 _duration))))
    
(set jm_flash (fn jm_flash [this _now _empty]
        (set (this :f_flashUntil) (JR/ladd _now (jstatic_FLASH_MILLIS)))
        (set (this :f_flashColor) (if _empty (jstatic_LOW) (jstatic_TEXT)))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y _now]
    (label jreturn
        (if (= (this :f_selected) 0)
            (do
            (return jreturn)))
        (var _slot (JR/invoke (this :f_slots) :jm_get (JR/i32 (- (this :f_selected) 1))))
        (var _color (JR/invoke _graphics :jm_getColor))
        (var _accent (if (JR/llt _now (this :f_flashUntil)) (this :f_flashColor) (if (and (>= (_slot :f_magazine) 0) (<= (JR/i32 (* (_slot :f_magazine) 4)) (_slot :f_capacity))) (jstatic_LOW) (jstatic_ACTIVE))))
        (GDSettingsDialog/jm_box _graphics _x _y (this :f_width) (this :f_height) (jstatic_PANEL))
        (var _label (if (< (_slot :f_magazine) 0) "Unlimited" (string (string (JR/str (_slot :f_magazine)) " / ") (JR/str (if (< (_slot :f_reserve) 0) "Unlimited" (_slot :f_reserve))))))
        (GDSettingsDialog/jm_text _graphics (_slot :f_name) (JR/i32 (+ _x 8)) (JR/i32 (+ _y (JR/idiv (this :f_height) 6))) (jstatic_TEXT))
        (GDSettingsDialog/jm_text _graphics _label (JR/i32 (+ _x 8)) (JR/i32 (+ _y (JR/idiv (JR/i32 (* (this :f_height) 2)) 5))) _accent)
        (var _fill (if (and (> (this :f_remaining) 0) (> (this :f_duration) 0)) (max 0 (- 1 (/ (this :f_remaining) (this :f_duration)))) (if (< (_slot :f_magazine) 0) 1 (/ (_slot :f_magazine) (_slot :f_capacity)))))
        (JR/invoke _graphics :jm_setColor (JR/bitOr (JR/i32 0xff000000) _accent))
        (JR/invoke _graphics :jm_fillRect (JR/i32 (+ _x 8)) (JR/i32 (+ _y (JR/idiv (JR/i32 (* (this :f_height) 11)) 20))) (JR/d2i (* (JR/i32 (- (this :f_width) 16)) _fill)) 4)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke (this :f_slots) :jm_size))
                (do
            (var _at (JR/i32 (+ 2 (JR/i32 (* 4 _i)))))
            (var _left (JR/i32 (+ _x ((this :f_bounds) _at))))
            (var _top (JR/i32 (+ _y ((this :f_bounds) (JR/i32 (+ _at 1))))))
            (var _w ((this :f_bounds) (JR/i32 (+ _at 2))))
            (var _h ((this :f_bounds) (JR/i32 (+ _at 3))))
            (GDSettingsDialog/jm_box _graphics _left _top _w _h (if (= (this :f_selected) (JR/i32 (+ _i 1))) _accent (jstatic_DISABLED)))
            (GDSettingsDialog/jm_text _graphics (if ((JR/invoke (this :f_slots) :jm_get _i) :f_locked) "-" (JR/str (JR/i32 (+ _i 1)))) (JR/i32 (- (JR/i32 (+ _left (JR/idiv _w 2))) 4)) (JR/i32 (+ _top (JR/idiv _h 2))) (if (= (this :f_selected) (JR/i32 (+ _i 1))) (jstatic_PANEL) (jstatic_TEXT))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke _graphics :jm_setColor _color))))

(set jproto @{:java-type "GDWeaponHud" :java-interfaces [] :jm_setSlot jm_setSlot :types_jm_setSlot_6 ["Any" "INT" "String" "INT" "INT" "INT" "BOOLEAN" ]  :jm_setSlot_6 jm_setSlot :jm_select jm_select :jm_select_2 jm_select :jm_selected jm_selected :jm_selected_0 jm_selected :jm_changed jm_changed :types_jm_changed_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_changed_2 jm_changed :jm_ammo_3 jm_ammo_3 :jm_reload jm_reload :jm_reload_2 jm_reload :jm_flash jm_flash :jm_flash_2 jm_flash :jm_paint jm_paint :types_jm_paint_4 ["Any" "Graphics" "INT" "INT" "LONG" ]  :jm_paint_4 jm_paint})


