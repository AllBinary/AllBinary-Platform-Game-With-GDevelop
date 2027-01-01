;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
(ns GDUpgradePicker)

(JR/register 'GDUpgradePicker nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDUpgradePicker/jnew_8 "" "" "" 0 0 false false false))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :cards nil)
  (JR/fdefault this :originalTitle nil)
  (JR/fdefault this :originalSubtitle nil)
  (JR/fdefault this :originalRerollText nil)
  (JR/fdefault this :originalCount 0)
  (JR/fdefault this :spacing 0)
  (JR/fdefault this :pause false)
  (JR/fdefault this :darken false)
  (JR/fdefault this :escape false)
  (JR/fdefault this :lastFrame 0)
  (JR/fdefault this :pickedFrame 0)
  (JR/fdefault this :rerollFrame 0)
  (JR/fdefault this :picked nil)
  (JR/fdefault this :focused 0)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :opened false)
  (JR/fdefault this :previousScale 0.0)
  (JR/fdefault this :title nil)
  (JR/fdefault this :subtitle nil)
  (JR/fdefault this :rerollText nil)
  (JR/fdefault this :rerolls 0)
    (JR/fset this :cards (JR/jvm-new java.util.ArrayList))
    (JR/fset this :lastFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :pickedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :rerollFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :picked "")
    (JR/fset this :bounds (JR/anew "INT" 1 0))
    (JR/fset this :previousScale 1.0)
  this)

    
(defn jinit_8 [this p_title p_subtitle p_rerollText p_rerolls p_spacing p_pause p_darken p_escape]
  (let [ l_title p_title l_subtitle p_subtitle l_rerollText p_rerollText l_rerolls p_rerolls l_spacing p_spacing l_pause p_pause l_darken p_darken l_escape p_escape]
    nil (jinitfields this)
        (JR/fset this :originalTitle l_title)
        (JR/fset this :originalSubtitle l_subtitle)
        (JR/fset this :originalRerollText l_rerollText)
        (JR/fset this :originalCount (max 0 l_rerolls))
        (JR/fset this :spacing (max 0 l_spacing))
        (JR/fset this :pause l_pause)
        (JR/fset this :darken l_darken)
        (JR/fset this :escape l_escape)
        (GDUpgradePicker/jm_reset_0 this))
  this)

(defn jnew_8 [p_title p_subtitle p_rerollText p_rerolls p_spacing p_pause p_darken p_escape ]
  (let [o (JR/alloc 'GDUpgradePicker)] (jinit_8 o p_title p_subtitle p_rerollText p_rerolls p_spacing p_pause p_darken p_escape) o))

    
(defn jm_reset_0 [this]
  (let []
        (GDUpgradePicker/jm_clear_0 this)
        (JR/fset this :title (JR/fget this :originalTitle))
        (JR/fset this :subtitle (JR/fget this :originalSubtitle))
        (JR/fset this :rerollText (JR/fget this :originalRerollText))
        (JR/fset this :rerolls (JR/fget this :originalCount))
        (JR/fset this :opened false)
        (JR/fset this :lastFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :pickedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :rerollFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :picked "")))

    
(defn jm_clear_0 [this]
  (let []
        (JR/invoke (JR/fget this :cards) :jm_clear_0)
        (JR/fset this :focused 0)
        (JR/fset this :bounds (JR/anew "INT" 1 0))))

    
(defn jm_add_7 [this p_id p_title p_description p_icon p_rarity p_badge p_stat]
  (let [ l_id p_id l_title p_title l_description p_description l_icon p_icon l_rarity p_rarity l_badge p_badge l_stat p_stat]
        (JR/invoke (JR/fget this :cards) :jm_add_1 (GDUpgradePicker_Card/jnew_7 l_id l_title l_description l_icon l_rarity l_badge l_stat))))
(JR/signature 'GDUpgradePicker :jm_add_7 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_add_7)

    
(defn jm_count_0 [this]
  (let []
        (JR/invoke (JR/fget this :cards) :jm_size_0)))

    
(defn jm_isOpen_0 [this]
  (let []
        (JR/fget this :opened)))

    
(defn jm_rerolled_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :rerollFrame) l_frame)))
(JR/signature 'GDUpgradePicker :jm_rerolled_1 "J" 'jm_rerolled_1)

    
(defn jm_wasPicked_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :pickedFrame) l_frame)))
(JR/signature 'GDUpgradePicker :jm_wasPicked_1 "J" 'jm_wasPicked_1)

    
(defn jm_picked_2 [this p_frame p_id]
  (let [ l_frame p_frame l_id p_id]
        (and (GDUpgradePicker/jm_wasPicked_1 this l_frame) (JR/sequals (JR/fget this :picked) l_id))))
