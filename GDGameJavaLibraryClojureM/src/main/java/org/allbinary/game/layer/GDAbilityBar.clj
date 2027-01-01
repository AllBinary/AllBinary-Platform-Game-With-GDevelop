;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
(ns GDAbilityBar)

(JR/register 'GDAbilityBar nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDAbilityBar/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :slots nil)
  (JR/fdefault this :icons nil)
  (JR/fdefault this :startX 0)
  (JR/fdefault this :startY 0)
  (JR/fdefault this :stepX 0)
  (JR/fdefault this :stepY 0)
  (JR/fdefault this :size 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :stride 0)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :useKeys false)
  (JR/fdefault this :time 0)
    (JR/fset this :slots (JR/jvm-new java.util.ArrayList))
    (JR/fset this :icons (JR/jvm-new java.util.ArrayList))
    (JR/fset this :pixels (JR/anew "INT" 1 0))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDAbilityBar)] (jinit_0 o) o))

    
(defn jinit_10 [this p_atlas p_names p_width p_height p_x p_y p_size p_spacing p_vertical p_keys]
  (let [ l_atlas p_atlas l_names p_names l_width p_width l_height p_height l_x p_x l_y p_y l_size p_size l_spacing p_spacing l_vertical p_vertical l_keys p_keys l_ (volatile! nil) l_icon (volatile! nil) l_image (volatile! nil)]
    nil (jinitfields this)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :startX l_x)
        (JR/fset this :startY l_y)
        (JR/fset this :size l_size)
        (JR/fset this :stepX (if l_vertical 0 (unchecked-int (unchecked-add l_size l_spacing))))
        (JR/fset this :stepY (if l_vertical (unchecked-int (unchecked-add l_size l_spacing)) 0))
        (JR/fset this :useKeys l_keys)
        (let [jfe_N73361 (JR/invoke l_names :jm_split_1 ",") jfi_N73361 (volatile! 0)]
            (JR/jfor false false (< @jfi_N73361 (JR/alen jfe_N73361)) (vswap! jfi_N73361 inc) (vreset! l_icon (JR/aget* jfe_N73361 @jfi_N73361))
            (JR/invoke (JR/fget this :icons) :jm_add_1 @l_icon)))
        (vreset! l_image (JR/scall 'GDWorldImage :jm_load_1 l_atlas))
        (JR/fset this :stride (JR/invoke @l_image :jm_getWidth_0))
        (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :stride) (JR/invoke @l_image :jm_getHeight_0)))))
        (JR/invoke @l_image :jm_getRGB_7 (JR/fget this :pixels) 0 (JR/fget this :stride) 0 0 (JR/fget this :stride) (JR/invoke @l_image :jm_getHeight_0)))
  this)

