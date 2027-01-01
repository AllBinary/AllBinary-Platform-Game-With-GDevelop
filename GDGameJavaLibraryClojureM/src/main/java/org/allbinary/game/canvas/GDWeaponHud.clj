;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Local weapon HUD. The firing behavior remains the source of ammunition counts. 
(ns GDWeaponHud)

(JR/register 'GDWeaponHud nil '[])

(def jsv_EMPTY (atom nil))
(def jsv_PANEL (atom 0))
(def jsv_TEXT (atom 0))
(def jsv_ACTIVE (atom 0))
(def jsv_LOW (atom 0))
(def jsv_DISABLED (atom 0))
(def jsv_FLASH_MILLIS (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))
(defn jstatic_PANEL [] (JR/ensure-init jclinit-state jclinit) @jsv_PANEL)
(defn jstatic_set_PANEL [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_PANEL v))
(defn jstatic_TEXT [] (JR/ensure-init jclinit-state jclinit) @jsv_TEXT)
(defn jstatic_set_TEXT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_TEXT v))
(defn jstatic_ACTIVE [] (JR/ensure-init jclinit-state jclinit) @jsv_ACTIVE)
(defn jstatic_set_ACTIVE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_ACTIVE v))
(defn jstatic_LOW [] (JR/ensure-init jclinit-state jclinit) @jsv_LOW)
(defn jstatic_set_LOW [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_LOW v))
(defn jstatic_DISABLED [] (JR/ensure-init jclinit-state jclinit) @jsv_DISABLED)
(defn jstatic_set_DISABLED [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_DISABLED v))
(defn jstatic_FLASH_MILLIS [] (JR/ensure-init jclinit-state jclinit) @jsv_FLASH_MILLIS)
(defn jstatic_set_FLASH_MILLIS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_FLASH_MILLIS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDWeaponHud/jnew_3 0 0 false))
    (reset! jsv_PANEL (unchecked-int 0x142231))
    (reset! jsv_TEXT (unchecked-int 0xf3f6ff))
    (reset! jsv_ACTIVE (unchecked-int 0x52dcff))
    (reset! jsv_LOW (unchecked-int 0xff9455))
    (reset! jsv_DISABLED (unchecked-int 0x405063))
    (reset! jsv_FLASH_MILLIS 120)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :slots nil)
  (JR/fdefault this :hotkeys false)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :selected 0)
  (JR/fdefault this :changedFrame 0)
  (JR/fdefault this :lastInput 0)
  (JR/fdefault this :flashUntil 0)
  (JR/fdefault this :flashColor 0)
  (JR/fdefault this :remaining 0.0)
  (JR/fdefault this :duration 0.0)
    (JR/fset this :slots (JR/jvm-new java.util.ArrayList))
    (JR/fset this :bounds (JR/anew "INT" 1 2))
    (JR/fset this :changedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :lastInput (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

    
(defn jinit_3 [this p_width p_height p_hotkeys]
  (let [ l_width p_width l_height p_height l_hotkeys p_hotkeys]
    nil (jinitfields this)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :hotkeys l_hotkeys))
  this)

(defn jnew_3 [p_width p_height p_hotkeys ]
  (let [o (JR/alloc 'GDWeaponHud)] (jinit_3 o p_width p_height p_hotkeys) o))

    
(defn jm_setSlot_6 [this p_index p_name p_magazine p_capacity p_reserve p_locked]
  (let [ l_index p_index l_name p_name l_magazine p_magazine l_capacity p_capacity l_reserve p_reserve l_locked p_locked l_slot (volatile! nil) l_step (volatile! nil) l_at (volatile! nil) l_i (volatile! nil)](JR/method
        (if (or (< l_index 1) (> l_index 64))
            (do
            (JR/jreturn)))
        (JR/jwhile false false (< (JR/invoke (JR/fget this :slots) :jm_size_0) l_index)
            (JR/invoke (JR/fget this :slots) :jm_add_1 (GDWeaponHud_Slot/jnew_0)))
        (vreset! l_slot (JR/invoke (JR/fget this :slots) :jm_get_1 (unchecked-int (unchecked-subtract l_index 1))))
        (JR/fset @l_slot :name l_name)
        (JR/fset @l_slot :locked l_locked)
        (GDWeaponHud/jm_ammo_4 @l_slot l_magazine l_capacity l_reserve)
        (if (and (== (JR/fget this :selected) 0) (not l_locked))
            (do
            (JR/fset this :selected l_index)))
        (JR/fset this :bounds (JR/anew "INT" 1 (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply (JR/invoke (JR/fget this :slots) :jm_size_0) 4))))))
        (vreset! l_step (JR/idiv (JR/fget this :width) (JR/invoke (JR/fget this :slots) :jm_size_0)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :slots) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_at (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 @l_i)))))
            (JR/aset* (JR/fget this :bounds) @l_at (unchecked-int (unchecked-multiply @l_step @l_i)))
            (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_at 1)) (JR/idiv (unchecked-int (unchecked-multiply (JR/fget this :height) 2)) 3))
            (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_at 2)) (unchecked-int (unchecked-subtract @l_step 2)))
            (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_at 3)) (JR/idiv (JR/fget this :height) 3)))))))