(JR/signature 'GDUpgradePicker :jm_picked_2 "JLjava/lang/String;" 'jm_picked_2)

    
(defn jm_open_1 [this p_state]
  (let [ l_state p_state]
        (if (and (not (JR/fget this :opened)) (JR/fget this :pause))
            (do
            (JR/fset this :previousScale (JR/fget l_state :timeScale))
            (JR/fset l_state :timeScale 0.0)))
        (JR/fset this :opened true)
        (JR/fset this :lastFrame (JR/invoke l_state :jm_frameIndex_0))
        (JR/fset this :focused 0)))
(JR/signature 'GDUpgradePicker :jm_open_1 "Lorg/allbinary/game/canvas/GDInstructionState;" 'jm_open_1)

    
(defn jm_close_1 [this p_state]
  (let [ l_state p_state]
        (if (and (JR/fget this :opened) (JR/fget this :pause))
            (do
            (JR/fset l_state :timeScale (JR/fget this :previousScale))))
        (JR/fset this :opened false)))
(JR/signature 'GDUpgradePicker :jm_close_1 "Lorg/allbinary/game/canvas/GDInstructionState;" 'jm_close_1)

    
(defn jm_layout_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height l_count (volatile! nil) l_length (volatile! nil) l_gap (volatile! nil) l_cardWidth (volatile! nil) l_start (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_count (JR/invoke (JR/fget this :cards) :jm_size_0))
        (vreset! l_length (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 (unchecked-int (unchecked-add @l_count 1)))))))
        (if (and (and (== (JR/alen (JR/fget this :bounds)) @l_length) (== (JR/aget* (JR/fget this :bounds) 0) l_width)) (== (JR/aget* (JR/fget this :bounds) 1) l_height))
            (do
            (JR/jreturn)))
        (JR/fset this :bounds (JR/anew "INT" 1 @l_length))
        (JR/aset* (JR/fget this :bounds) 0 l_width)
        (JR/aset* (JR/fget this :bounds) 1 l_height)
        (vreset! l_gap (min (JR/fget this :spacing) (JR/idiv l_width (unchecked-int (unchecked-multiply 3 (unchecked-int (unchecked-add @l_count 1)))))))
        (vreset! l_cardWidth (JR/div (unchecked-int (unchecked-subtract l_width (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_count 1)) @l_gap)))) (max 1 @l_count)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_count) (do (JR/vinc l_i 1 :int false))
            (vreset! l_start (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 @l_i)))))
            (JR/aset* (JR/fget this :bounds) @l_start (unchecked-int (unchecked-add @l_gap (unchecked-int (unchecked-multiply @l_i (unchecked-int (unchecked-add @l_cardWidth @l_gap)))))))
            (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_start 1)) (JR/idiv l_height 5))
            (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_start 2)) @l_cardWidth)
            (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_start 3)) (JR/idiv (unchecked-int (unchecked-multiply l_height 3)) 5))))
        (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-subtract @l_length 4)) (JR/idiv l_width 3))
        (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-subtract @l_length 3)) (JR/idiv (unchecked-int (unchecked-multiply l_height 5)) 6))
        (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-subtract @l_length 2)) (JR/idiv l_width 3))
        (JR/aset* (JR/fget this :bounds) (unchecked-int (unchecked-subtract @l_length 1)) (JR/idiv l_height 8)))))