(defn jnew_10 [p_atlas p_names p_width p_height p_x p_y p_size p_spacing p_vertical p_keys ]
  (let [o (JR/alloc 'GDAbilityBar)] (jinit_10 o p_atlas p_names p_width p_height p_x p_y p_size p_spacing p_vertical p_keys) o))

    
(defn jm_slot_1 [this p_id]
  (let [ l_id p_id l_ (volatile! nil) l_slot (volatile! nil)](JR/method
        (let [jfe_N73951 (JR/invoke (JR/fget this :slots) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N73951 :jm_hasNext_0) (vreset! l_slot (JR/invoke jfe_N73951 :jm_next_0))
            (if (JR/invoke (JR/fget @l_slot :id) :jm_equals_1 l_id)
                (do
                (JR/jreturn @l_slot)))))
        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unknown ability ") (JR/s l_id)))))))
(JR/signature 'GDAbilityBar :jm_slot_1 "Ljava/lang/String;" 'jm_slot_1)

    
(defn jm_add_6 [this p_id p_name p_icon p_key p_seconds p_maximum]
  (let [ l_id p_id l_name p_name l_icon p_icon l_key p_key l_seconds p_seconds l_maximum p_maximum l_found (volatile! nil) l_ (volatile! nil) l_existing (volatile! nil) l_slot (volatile! nil)]
        (if (JR/eq this (GDAbilityBar/jstatic_EMPTY))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalStateException "Uninitialized ability bar"))))
        (vreset! l_found false)
        (let [jfe_N74239 (JR/invoke (JR/fget this :slots) :jm_iterator_0)]
            (JR/jwhile true false (JR/invoke jfe_N74239 :jm_hasNext_0) (vreset! l_existing (JR/invoke jfe_N74239 :jm_next_0))
            (if (JR/invoke (JR/fget @l_existing :id) :jm_equals_1 l_id)
                (do
                (vreset! l_found true)
                (JR/jbreak)))))
        (vreset! l_slot (if @l_found (GDAbilityBar/jm_slot_1 this l_id) (GDAbilityBar_Slot/jnew_0)))
        (JR/fset @l_slot :id l_id)
        (JR/fset @l_slot :name l_name)
        (JR/fset @l_slot :key l_key)
        (JR/fset @l_slot :icon (JR/invoke (JR/fget this :icons) :jm_indexOf_1 l_icon))
        (if (< (JR/fget @l_slot :icon) 0)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Missing ability icon ") (JR/s l_icon))))))
        (JR/fset @l_slot :interval (max 0 (java.lang.Math/round (double (* l_seconds 1000.0)))))
        (JR/fset @l_slot :maximum (max 0 l_maximum))
        (JR/invoke @l_slot :jm_reset_0)
        (if (not @l_found)
            (do
            (JR/invoke (JR/fget this :slots) :jm_add_1 @l_slot)))))
(JR/signature 'GDAbilityBar :jm_add_6 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DI" 'jm_add_6)

    
(defn jm_reset_0 [this]
  (let [ l_ (volatile! nil) l_item (volatile! nil)]
        (let [jfe_N75049 (JR/invoke (JR/fget this :slots) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N75049 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N75049 :jm_next_0))
            (JR/invoke @l_item :jm_reset_0)))))

    
(defn jm_lock_2 [this p_id p_locked]
  (let [ l_id p_id l_locked p_locked]
        (JR/fset (GDAbilityBar/jm_slot_1 this l_id) :locked l_locked)))
(JR/signature 'GDAbilityBar :jm_lock_2 "Ljava/lang/String;Z" 'jm_lock_2)

    
(defn jm_highlight_2 [this p_id p_active]
  (let [ l_id p_id l_active p_active]
        (JR/fset (GDAbilityBar/jm_slot_1 this l_id) :highlighted l_active)))
(JR/signature 'GDAbilityBar :jm_highlight_2 "Ljava/lang/String;Z" 'jm_highlight_2)

    
(defn jm_triggered_1 [this p_id]
  (let [ l_id p_id]
        (JR/fget (GDAbilityBar/jm_slot_1 this l_id) :triggered)))
(JR/signature 'GDAbilityBar :jm_triggered_1 "Ljava/lang/String;" 'jm_triggered_1)

    
(defn jm_locked_1 [this p_id]
  (let [ l_id p_id]
        (JR/fget (GDAbilityBar/jm_slot_1 this l_id) :locked)))
(JR/signature 'GDAbilityBar :jm_locked_1 "Ljava/lang/String;" 'jm_locked_1)

    
(defn jm_charges_1 [this p_id]
  (let [ l_id p_id]
        (JR/fget (GDAbilityBar/jm_slot_1 this l_id) :charges)))
(JR/signature 'GDAbilityBar :jm_charges_1 "Ljava/lang/String;" 'jm_charges_1)

    
(defn jm_count_0 [this]
  (let []
        (JR/invoke (JR/fget this :slots) :jm_size_0)))

    
(defn jm_key_1 [this p_index]
  (let [ l_index p_index]
        (JR/fget (JR/invoke (JR/fget this :slots) :jm_get_1 l_index) :key)))
(JR/signature 'GDAbilityBar :jm_key_1 "I" 'jm_key_1)

    
(defn jm_keys_0 [this]
  (let []
        (JR/fget this :useKeys)))

    
(defn jm_remaining_1 [this p_id]
  (let [ l_id p_id]
        (max 0 (unchecked-subtract (JR/fget (GDAbilityBar/jm_slot_1 this l_id) :deadline) (JR/fget this :time)))))
(JR/signature 'GDAbilityBar :jm_remaining_1 "Ljava/lang/String;" 'jm_remaining_1)

    
(defn jm_begin_1 [this p_now]
  (let [ l_now p_now l_ (volatile! nil) l_item (volatile! nil)]
        (JR/fset this :time l_now)
        (let [jfe_N75984 (JR/invoke (JR/fget this :slots) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N75984 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N75984 :jm_next_0))
            (JR/invoke @l_item :jm_advance_1 l_now)))))
(JR/signature 'GDAbilityBar :jm_begin_1 "J" 'jm_begin_1)

    
(defn jm_input_3 [this p_index p_held p_pressed]
  (let [ l_index p_index l_held p_held l_pressed p_pressed l_slot (volatile! nil)]
        (vreset! l_slot (JR/invoke (JR/fget this :slots) :jm_get_1 l_index))
        (if (or l_pressed (and l_held (not (JR/fget @l_slot :held))))
            (do
            (JR/invoke @l_slot :jm_trigger_1 (JR/fget this :time))))
        (JR/fset @l_slot :held l_held)))
(JR/signature 'GDAbilityBar :jm_input_3 "IZZ" 'jm_input_3)

    
(defn jm_at_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_dx (volatile! nil) l_dy (volatile! nil) l_index (volatile! nil)](JR/method
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke (JR/fget this :slots) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_dx (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract l_x (JR/fget this :startX))) (unchecked-int (unchecked-multiply @l_index (JR/fget this :stepX))))))
            (vreset! l_dy (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract l_y (JR/fget this :startY))) (unchecked-int (unchecked-multiply @l_index (JR/fget this :stepY))))))
            (if (and (and (and (>= @l_dx 0) (< @l_dx (JR/fget this :size))) (>= @l_dy 0)) (< @l_dy (JR/fget this :size)))
                (do
                (JR/jreturn @l_index)))))
        (unchecked-int (unchecked-negate (JR/c2i 1))))))
