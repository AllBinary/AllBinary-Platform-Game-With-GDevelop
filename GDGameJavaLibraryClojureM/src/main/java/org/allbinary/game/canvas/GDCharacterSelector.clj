;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; CharacterSelector carousel. The selected item is distinct from the currently focused card. 
(ns GDCharacterSelector)

(JR/register 'GDCharacterSelector nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDCharacterSelector/jnew_3 (JR/anew "String" 1 0) (JR/anew "INT" 1 0) (JR/anew "String" 2 0)))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :cards nil)
  (JR/fdefault this :labels nil)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :animations nil)
  (JR/fdefault this :focused 0)
  (JR/fdefault this :selected nil)
  (JR/fdefault this :lockedChoice nil)
  (JR/fdefault this :selectedFrame 0)
  (JR/fdefault this :lockedFrame 0)
  (JR/fdefault this :inputFrame 0)
    (JR/fset this :cards (JR/jvm-new java.util.ArrayList))
    (JR/fset this :selected "")
    (JR/fset this :lockedChoice "")
    (JR/fset this :selectedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :lockedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :inputFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

    
(defn jinit_3 [this p_labels p_bounds p_animations]
  (let [ l_labels p_labels l_bounds p_bounds l_animations p_animations]
    nil (jinitfields this)
        (JR/fset this :labels l_labels)
        (JR/fset this :bounds l_bounds)
        (JR/fset this :animations l_animations))
  this)

(defn jnew_3 [p_labels p_bounds p_animations ]
  (let [o (JR/alloc 'GDCharacterSelector)] (jinit_3 o p_labels p_bounds p_animations) o))

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :cards) :jm_clear_0)
        (JR/fset this :focused 0)
        (JR/fset this :selected "")
        (JR/fset this :lockedChoice "")
        (JR/fset this :selectedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :lockedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :inputFrame (unchecked-int (unchecked-negate (JR/c2i 1))))))

    
(defn jm_find_1 [this p_id]
  (let [ l_id p_id l_index (volatile! nil)](JR/method
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke (JR/fget this :cards) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (if (JR/sequals l_id (JR/fget (JR/invoke (JR/fget this :cards) :jm_get_1 @l_index) :id))
                (do
                (JR/jreturn @l_index)))))
        (unchecked-int (unchecked-negate (JR/c2i 1))))))
(JR/signature 'GDCharacterSelector :jm_find_1 "Ljava/lang/String;" 'jm_find_1)

    
(defn jm_add_2 [this p_state p_card]
  (let [ l_state p_state l_card p_card l_i (volatile! nil) l_ (volatile! nil) l_frames (volatile! nil) l_index (volatile! nil)]
        (let [jfe_N92461 (JR/fget this :animations) jfi_N92461 (volatile! 0)]
            (JR/jfor true false (< @jfi_N92461 (JR/alen jfe_N92461)) (vswap! jfi_N92461 inc) (vreset! l_frames (JR/aget* jfe_N92461 @jfi_N92461))
            (if (and (> (JR/alen @l_frames) 1) (JR/invoke (JR/aget* @l_frames 0) :jm_equals_1 (JR/fget l_card :animation)))
                (do
                (JR/fset l_card :images (JR/anew "Object" 1 (unchecked-int (unchecked-subtract (JR/alen @l_frames) 1))))
                (do (vreset! l_i 1)
                    (JR/jfor false false (< @l_i (JR/alen @l_frames)) (do (JR/vinc l_i 1 :int false))
                    (JR/aset* (JR/fget l_card :images) (unchecked-int (unchecked-subtract @l_i 1)) (JR/aget* (JR/invoke l_state :jm_worldImage_1 (JR/aget* @l_frames @l_i)) 0))))
                (JR/jbreak)))))
        (vreset! l_index (GDCharacterSelector/jm_find_1 this (JR/fget l_card :id)))
        (if (< @l_index 0)
            (do
            (JR/invoke (JR/fget this :cards) :jm_add_1 l_card))
            (do
            (JR/invoke (JR/fget this :cards) :jm_set_2 @l_index l_card)))))
(JR/signature 'GDCharacterSelector :jm_add_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDCharacterSelector$Card;" 'jm_add_2)

    
(defn jm_confirm_2 [this p_card p_frame]
  (let [ l_card p_card l_frame p_frame]
        (if (JR/fget l_card :locked)
            (do
            (JR/fset this :lockedChoice (JR/fget l_card :id))
            (JR/fset this :lockedFrame l_frame))
            (do
            (JR/fset this :selected (JR/fget l_card :id))
            (JR/fset this :selectedFrame l_frame)))))