(JR/signature 'GDWeaponHud :jm_setSlot_6 "ILjava/lang/String;IIIZ" 'jm_setSlot_6)

    
(defn jm_ammo_4 [p_slot p_magazine p_capacity p_reserve]
  (let [this nil l_slot p_slot l_magazine p_magazine l_capacity p_capacity l_reserve p_reserve]
        (JR/fset l_slot :capacity (max 1 l_capacity))
        (JR/fset l_slot :magazine (min (JR/fget l_slot :capacity) l_magazine))
        (JR/fset l_slot :reserve l_reserve)))

    
(defn jm_select_2 [this p_index p_frame]
  (let [ l_index p_index l_frame p_frame](JR/method
        (if (or (or (or (< l_index 1) (> l_index (JR/invoke (JR/fget this :slots) :jm_size_0))) (== (JR/fget this :selected) l_index)) (JR/fget (JR/invoke (JR/fget this :slots) :jm_get_1 (unchecked-int (unchecked-subtract l_index 1))) :locked))
            (do
            (JR/jreturn)))
        (JR/fset this :selected l_index)
        (JR/fset this :changedFrame l_frame))))
(JR/signature 'GDWeaponHud :jm_select_2 "IJ" 'jm_select_2)

    
(defn jm_selected_0 [this]
  (let []
        (JR/fget this :selected)))

    