(JR/signature 'GDAbilityBar :jm_at_2 "II" 'jm_at_2)

    
(defn jm_click_4 [this p_x1 p_y1 p_x2 p_y2]
  (let [ l_x1 p_x1 l_y1 p_y1 l_x2 p_x2 l_y2 p_y2 l_index (volatile! nil)]
        (vreset! l_index (GDAbilityBar/jm_at_2 this l_x1 l_y1))
        (if (and (>= @l_index 0) (== @l_index (GDAbilityBar/jm_at_2 this l_x2 l_y2)))
            (do
            (JR/invoke (JR/invoke (JR/fget this :slots) :jm_get_1 @l_index) :jm_trigger_1 (JR/fget this :time))))))
(JR/signature 'GDAbilityBar :jm_click_4 "IIII" 'jm_click_4)

    
(defn jm_draw_5 [this p_graphics p_index p_x p_y p_rows]
  (let [ l_graphics p_graphics l_index p_index l_x p_x l_y p_y l_rows p_rows l_start (volatile! nil) l_offset (volatile! nil)]
        (vreset! l_start (unchecked-int (unchecked-subtract (JR/fget this :size) l_rows)))
        (if (> l_rows 0)
            (do
            (vreset! l_offset (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/fget this :height) (unchecked-int (unchecked-multiply (JR/idiv l_index 4) (JR/fget this :size))))) @l_start)) (JR/fget this :stride))) (unchecked-int (unchecked-multiply (rem l_index 4) (JR/fget this :size))))))
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) @l_offset (JR/fget this :stride) l_x (unchecked-int (unchecked-add l_y @l_start)) (JR/fget this :size) l_rows true)))))
(JR/signature 'GDAbilityBar :jm_draw_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_draw_5)

    
(defn jm_label_5 [this p_graphics p_value p_kind p_x p_y]
  (let [ l_graphics p_graphics l_value p_value l_kind p_kind l_x p_x l_y p_y l_first (volatile! nil) l_glyph (volatile! nil) l_offset (volatile! nil) l_i (volatile! nil)]
        (vreset! l_first (unchecked-int (unchecked-add (JR/fget this :height) (unchecked-int (unchecked-multiply (JR/fget this :size) (JR/idiv (unchecked-int (unchecked-add (JR/invoke (JR/fget this :icons) :jm_size_0) 6)) 4))))))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/slength l_value)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_glyph (JR/invoke "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" :jm_indexOf_1 (java.lang.Character/toUpperCase (JR/char-at l_value @l_i))))
            (if (< @l_glyph 0)
                (do
                (JR/jcontinue)))
            (vreset! l_offset (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_first (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add l_kind (JR/idiv @l_glyph 10))) 30)))) (JR/fget this :stride))) (unchecked-int (unchecked-multiply (rem @l_glyph 10) 28)))))
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) @l_offset (JR/fget this :stride) (unchecked-int (unchecked-add l_x (unchecked-int (unchecked-multiply @l_i 16)))) l_y 28 30 true)))))
(JR/signature 'GDAbilityBar :jm_label_5 "Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;III" 'jm_label_5)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_slot (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_remaining (volatile! nil) l_index (volatile! nil)]
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 (JR/fget this :stride) l_x l_y (JR/fget this :width) (JR/fget this :height) true)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke (JR/fget this :slots) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_slot (JR/invoke (JR/fget this :slots) :jm_get_1 @l_index))
            (vreset! l_left (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/fget this :startX))) (unchecked-int (unchecked-multiply @l_index (JR/fget this :stepX))))))
            (vreset! l_top (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/fget this :startY))) (unchecked-int (unchecked-multiply @l_index (JR/fget this :stepY))))))
            (GDAbilityBar/jm_draw_5 this l_graphics (JR/fget @l_slot :icon) @l_left @l_top (JR/fget this :size))
            (if (JR/fget @l_slot :highlighted)
                (do
                (GDAbilityBar/jm_draw_5 this l_graphics (unchecked-int (unchecked-add (JR/invoke (JR/fget this :icons) :jm_size_0) 1)) @l_left @l_top (JR/fget this :size))))
            (if (JR/fget @l_slot :locked)
                (do
                (GDAbilityBar/jm_draw_5 this l_graphics (JR/invoke (JR/fget this :icons) :jm_size_0) @l_left @l_top (JR/fget this :size))))
            (vreset! l_remaining (max 0 (unchecked-subtract (JR/fget @l_slot :deadline) (JR/fget this :time))))
            (if (and (> @l_remaining 0) (> (JR/fget @l_slot :interval) 0))
                (do
                (GDAbilityBar/jm_draw_5 this l_graphics (unchecked-int (unchecked-add (JR/invoke (JR/fget this :icons) :jm_size_0) 2)) @l_left @l_top (JR/i32 (min (JR/fget this :size) (JR/ldiv (unchecked-multiply @l_remaining (JR/fget this :size)) (JR/fget @l_slot :interval)))))
                (GDAbilityBar/jm_label_5 this l_graphics (JR/s (JR/ldiv (unchecked-add @l_remaining 999) 1000)) 5 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left (JR/idiv (JR/fget this :size) 2))) 14)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top (JR/idiv (JR/fget this :size) 2))) 12)))))
            (if (JR/fget this :useKeys)
                (do
                (GDAbilityBar/jm_label_5 this l_graphics (JR/fget @l_slot :key) 0 @l_left (unchecked-int (unchecked-subtract @l_top 3)))))
            (if (> (JR/fget @l_slot :maximum) 0)
                (do
                (GDAbilityBar/jm_label_5 this l_graphics (JR/s (JR/fget @l_slot :charges)) 4 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left (JR/fget this :size))) 29)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top (JR/fget this :size))) 31)))))))))