(JR/signature 'GDCharacterSelector :jm_confirm_2 "Lorg/allbinary/game/canvas/GDCharacterSelector$Card;J" 'jm_confirm_2)

    
(defn jm_input_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer l_frame (volatile! nil) l_hit (volatile! nil)](JR/method
        (vreset! l_frame (JR/invoke l_state :jm_frameIndex_0))
        (if (or (or (== (JR/fget this :inputFrame) @l_frame) (JR/invoke (JR/fget this :cards) :jm_isEmpty_0)) (not (JR/invoke l_layer :jm_isVisible_0)))
            (do
            (JR/jreturn)))
        (JR/fset this :inputFrame @l_frame)
        (vreset! l_hit (JR/invoke l_state :jm_titleHit_2 l_layer (JR/fget this :bounds)))
        (if (or (or (== @l_hit 0) (JR/invoke l_state :jm_justPressed_1 "Left")) (JR/invoke l_state :jm_justPressed_1 "a"))
            (do
            (JR/fset this :focused (rem (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/fget this :focused) (JR/invoke (JR/fget this :cards) :jm_size_0))) 1)) (JR/invoke (JR/fget this :cards) :jm_size_0))))
            (if (or (or (== @l_hit 1) (JR/invoke l_state :jm_justPressed_1 "Right")) (JR/invoke l_state :jm_justPressed_1 "d"))
            (do
            (JR/fset this :focused (rem (unchecked-int (unchecked-add (JR/fget this :focused) 1)) (JR/invoke (JR/fget this :cards) :jm_size_0))))))
        (if (or (or (or (== @l_hit 2) (JR/invoke l_state :jm_justPressed_1 "Return")) (JR/invoke l_state :jm_justPressed_1 "Space")) (JR/invoke l_state :jm_justPressed_1 "NumpadReturn"))
            (do
            (GDCharacterSelector/jm_confirm_2 this (JR/invoke (JR/fget this :cards) :jm_get_1 (JR/fget this :focused)) @l_frame))))))
(JR/signature 'GDCharacterSelector :jm_input_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_input_2)

    
(defn jm_process_3 [this p_data p_layer p_operation]
  (let [ l_data p_data l_layer p_layer l_operation p_operation l_frame (volatile! nil) l_id (volatile! nil) l_index (volatile! nil) l_card (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_frame (JR/invoke (JR/fget l_data :state) :jm_frameIndex_0))
        (if (or (JR/sequals "WasItemSelected" l_operation) (JR/sequals "WasLockedItemChosen" l_operation))
            (do
            (GDCharacterSelector/jm_input_2 this (JR/fget l_data :state) l_layer)
            (JR/jreturn (if (JR/sequals "WasItemSelected" l_operation) (== (JR/fget this :selectedFrame) @l_frame) (== (JR/fget this :lockedFrame) @l_frame)))))
        (vreset! l_id (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 1)))
        (if (JR/sequals "AddItem" l_operation)
            (do
            (GDCharacterSelector/jm_add_2 this (JR/fget l_data :state) (GDCharacterSelector_Card/jnew_4 @l_id (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 2)) (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 3)) (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 4))))
            (JR/jreturn true)))
        (vreset! l_index (GDCharacterSelector/jm_find_1 this @l_id))
        (if (< @l_index 0)
            (do
            (JR/jreturn false)))
        (vreset! l_card (JR/invoke (JR/fget this :cards) :jm_get_1 @l_index))
        (let [jswitch l_operation]
            (cond
            (or (JR/case-eq jswitch "SetItemStats")) (do
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/alen (JR/fget @l_card :stats))) (do (JR/vinc l_i 1 :int false))
                    (JR/aset* (JR/fget @l_card :stats) @l_i (max 0 (min 100 (JR/i32 (java.lang.Math/round (double (JR/invoke l_data :jm_n_1 (unchecked-int (unchecked-add @l_i 2)))))))))))
                nil)
            (or (JR/case-eq jswitch "LockItem")) (do
                (JR/fset @l_card :locked (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 2)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 2))))
                (JR/fset @l_card :price (JR/d2i (JR/invoke l_data :jm_n_1 3)))
                nil)
            (or (JR/case-eq jswitch "SelectItem")) (do
                (JR/fset this :selected @l_id)
                (JR/fset this :focused @l_index)
                nil)
            (or (JR/case-eq jswitch "FocusItem")) (do
                (JR/fset this :focused @l_index)
                nil)
            (or (JR/case-eq jswitch "ChooseItem")) (do
                (GDCharacterSelector/jm_confirm_2 this @l_card @l_frame)
                nil)
            (or (JR/case-eq jswitch "IsItemLocked")) (do
                (JR/jreturn (JR/fget @l_card :locked)))
            :else (do
                (JR/jreturn false))))
        true)))