(JR/signature 'GDUpgradePicker :jm_layout_2 "II" 'jm_layout_2)

    
(defn jm_input_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer l_frame (volatile! nil) l_hit (volatile! nil) l_count (volatile! nil) l_selection (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_frame (JR/invoke l_state :jm_frameIndex_0))
        (if (or (or (or (not (JR/fget this :opened)) (== (JR/fget this :lastFrame) @l_frame)) (JR/invoke (JR/fget this :cards) :jm_isEmpty_0)) (not (JR/invoke l_layer :jm_isVisible_0)))
            (do
            (JR/jreturn)))
        (JR/fset this :lastFrame @l_frame)
        (GDUpgradePicker/jm_layout_2 this (JR/fget (JR/fget l_layer :gdObject) :width) (JR/fget (JR/fget l_layer :gdObject) :height))
        (vreset! l_hit (JR/invoke l_state :jm_titleHit_2 l_layer (JR/fget this :bounds)))
        (vreset! l_count (JR/invoke (JR/fget this :cards) :jm_size_0))
        (if (and (JR/fget this :escape) (JR/invoke l_state :jm_justPressed_1 "Escape"))
            (do
            (GDUpgradePicker/jm_close_1 this l_state)
            (JR/jreturn)))
        (vreset! l_selection @l_hit)
        (if (< @l_selection 0)
            (do
            (do (vreset! l_i 0)
                (JR/jfor true false (< @l_i (min 4 @l_count)) (do (JR/vinc l_i 1 :int false))
                (if (JR/invoke l_state :jm_justPressed_1 (str (JR/s "Num") (JR/s (unchecked-int (unchecked-add @l_i 1)))))
                    (do
                    (vreset! l_selection @l_i)
                    (JR/jbreak)))))))
        (if (and (> (JR/fget this :rerolls) 0) (or (== @l_hit @l_count) (and (< @l_selection 0) (JR/invoke l_state :jm_justPressed_1 "r"))))
            (do
            (JR/finc this :rerolls -1 :int false)
            (JR/fset this :rerollFrame @l_frame)
            (JR/jreturn)))
        (if (< @l_selection 0)
            (do
            (if (or (JR/invoke l_state :jm_justPressed_1 "Right") (JR/invoke l_state :jm_justPressed_1 "d"))
                (do
                (JR/fset this :focused (rem (unchecked-int (unchecked-add (JR/fget this :focused) 1)) @l_count)))
                (if (or (JR/invoke l_state :jm_justPressed_1 "Left") (JR/invoke l_state :jm_justPressed_1 "a"))
                (do
                (JR/fset this :focused (rem (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/fget this :focused) @l_count)) 1)) @l_count)))))
            (if (or (JR/invoke l_state :jm_justPressed_1 "Space") (JR/invoke l_state :jm_justPressed_1 "Return"))
                (do
                (vreset! l_selection (JR/fget this :focused))))))
        (if (and (>= @l_selection 0) (< @l_selection @l_count))
            (do
            (JR/fset this :picked (JR/fget (JR/invoke (JR/fget this :cards) :jm_get_1 @l_selection) :id))
            (JR/fset this :pickedFrame @l_frame)
            (GDUpgradePicker/jm_close_1 this l_state))))))