(defn jm_changed_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer l_frame (volatile! nil) l_hit (volatile! nil) l_i (volatile! nil)]
        (vreset! l_frame (JR/invoke l_state :jm_frameIndex_0))
        (if (and (not (== (JR/fget this :lastInput) @l_frame)) (JR/invoke l_state :jm_layerVisible_1 (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))
            (do
            (JR/fset this :lastInput @l_frame)
            (vreset! l_hit (JR/invoke l_state :jm_titleHit_2 l_layer (JR/fget this :bounds)))
            (if (>= @l_hit 0)
                (do
                (GDWeaponHud/jm_select_2 this (unchecked-int (unchecked-add @l_hit 1)) @l_frame))
                (if (JR/fget this :hotkeys)
                (do
                (if (and (JR/invoke l_state :jm_justPressed_1 "q") (not (JR/invoke (JR/fget this :slots) :jm_isEmpty_0)))
                    (do
                    (GDWeaponHud/jm_select_2 this (unchecked-int (unchecked-add (rem (JR/fget this :selected) (JR/invoke (JR/fget this :slots) :jm_size_0)) 1)) @l_frame)))
                (do (vreset! l_i 1)
                    (JR/jfor false false (<= @l_i (JR/invoke (JR/fget this :slots) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                    (if (JR/invoke l_state :jm_justPressed_1 (str (JR/s "Num") (JR/s @l_i)))
                        (do
                        (GDWeaponHud/jm_select_2 this @l_i @l_frame))))))))))
        (== (JR/fget this :changedFrame) @l_frame)))
(JR/signature 'GDWeaponHud :jm_changed_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_changed_2)

    
(defn jm_ammo_3 [this p_magazine p_capacity p_reserve]
  (let [ l_magazine p_magazine l_capacity p_capacity l_reserve p_reserve]
        (if (> (JR/fget this :selected) 0)
            (do
            (GDWeaponHud/jm_ammo_4 (JR/invoke (JR/fget this :slots) :jm_get_1 (unchecked-int (unchecked-subtract (JR/fget this :selected) 1))) l_magazine l_capacity l_reserve)))))
(JR/signature 'GDWeaponHud :jm_ammo_3 "III" 'jm_ammo_3)

    
(defn jm_reload_2 [this p_remaining p_duration]
  (let [ l_remaining p_remaining l_duration p_duration]
        (JR/fset this :remaining (max 0 l_remaining))
        (JR/fset this :duration (max 0 l_duration))))
(JR/signature 'GDWeaponHud :jm_reload_2 "DD" 'jm_reload_2)

    
(defn jm_flash_2 [this p_now p_empty]
  (let [ l_now p_now l_empty p_empty]
        (JR/fset this :flashUntil (unchecked-add l_now (GDWeaponHud/jstatic_FLASH_MILLIS)))
        (JR/fset this :flashColor (if l_empty (GDWeaponHud/jstatic_LOW) (GDWeaponHud/jstatic_TEXT)))))
(JR/signature 'GDWeaponHud :jm_flash_2 "JZ" 'jm_flash_2)

    
(defn jm_paint_4 [this p_graphics p_x p_y p_now]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_now p_now l_slot (volatile! nil) l_color (volatile! nil) l_accent (volatile! nil) l_label (volatile! nil) l_fill (volatile! nil) l_at (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_i (volatile! nil)](JR/method
        (if (== (JR/fget this :selected) 0)
            (do
            (JR/jreturn)))
        (vreset! l_slot (JR/invoke (JR/fget this :slots) :jm_get_1 (unchecked-int (unchecked-subtract (JR/fget this :selected) 1))))
        (vreset! l_color (JR/invoke l_graphics :jm_getColor_0))
        (vreset! l_accent (if (< l_now (JR/fget this :flashUntil)) (JR/fget this :flashColor) (if (and (>= (JR/fget @l_slot :magazine) 0) (<= (* (JR/fget @l_slot :magazine) 4) (JR/fget @l_slot :capacity))) (GDWeaponHud/jstatic_LOW) (GDWeaponHud/jstatic_ACTIVE))))
        (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics l_x l_y (JR/fget this :width) (JR/fget this :height) (GDWeaponHud/jstatic_PANEL))
        (vreset! l_label (if (< (JR/fget @l_slot :magazine) 0) "Unlimited" (str (JR/s (str (JR/s (JR/fget @l_slot :magazine)) (JR/s " / "))) (JR/s (if (< (JR/fget @l_slot :reserve) 0) "Unlimited" (JR/fget @l_slot :reserve))))))
        (JR/scall 'GDSettingsDialog :jm_text_5 l_graphics (JR/fget @l_slot :name) (unchecked-int (unchecked-add l_x 8)) (unchecked-int (unchecked-add l_y (JR/idiv (JR/fget this :height) 6))) (GDWeaponHud/jstatic_TEXT))
        (JR/scall 'GDSettingsDialog :jm_text_5 l_graphics @l_label (unchecked-int (unchecked-add l_x 8)) (unchecked-int (unchecked-add l_y (JR/idiv (unchecked-int (unchecked-multiply (JR/fget this :height) 2)) 5))) @l_accent)
        (vreset! l_fill (if (and (> (JR/fget this :remaining) 0.0) (> (JR/fget this :duration) 0.0)) (max 0 (- 1.0 (/ (double (JR/fget this :remaining)) (JR/fget this :duration)))) (if (< (JR/fget @l_slot :magazine) 0) 1 (/ (double (double (JR/c2i (JR/fget @l_slot :magazine)))) (JR/fget @l_slot :capacity)))))
        (JR/invoke l_graphics :jm_setColor_1 (bit-or (unchecked-int 0xff000000) @l_accent))
        (JR/invoke l_graphics :jm_fillRect_4 (unchecked-int (unchecked-add l_x 8)) (unchecked-int (unchecked-add l_y (JR/idiv (unchecked-int (unchecked-multiply (JR/fget this :height) 11)) 20))) (JR/d2i (* (double (JR/c2i (unchecked-int (unchecked-subtract (JR/fget this :width) 16)))) @l_fill)) 4)
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :slots) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_at (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 @l_i)))))
            (vreset! l_left (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) @l_at))))
            (vreset! l_top (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_at 1))))))
            (vreset! l_w (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_at 2))))
            (vreset! l_h (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_at 3))))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics @l_left @l_top @l_w @l_h (if (== (JR/fget this :selected) (unchecked-int (unchecked-add @l_i 1))) @l_accent (GDWeaponHud/jstatic_DISABLED)))
            (JR/scall 'GDSettingsDialog :jm_text_5 l_graphics (if (JR/fget (JR/invoke (JR/fget this :slots) :jm_get_1 @l_i) :locked) "-" (JR/s (unchecked-int (unchecked-add @l_i 1)))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left (JR/idiv @l_w 2))) 4)) (unchecked-int (unchecked-add @l_top (JR/idiv @l_h 2))) (if (== (JR/fget this :selected) (unchecked-int (unchecked-add @l_i 1))) (GDWeaponHud/jstatic_PANEL) (GDWeaponHud/jstatic_TEXT)))))
        (JR/invoke l_graphics :jm_setColor_1 @l_color))))
(JR/signature 'GDWeaponHud :jm_paint_4 "Ljavax/microedition/lcdui/Graphics;IIJ" 'jm_paint_4)


(ns GDWeaponHud_Slot)

(JR/register 'GDWeaponHud_Slot nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :magazine 0)
  (JR/fdefault this :capacity 0)
  (JR/fdefault this :reserve 0)
  (JR/fdefault this :locked false)
        (JR/fset this :name "")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDWeaponHud_Slot)] (jinit_0 o) o))