(JR/signature 'GDCharacterSelector :jm_process_3 "Lorg/allbinary/game/canvas/GDInstruction;Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_process_3)

    
(defn jm_selected_0 [this]
  (let []
        (JR/fget this :selected)))

    
(defn jm_lockedChoice_0 [this]
  (let []
        (JR/fget this :lockedChoice)))

    
(defn jm_focused_0 [this]
  (let []
        (if (JR/invoke (JR/fget this :cards) :jm_isEmpty_0) "" (JR/fget (JR/invoke (JR/fget this :cards) :jm_get_1 (JR/fget this :focused)) :id))))

    
(defn jm_button_6 [p_g p_bounds p_index p_x p_y p_label]
  (let [this nil l_g p_g l_bounds p_bounds l_index p_index l_x p_x l_y p_y l_label p_label l_start (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_width (volatile! nil) l_height (volatile! nil)]
        (vreset! l_start (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply l_index 4)))))
        (vreset! l_left (unchecked-int (unchecked-add l_x (JR/aget* l_bounds @l_start))))
        (vreset! l_top (unchecked-int (unchecked-add l_y (JR/aget* l_bounds (unchecked-int (unchecked-add @l_start 1))))))
        (vreset! l_width (JR/aget* l_bounds (unchecked-int (unchecked-add @l_start 2))))
        (vreset! l_height (JR/aget* l_bounds (unchecked-int (unchecked-add @l_start 3))))
        (JR/scall 'GDSettingsDialog :jm_box_6 l_g @l_left @l_top @l_width @l_height (unchecked-int 0x3967a0))
        (JR/scall 'GDSettingsDialog :jm_center_4 l_g l_label (unchecked-int (unchecked-add @l_left (JR/idiv @l_width 2))) (unchecked-int (unchecked-add @l_top (JR/idiv @l_height 2))))))

    
(defn jm_paint_3 [this p_g p_x p_y]
  (let [ l_g p_g l_x p_x l_y p_y l_original (volatile! nil) l_color (volatile! nil) l_center (volatile! nil) l_card (volatile! nil) l_mid (volatile! nil) l_top (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_image (volatile! nil) l_size (volatile! nil) l_imageWidth (volatile! nil) l_imageHeight (volatile! nil) l_largest (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_row (volatile! nil) l_start (volatile! nil) l_i (volatile! nil) l_delta (volatile! nil)](JR/method
        (if (JR/invoke (JR/fget this :cards) :jm_isEmpty_0)
            (do
            (JR/jreturn)))
        (vreset! l_original (JR/invoke l_g :jm_getFont_0))
        (vreset! l_color (JR/invoke l_g :jm_getColor_0))
        (try (do
            (vreset! l_center (unchecked-int (unchecked-add l_x (JR/idiv (JR/aget* (JR/fget this :bounds) 0) 2))))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_g l_x l_y (JR/aget* (JR/fget this :bounds) 0) (JR/aget* (JR/fget this :bounds) 1) (unchecked-int 0x14263e))
            (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 32))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_g (JR/aget* (JR/fget this :labels) 0) @l_center (unchecked-int (unchecked-add l_y 66)))
            (do (vreset! l_delta (unchecked-int (unchecked-negate (JR/c2i 1))))
                (JR/jfor false true (<= @l_delta 1) (do (JR/vinc l_delta 1 :int false))
                (if (>= (abs @l_delta) (JR/invoke (JR/fget this :cards) :jm_size_0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_card (JR/invoke (JR/fget this :cards) :jm_get_1 (java.lang.Math/floorMod (double (unchecked-int (unchecked-add (JR/fget this :focused) @l_delta))) (double (JR/invoke (JR/fget this :cards) :jm_size_0)))))
                (vreset! l_mid (unchecked-int (unchecked-add @l_center (unchecked-int (unchecked-multiply @l_delta 258)))))
                (vreset! l_top (JR/add (unchecked-int (unchecked-add l_y 128)) (* 28 (abs @l_delta))))
                (vreset! l_width (if (== @l_delta 0) 268 190))
                (vreset! l_height (if (== @l_delta 0) 362 304))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_mid (JR/idiv @l_width 2))) 3)) (unchecked-int (unchecked-subtract @l_top 3)) (unchecked-int (unchecked-add @l_width 6)) (unchecked-int (unchecked-add @l_height 6)) (if (== @l_delta 0) (unchecked-int 0xe9c064) (unchecked-int 0x344869)))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-subtract @l_mid (JR/idiv @l_width 2))) @l_top @l_width @l_height (unchecked-int 0x223957))
                (if (> (JR/alen (JR/fget @l_card :images)) 0)
                    (do
                    (vreset! l_image (JR/aget* (JR/fget @l_card :images) (JR/i32 (rem (JR/ldiv (java.lang.System/currentTimeMillis) 120) (JR/alen (JR/fget @l_card :images))))))
                    (vreset! l_size (if (== @l_delta 0) 128 92))
                    (vreset! l_imageWidth (JR/invoke (JR/invoke @l_image :jm_getSource_0) :jm_getWidth_0))
                    (vreset! l_imageHeight (JR/invoke (JR/invoke @l_image :jm_getSource_0) :jm_getHeight_0))
                    (vreset! l_largest (max 1 (max @l_imageWidth @l_imageHeight)))
                    (vreset! l_w (JR/idiv (unchecked-int (unchecked-multiply @l_imageWidth @l_size)) @l_largest))
                    (vreset! l_h (JR/idiv (unchecked-int (unchecked-multiply @l_imageHeight @l_size)) @l_largest))
                    (JR/invoke @l_image :jm_draw_6 l_g (unchecked-int (unchecked-subtract @l_mid (JR/idiv @l_w 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_top 20)) (JR/idiv (unchecked-int (unchecked-subtract @l_size @l_h)) 2))) 0 @l_w @l_h)))
                (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 21))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_g (JR/fget @l_card :name) @l_mid (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top @l_height)) 176)))
                (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_PLAIN") 15))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_g (JR/fget @l_card :description) @l_mid (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top @l_height)) 148)))
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/alen (JR/fget @l_card :stats))) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_row (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top @l_height)) 112)) (unchecked-int (unchecked-multiply 27 @l_i)))))
                    (vreset! l_start (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_mid (JR/idiv @l_width 2))) 82)))
                    (JR/scall 'GDSettingsDialog :jm_center_4 l_g (JR/aget* (JR/fget this :labels) (unchecked-int (unchecked-add @l_i 1))) (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_mid (JR/idiv @l_width 2))) 44)) @l_row)
                    (JR/scall 'GDSettingsDialog :jm_box_6 l_g @l_start (unchecked-int (unchecked-subtract @l_row 5)) (unchecked-int (unchecked-subtract @l_width 100)) 10 (unchecked-int 0x14263e))
                    (JR/scall 'GDSettingsDialog :jm_box_6 l_g @l_start (unchecked-int (unchecked-subtract @l_row 5)) (JR/div (* (unchecked-int (unchecked-subtract @l_width 100)) (JR/aget* (JR/fget @l_card :stats) @l_i)) 100) 10 (unchecked-int 0x50d6bc))))
                (if (or (JR/fget @l_card :locked) (JR/sequals (JR/fget this :selected) (JR/fget @l_card :id)))
                    (do
                    (JR/scall 'GDSettingsDialog :jm_center_4 l_g (if (JR/fget @l_card :locked) (str (JR/s (str (JR/s (JR/aget* (JR/fget this :labels) 6)) (JR/s " "))) (JR/s (JR/fget @l_card :price))) (JR/aget* (JR/fget this :labels) 5)) @l_mid (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top @l_height)) 24)))))))
            (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 23))
            (GDCharacterSelector/jm_button_6 l_g (JR/fget this :bounds) 0 l_x l_y "<")
            (GDCharacterSelector/jm_button_6 l_g (JR/fget this :bounds) 1 l_x l_y ">")
            (GDCharacterSelector/jm_button_6 l_g (JR/fget this :bounds) 2 l_x l_y (if (JR/fget (JR/invoke (JR/fget this :cards) :jm_get_1 (JR/fget this :focused)) :locked) (JR/aget* (JR/fget this :labels) 6) (JR/aget* (JR/fget this :labels) 4))))
            (finally
            (JR/invoke l_g :jm_setFont_1 @l_original)
            (JR/invoke l_g :jm_setColor_1 @l_color))))))
(JR/signature 'GDCharacterSelector :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)


(ns GDCharacterSelector_Card)

(JR/register 'GDCharacterSelector_Card nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :id nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :description nil)
  (JR/fdefault this :animation nil)
  (JR/fdefault this :stats nil)
  (JR/fdefault this :images nil)
  (JR/fdefault this :locked false)
  (JR/fdefault this :price 0)
        (JR/fset this :stats (JR/anew "INT" 1 3))
        (JR/fset this :images (JR/anew "Object" 1 0))
  this)

        
(defn jinit_4 [this p_id p_name p_description p_animation]
  (let [ l_id p_id l_name p_name l_description p_description l_animation p_animation]
    nil (jinitfields this)
            (JR/fset this :id l_id)
            (JR/fset this :name l_name)
            (JR/fset this :description l_description)
            (JR/fset this :animation l_animation))
  this)

(defn jnew_4 [p_id p_name p_description p_animation ]
  (let [o (JR/alloc 'GDCharacterSelector_Card)] (jinit_4 o p_id p_name p_description p_animation) o))