(JR/signature 'GDUpgradePicker :jm_input_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_input_2)

    
(defn jm_description_5 [p_graphics p_text p_center p_y p_width]
  (let [this nil l_graphics p_graphics l_text p_text l_center p_center l_y p_y l_width p_width l_font (volatile! nil) l_start (volatile! nil) l_end (volatile! nil) l_space (volatile! nil) l_row (volatile! nil)]
        (vreset! l_font (JR/invoke l_graphics :jm_getFont_0))
        (vreset! l_start 0)
        (do (vreset! l_row 0)
            (JR/jfor false false (and (< @l_row 3) (< @l_start (JR/slength l_text))) (do (JR/vinc l_row 1 :int false))
            (vreset! l_end (JR/slength l_text))
            (JR/jwhile false false (and (> @l_end (unchecked-int (unchecked-add @l_start 1))) (> (JR/invoke @l_font :jm_stringWidth_1 (JR/invoke l_text :jm_substring_2 @l_start @l_end)) l_width))
                (JR/vinc l_end -1 :int false))
            (if (< @l_end (JR/slength l_text))
                (do
                (vreset! l_space (JR/invoke l_text :jm_lastIndexOf_2 \space @l_end))
                (if (> @l_space @l_start)
                    (do
                    (vreset! l_end @l_space)))))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/invoke l_text :jm_substring_2 @l_start @l_end) l_center (unchecked-int (unchecked-add l_y (unchecked-int (unchecked-multiply @l_row (JR/invoke @l_font :jm_getHeight_0))))))
            (vreset! l_start @l_end)
            (JR/jwhile false false (and (< @l_start (JR/slength l_text)) (== (JR/c2i (JR/char-at l_text @l_start)) (JR/c2i \space)))
                (JR/vinc l_start 1 :int false))))))

    
(defn jm_paint_5 [this p_graphics p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_width p_width l_height p_height l_font (volatile! nil) l_color (volatile! nil) l_regular (volatile! nil) l_card (volatile! nil) l_offset (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_center (volatile! nil) l_i (volatile! nil) l_button (volatile! nil)](JR/method
        (if (or (or (not (JR/fget this :opened)) (<= l_width 0)) (<= l_height 0))
            (do
            (JR/jreturn)))
        (GDUpgradePicker/jm_layout_2 this l_width l_height)
        (vreset! l_font (JR/invoke l_graphics :jm_getFont_0))
        (vreset! l_color (JR/invoke l_graphics :jm_getColor_0))
        (try (do
            (if (JR/fget this :darken)
                (do
                (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics l_x l_y l_width l_height (unchecked-int 0x141a30))))
            (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") (max 12 (JR/idiv l_height 16))))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :title) (unchecked-int (unchecked-add l_x (JR/idiv l_width 2))) (unchecked-int (unchecked-add l_y (JR/idiv l_height 15))))
            (vreset! l_regular (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_PLAIN") (max 10 (JR/idiv l_height 30))))
            (JR/invoke l_graphics :jm_setFont_1 @l_regular)
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :subtitle) (unchecked-int (unchecked-add l_x (JR/idiv l_width 2))) (unchecked-int (unchecked-add l_y (JR/idiv l_height 7))))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :cards) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_card (JR/invoke (JR/fget this :cards) :jm_get_1 @l_i))
                (vreset! l_offset (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 @l_i)))))
                (vreset! l_left (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) @l_offset))))
                (vreset! l_top (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_offset 1))))))
                (vreset! l_w (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_offset 2))))
                (vreset! l_h (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_offset 3))))
                (vreset! l_center (unchecked-int (unchecked-add @l_left (JR/idiv @l_w 2))))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics @l_left @l_top @l_w @l_h (if (== @l_i (JR/fget this :focused)) (unchecked-int 0xffffff) (JR/invoke @l_card :jm_color_0)))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics (unchecked-int (unchecked-add @l_left 4)) (unchecked-int (unchecked-add @l_top 4)) (unchecked-int (unchecked-subtract @l_w 8)) (unchecked-int (unchecked-subtract @l_h 8)) (if (== @l_i (JR/fget this :focused)) (unchecked-int 0x394575) (unchecked-int 0x283253)))
                (JR/scall 'GDSettingsDialog :jm_text_5 l_graphics (str (JR/s (str (JR/s (unchecked-int (unchecked-add @l_i 1))) (JR/s "  "))) (JR/s (JR/fget @l_card :rarity))) (unchecked-int (unchecked-add @l_left 14)) (unchecked-int (unchecked-add @l_top (JR/idiv @l_h 10))) (JR/invoke @l_card :jm_color_0))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget @l_card :badge) @l_center (unchecked-int (unchecked-add @l_top (JR/idiv @l_h 4))))
                (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") (max 11 (min (JR/idiv @l_w 10) (JR/idiv @l_h 13)))))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget @l_card :title) @l_center (unchecked-int (unchecked-add @l_top (JR/idiv (unchecked-int (unchecked-multiply @l_h 2)) 5))))
                (JR/invoke l_graphics :jm_setFont_1 @l_regular)
                (GDUpgradePicker/jm_description_5 l_graphics (JR/fget @l_card :description) @l_center (unchecked-int (unchecked-add @l_top (JR/idiv (unchecked-int (unchecked-multiply @l_h 11)) 20))) (unchecked-int (unchecked-subtract @l_w 26)))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget @l_card :stat) @l_center (unchecked-int (unchecked-add @l_top (JR/idiv (unchecked-int (unchecked-multiply @l_h 7)) 8))))))
            (vreset! l_button (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :bounds)) 4)))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) @l_button))) (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_button 1))))) (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_button 2))) (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_button 3))) (if (> (JR/fget this :rerolls) 0) (unchecked-int 0x395d90) (unchecked-int 0x3e4353)))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (str (JR/s (str (JR/s (str (JR/s (JR/fget this :rerollText)) (JR/s " ("))) (JR/s (JR/fget this :rerolls)))) (JR/s ")")) (unchecked-int (unchecked-add l_x (JR/idiv l_width 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_button 1))))) (JR/idiv (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_button 3))) 2)))))
            (finally
            (JR/invoke l_graphics :jm_setFont_1 @l_font)
            (JR/invoke l_graphics :jm_setColor_1 @l_color))))))