(JR/signature 'GDAbilityBar :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)


(ns GDAbilityBar_Slot)

(JR/register 'GDAbilityBar_Slot nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :id nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :key nil)
  (JR/fdefault this :icon 0)
  (JR/fdefault this :interval 0)
  (JR/fdefault this :deadline 0)
  (JR/fdefault this :maximum 0)
  (JR/fdefault this :charges 0)
  (JR/fdefault this :locked false)
  (JR/fdefault this :highlighted false)
  (JR/fdefault this :triggered false)
  (JR/fdefault this :held false)
        (JR/fset this :id "")
        (JR/fset this :name "")
        (JR/fset this :key "")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDAbilityBar_Slot)] (jinit_0 o) o))

        
(defn jm_reset_0 [this]
  (let []
            (JR/fset this :deadline 0)
            (JR/fset this :charges (JR/fget this :maximum))))

        
(defn jm_advance_1 [this p_now]
  (let [ l_now p_now](JR/method
            (JR/fset this :triggered false)
            (if (or (== (JR/fget this :deadline) 0) (> (JR/fget this :deadline) l_now))
                (do
                (JR/jreturn)))
            (if (and (> (JR/fget this :maximum) 0) (< (JR/fget this :charges) (JR/fget this :maximum)))
                (do
                (JR/finc this :charges 1 :int false)))
            (JR/fset this :deadline (if (< (JR/fget this :charges) (JR/fget this :maximum)) (unchecked-add l_now (JR/fget this :interval)) 0)))))
(JR/signature 'GDAbilityBar_Slot :jm_advance_1 "J" 'jm_advance_1)

        
(defn jm_trigger_1 [this p_now]
  (let [ l_now p_now](JR/method
            (if (or (or (JR/fget this :locked) (JR/fget this :triggered)) (if (== (JR/fget this :maximum) 0) (> (JR/fget this :deadline) l_now) (== (JR/fget this :charges) 0)))
                (do
                (JR/jreturn)))
            (if (> (JR/fget this :maximum) 0)
                (do
                (JR/finc this :charges -1 :int false)))
            (if (and (> (JR/fget this :interval) 0) (== (JR/fget this :deadline) 0))
                (do
                (JR/fset this :deadline (unchecked-add l_now (JR/fget this :interval)))))
            (JR/fset this :triggered true))))
(JR/signature 'GDAbilityBar_Slot :jm_trigger_1 "J" 'jm_trigger_1)