(JR/signature 'GDUpgradePicker :jm_paint_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_paint_5)


(ns GDUpgradePicker_Card)

(JR/register 'GDUpgradePicker_Card nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :id nil)
  (JR/fdefault this :title nil)
  (JR/fdefault this :description nil)
  (JR/fdefault this :icon nil)
  (JR/fdefault this :rarity nil)
  (JR/fdefault this :badge nil)
  (JR/fdefault this :stat nil)
  this)

        
(defn jinit_7 [this p_id p_title p_description p_icon p_rarity p_badge p_stat]
  (let [ l_id p_id l_title p_title l_description p_description l_icon p_icon l_rarity p_rarity l_badge p_badge l_stat p_stat]
    nil (jinitfields this)
            (JR/fset this :id l_id)
            (JR/fset this :title l_title)
            (JR/fset this :description l_description)
            (JR/fset this :icon l_icon)
            (JR/fset this :rarity l_rarity)
            (JR/fset this :badge l_badge)
            (JR/fset this :stat l_stat))
  this)

(defn jnew_7 [p_id p_title p_description p_icon p_rarity p_badge p_stat ]
  (let [o (JR/alloc 'GDUpgradePicker_Card)] (jinit_7 o p_id p_title p_description p_icon p_rarity p_badge p_stat) o))

        
(defn jm_color_0 [this]
  (let [](JR/method
            (if (JR/invoke "Legendary" :jm_equalsIgnoreCase_1 (JR/fget this :rarity))
                (do
                (JR/jreturn (unchecked-int 0xffbd42))))
            (if (JR/invoke "Epic" :jm_equalsIgnoreCase_1 (JR/fget this :rarity))
                (do
                (JR/jreturn (unchecked-int 0xc48aff))))
            (if (JR/invoke "Rare" :jm_equalsIgnoreCase_1 (JR/fget this :rarity))
                (do
                (JR/jreturn (unchecked-int 0x61c9ff))))
            (unchecked-int 0x7be3b2))))



