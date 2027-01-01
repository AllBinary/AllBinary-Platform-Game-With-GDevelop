;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Original dialog bounds and labels, shared settings by storage name. 
(ns GDSettingsDialog)

(JR/register 'GDSettingsDialog nil '[])

(def jsv_EMPTY (atom nil))
(def jsv_SLIDER (atom 0))
(def jsv_TOGGLE (atom 0))
(def jsv_CHOICE (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))
(defn jstatic_SLIDER [] (JR/ensure-init jclinit-state jclinit) @jsv_SLIDER)
(defn jstatic_set_SLIDER [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SLIDER v))
(defn jstatic_TOGGLE [] (JR/ensure-init jclinit-state jclinit) @jsv_TOGGLE)
(defn jstatic_set_TOGGLE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_TOGGLE v))
(defn jstatic_CHOICE [] (JR/ensure-init jclinit-state jclinit) @jsv_CHOICE)
(defn jstatic_set_CHOICE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_CHOICE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDSettingsDialog/jnew_9 false false false false "" "" "" (JR/anew "INT" 1 0) (JR/anew "String" 1 0)))
    (reset! jsv_SLIDER 0)
    (reset! jsv_TOGGLE 1)
    (reset! jsv_CHOICE 2)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :pause false)
  (JR/fdefault this :freeze false)
  (JR/fdefault this :save false)
  (JR/fdefault this :closeOnEscape false)
  (JR/fdefault this :title nil)
  (JR/fdefault this :storage nil)
  (JR/fdefault this :resetLabel nil)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :buttons nil)
  (JR/fdefault this :rows nil)
  (JR/fdefault this :categories nil)
  (JR/fdefault this :page 0)
  (JR/fdefault this :selection 0)
  (JR/fdefault this :first 0)
  (JR/fdefault this :previousScale 0.0)
  (JR/fdefault this :lastInput 0)
  (JR/fdefault this :changed 0)
  (JR/fdefault this :moved 0)
  (JR/fdefault this :closed 0)
  (JR/fdefault this :clicked nil)
    (JR/fset this :rows (JR/jvm-new java.util.ArrayList))
    (JR/fset this :categories (JR/jvm-new java.util.ArrayList))
    (JR/fset this :previousScale 1.0)
    (JR/fset this :lastInput (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :changed (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :moved (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :closed (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :clicked "")
  this)

    
(defn jinit_9 [this p_pause p_freeze p_save p_closeOnEscape p_title p_storage p_resetLabel p_bounds p_buttons]
  (let [ l_pause p_pause l_freeze p_freeze l_save p_save l_closeOnEscape p_closeOnEscape l_title p_title l_storage p_storage l_resetLabel p_resetLabel l_bounds p_bounds l_buttons p_buttons]
    nil (jinitfields this)
        (JR/fset this :pause l_pause)
        (JR/fset this :freeze l_freeze)
        (JR/fset this :save l_save)
        (JR/fset this :closeOnEscape l_closeOnEscape)
        (JR/fset this :title l_title)
        (JR/fset this :storage l_storage)
        (JR/fset this :resetLabel l_resetLabel)
        (JR/fset this :bounds l_bounds)
        (JR/fset this :buttons l_buttons))
  this)

(defn jnew_9 [p_pause p_freeze p_save p_closeOnEscape p_title p_storage p_resetLabel p_bounds p_buttons ]
  (let [o (JR/alloc 'GDSettingsDialog)] (jinit_9 o p_pause p_freeze p_save p_closeOnEscape p_title p_storage p_resetLabel p_bounds p_buttons) o))

    
(defn jm_add_4 [this p_state p_item p_caption p_category]
  (let [ l_state p_state l_item p_item l_caption p_caption l_category p_category l_ (volatile! nil) l_row (volatile! nil) l_shared (volatile! nil)](JR/method
        (let [jfe_N96570 (JR/invoke (JR/fget this :rows) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N96570 :jm_hasNext_0) (vreset! l_row (JR/invoke jfe_N96570 :jm_next_0))
            (if (JR/invoke (JR/fget (JR/fget @l_row :item) :id) :jm_equals_1 (JR/fget l_item :id))
                (do
                (JR/jreturn)))))
        (vreset! l_shared (JR/invoke (JR/fget l_state :dialogs) :jm_register_3 l_state this l_item))
        (JR/invoke (JR/fget this :rows) :jm_add_1 (GDSettingsDialog_Row/jnew_3 @l_shared l_caption l_category))
        (if (not (JR/invoke (JR/fget this :categories) :jm_contains_1 l_category))
            (do
            (JR/invoke (JR/fget this :categories) :jm_add_1 l_category))))))
(JR/signature 'GDSettingsDialog :jm_add_4 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDSettingsDialog$Item;Ljava/lang/String;Ljava/lang/String;" 'jm_add_4)

    
(defn jm_slider_9 [this p_state p_id p_label p_low p_high p_initial p_step p_suffix p_group]
  (let [ l_state p_state l_id p_id l_label p_label l_low p_low l_high p_high l_initial p_initial l_step p_step l_suffix p_suffix l_group p_group]
        (GDSettingsDialog/jm_add_4 this l_state (GDSettingsDialog_Item/jnew_8 (GDSettingsDialog/jstatic_SLIDER) l_id l_low l_high l_step l_initial (JR/anew "String" 1 0) l_suffix) l_label l_group)))
(JR/signature 'GDSettingsDialog :jm_slider_9 "Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;Ljava/lang/String;DDDDLjava/lang/String;Ljava/lang/String;" 'jm_slider_9)

    
(defn jm_toggle_5 [this p_state p_id p_label p_on p_group]
  (let [ l_state p_state l_id p_id l_label p_label l_on p_on l_group p_group]
        (GDSettingsDialog/jm_add_4 this l_state (GDSettingsDialog_Item/jnew_8 (GDSettingsDialog/jstatic_TOGGLE) l_id 0 1 1 (if l_on 1 0) (JR/anew "String" 1 0) "") l_label l_group)))
(JR/signature 'GDSettingsDialog :jm_toggle_5 "Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;" 'jm_toggle_5)

    
(defn jm_choice_6 [this p_state p_id p_label p_values p_initial p_group]
  (let [ l_state p_state l_id p_id l_label p_label l_values p_values l_initial p_initial l_group p_group l_options (volatile! nil)]
        (vreset! l_options (JR/invoke l_values :jm_split_1 ","))
        (GDSettingsDialog/jm_add_4 this l_state (GDSettingsDialog_Item/jnew_8 (GDSettingsDialog/jstatic_CHOICE) l_id 0 (unchecked-int (unchecked-subtract (JR/alen @l_options) 1)) 1 l_initial @l_options "") l_label l_group)))
(JR/signature 'GDSettingsDialog :jm_choice_6 "Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;" 'jm_choice_6)

    
(defn jm_describe_2 [this p_id p_text]
  (let [ l_id p_id l_text p_text l_ (volatile! nil) l_row (volatile! nil)]
        (let [jfe_N98079 (JR/invoke (JR/fget this :rows) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N98079 :jm_hasNext_0) (vreset! l_row (JR/invoke jfe_N98079 :jm_next_0))
            (if (JR/invoke (JR/fget (JR/fget @l_row :item) :id) :jm_equals_1 l_id)
                (do
                (JR/fset @l_row :description l_text)))))))
(JR/signature 'GDSettingsDialog :jm_describe_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_describe_2)

    
(defn jm_reset_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :rows) :jm_clear_0)
        (JR/invoke (JR/fget this :categories) :jm_clear_0)
        (JR/fset this :lastInput (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :closed (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :moved (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :changed (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :clicked "")
        (JR/invoke l_layer :jm_setVisible_1 false)))
(JR/signature 'GDSettingsDialog :jm_reset_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_reset_1)

    
(defn jm_open_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer]
        (if (and (not (JR/invoke l_layer :jm_isVisible_0)) (JR/fget this :freeze))
            (do
            (JR/fset this :previousScale (JR/fget l_state :timeScale))
            (JR/fset l_state :timeScale 0.0)))
        (if (not (JR/fget this :pause))
            (do
            (JR/fset (JR/fget l_state :dialogs) :active (JR/fget this :storage))))
        (JR/fset this :page 0)
        (JR/fset this :selection 0)
        (JR/fset this :first 0)
        (JR/fset this :lastInput (JR/invoke l_state :jm_frameIndex_0))
        (JR/fset this :closed (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :clicked "")
        (JR/invoke l_layer :jm_setVisible_1 true)))
(JR/signature 'GDSettingsDialog :jm_open_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_open_2)

    
(defn jm_close_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer]
        (if (JR/fget this :freeze)
            (do
            (JR/fset l_state :timeScale (JR/fget this :previousScale))))
        (JR/fset this :closed (JR/invoke l_state :jm_frameIndex_0))
        (JR/invoke l_layer :jm_setVisible_1 false)))
(JR/signature 'GDSettingsDialog :jm_close_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_close_2)

    
(defn jm_page_0 [this]
  (let []
        (JR/fget this :page)))

    
(defn jm_rowCount_0 [this]
  (let []
        (JR/invoke (JR/fget this :rows) :jm_size_0)))

    
(defn jm_wasClosed_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :closed) l_frame)))
(JR/signature 'GDSettingsDialog :jm_wasClosed_1 "J" 'jm_wasClosed_1)

    
(defn jm_moved_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :moved) l_frame)))
(JR/signature 'GDSettingsDialog :jm_moved_1 "J" 'jm_moved_1)

    
(defn jm_changed_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :changed) l_frame)))
(JR/signature 'GDSettingsDialog :jm_changed_1 "J" 'jm_changed_1)

    
(defn jm_clicked_1 [this p_name]
  (let [ l_name p_name]
        (and (not (JR/invoke l_name :jm_isEmpty_0)) (JR/invoke (JR/fget this :clicked) :jm_equalsIgnoreCase_1 l_name))))
(JR/signature 'GDSettingsDialog :jm_clicked_1 "Ljava/lang/String;" 'jm_clicked_1)

    
(defn jm_count_0 [this]
  (let [ l_count (volatile! nil) l_category (volatile! nil) l_ (volatile! nil) l_row (volatile! nil)](JR/method
        (if (JR/fget this :pause)
            (do
            (JR/jreturn (JR/alen (JR/fget this :buttons)))))
        (if (JR/invoke (JR/fget this :categories) :jm_isEmpty_0)
            (do
            (JR/jreturn 0)))
        (vreset! l_count 0)
        (vreset! l_category (JR/invoke (JR/fget this :categories) :jm_get_1 (JR/fget this :page)))
        (let [jfe_N99801 (JR/invoke (JR/fget this :rows) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N99801 :jm_hasNext_0) (vreset! l_row (JR/invoke jfe_N99801 :jm_next_0))
            (if (JR/invoke (JR/fget @l_row :category) :jm_equals_1 @l_category)
                (do
                (JR/vinc l_count 1 :int false)))))
        @l_count)))

    
(defn jm_row_1 [this p_index]
  (let [ l_index p_index l_category (volatile! nil) l_current (volatile! nil) l_ (volatile! nil) l_row (volatile! nil)](JR/method
        (vreset! l_category (JR/invoke (JR/fget this :categories) :jm_get_1 (JR/fget this :page)))
        (vreset! l_current 0)
        (let [jfe_N100048 (JR/invoke (JR/fget this :rows) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N100048 :jm_hasNext_0) (vreset! l_row (JR/invoke jfe_N100048 :jm_next_0))
            (if (and (JR/invoke (JR/fget @l_row :category) :jm_equals_1 @l_category) (== (JR/vinc l_current 1 :int true) l_index))
                (do
                (JR/jreturn @l_row)))))
        (JR/jthrow (JR/jvm-new java.lang.IndexOutOfBoundsException (str (JR/s "Settings row ") (JR/s l_index)))))))
(JR/signature 'GDSettingsDialog :jm_row_1 "I" 'jm_row_1)

    
(defn jm_capacity_0 [this]
  (let [](JR/method
        (if (JR/fget this :pause)
            (do
            (JR/jreturn (JR/alen (JR/fget this :buttons)))))
        (max 1 (JR/idiv (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 22) (JR/aget* (JR/fget this :bounds) 2))) (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 6) (JR/aget* (JR/fget this :bounds) 2))))))))

    
(defn jm_top_1 [this p_index]
  (let [ l_index p_index]
        (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 4) (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract l_index (JR/fget this :first))) (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 6) (JR/aget* (JR/fget this :bounds) 2)))))))))
(JR/signature 'GDSettingsDialog :jm_top_1 "I" 'jm_top_1)

    
(defn jm_contains_4 [p_bounds p_offset p_x p_y]
  (let [this nil l_bounds p_bounds l_offset p_offset l_x p_x l_y p_y]
        (and (and (and (>= l_x (JR/aget* l_bounds l_offset)) (>= l_y (JR/aget* l_bounds (unchecked-int (unchecked-add l_offset 1))))) (< l_x (unchecked-int (unchecked-add (JR/aget* l_bounds l_offset) (JR/aget* l_bounds (unchecked-int (unchecked-add l_offset 2))))))) (< l_y (unchecked-int (unchecked-add (JR/aget* l_bounds (unchecked-int (unchecked-add l_offset 1))) (JR/aget* l_bounds (unchecked-int (unchecked-add l_offset 3)))))))))

    
(defn jm_adjust_3 [this p_state p_item p_desired]
  (let [ l_state p_state l_item p_item l_desired p_desired l_previous (volatile! nil)]
        (vreset! l_previous (JR/fget l_item :value))
        (JR/invoke l_item :jm_assign_1 l_desired)
        (if (not (== @l_previous (JR/fget l_item :value)))
            (do
            (JR/fset this :changed (JR/invoke l_state :jm_frameIndex_0))
            (JR/invoke (JR/fget l_state :dialogs) :jm_write_3 l_state this l_item)))))
(JR/signature 'GDSettingsDialog :jm_adjust_3 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDSettingsDialog$Item;D" 'jm_adjust_3)

    
(defn jm_select_2 [this p_state p_index]
  (let [ l_state p_state l_index p_index]
        (if (not (== (JR/fget this :selection) l_index))
            (do
            (JR/fset this :moved (JR/invoke l_state :jm_frameIndex_0))))
        (JR/fset this :selection l_index)
        (JR/fset this :first (max 0 (min (JR/fget this :first) l_index)))
        (if (>= l_index (unchecked-int (unchecked-add (JR/fget this :first) (GDSettingsDialog/jm_capacity_0 this))))
            (do
            (JR/fset this :first (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract l_index (GDSettingsDialog/jm_capacity_0 this))) 1)))))))
(JR/signature 'GDSettingsDialog :jm_select_2 "Lorg/allbinary/game/canvas/GDInstructionState;I" 'jm_select_2)

    
(defn jm_input_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer l_frame (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_ (volatile! nil) l_row (volatile! nil) l_requested (volatile! nil) l_count (volatile! nil) l_left (volatile! nil) l_width (volatile! nil) l_hit (volatile! nil) l_i (volatile! nil) l_confirm (volatile! nil) l_previous (volatile! nil) l_next (volatile! nil) l_item (volatile! nil) l_sliderLeft (volatile! nil) l_fraction (volatile! nil) l_step (volatile! nil) l_size (volatile! nil)](JR/method
        (vreset! l_frame (JR/invoke l_state :jm_frameIndex_0))
        (if (== (JR/fget this :lastInput) @l_frame)
            (do
            (JR/jreturn)))
        (JR/fset this :lastInput @l_frame)
        (JR/fset this :clicked "")
        (if (not (JR/invoke l_layer :jm_isVisible_0))
            (do
            (JR/jreturn)))
        (vreset! l_px (JR/invoke l_state :jm_dialogCoordinate_2 l_layer true))
        (vreset! l_py (JR/invoke l_state :jm_dialogCoordinate_2 l_layer false))
        (if (or (and (JR/fget this :closeOnEscape) (JR/invoke l_state :jm_justPressed_1 "Escape")) (and (not (JR/fget this :pause)) (GDSettingsDialog/jm_contains_4 (JR/fget this :bounds) 11 @l_px @l_py)))
            (do
            (GDSettingsDialog/jm_close_2 this l_state l_layer)
            (JR/jreturn)))
        (if (not (JR/fget this :pause))
            (do
            (if (GDSettingsDialog/jm_contains_4 (JR/fget this :bounds) 15 @l_px @l_py)
                (do
                (let [jfe_N102199 (JR/invoke (JR/fget this :rows) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N102199 :jm_hasNext_0) (vreset! l_row (JR/invoke jfe_N102199 :jm_next_0))
                    (GDSettingsDialog/jm_adjust_3 this l_state (JR/fget @l_row :item) (JR/fget (JR/fget @l_row :item) :initial))))
                (JR/jreturn)))
            (if (and (and (and (> (JR/invoke (JR/fget this :categories) :jm_size_0) 1) (>= @l_py (JR/aget* (JR/fget this :bounds) 8))) (< @l_py (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 8) (JR/aget* (JR/fget this :bounds) 10))))) (>= @l_px (JR/aget* (JR/fget this :bounds) 7)))
                (do
                (vreset! l_requested (JR/idiv (unchecked-int (unchecked-subtract @l_px (JR/aget* (JR/fget this :bounds) 7))) (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 9) (JR/aget* (JR/fget this :bounds) 2)))))
                (if (and (< @l_requested (JR/invoke (JR/fget this :categories) :jm_size_0)) (not (== @l_requested (JR/fget this :page))))
                    (do
                    (JR/fset this :page @l_requested)
                    (JR/fset this :first 0)
                    (JR/fset this :selection 0)
                    (JR/fset this :moved @l_frame)))
                (JR/jreturn)))))
        (vreset! l_count (GDSettingsDialog/jm_count_0 this))
        (if (== @l_count 0)
            (do
            (JR/jreturn)))
        (if (or (JR/invoke l_state :jm_justPressed_1 "Up") (JR/invoke l_state :jm_justPressed_1 "w"))
            (do
            (GDSettingsDialog/jm_select_2 this l_state (rem (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/fget this :selection) @l_count)) 1)) @l_count))))
        (if (or (JR/invoke l_state :jm_justPressed_1 "Down") (JR/invoke l_state :jm_justPressed_1 "s"))
            (do
            (GDSettingsDialog/jm_select_2 this l_state (rem (unchecked-int (unchecked-add (JR/fget this :selection) 1)) @l_count))))
        (vreset! l_left (JR/aget* (JR/fget this :bounds) 3))
        (vreset! l_width (JR/aget* (JR/fget this :bounds) 5))
        (vreset! l_hit false)
        (if (and (>= @l_px @l_left) (< @l_px (unchecked-int (unchecked-add @l_left @l_width))))
            (do
            (do (vreset! l_i (JR/fget this :first))
                (JR/jfor true false (< @l_i (min @l_count (unchecked-int (unchecked-add (JR/fget this :first) (GDSettingsDialog/jm_capacity_0 this))))) (do (JR/vinc l_i 1 :int false))
                (if (and (>= @l_py (GDSettingsDialog/jm_top_1 this @l_i)) (< @l_py (unchecked-int (unchecked-add (GDSettingsDialog/jm_top_1 this @l_i) (JR/aget* (JR/fget this :bounds) 6)))))
                    (do
                    (GDSettingsDialog/jm_select_2 this l_state @l_i)
                    (vreset! l_hit true)
                    (JR/jbreak)))))))
        (vreset! l_confirm (or (JR/invoke l_state :jm_justPressed_1 "Return") (JR/invoke l_state :jm_justPressed_1 "Space")))
        (if (JR/fget this :pause)
            (do
            (if (or @l_hit @l_confirm)
                (do
                (JR/fset this :clicked (JR/aget* (JR/fget this :buttons) (JR/fget this :selection)))
                (GDSettingsDialog/jm_close_2 this l_state l_layer)))
            (JR/jreturn)))
        (vreset! l_previous (or (JR/invoke l_state :jm_justPressed_1 "Left") (JR/invoke l_state :jm_justPressed_1 "a")))
        (vreset! l_next (or (JR/invoke l_state :jm_justPressed_1 "Right") (JR/invoke l_state :jm_justPressed_1 "d")))
        (if (and (and (and (not @l_hit) (not @l_previous)) (not @l_next)) (not @l_confirm))
            (do
            (JR/jreturn)))
        (vreset! l_item (JR/fget (GDSettingsDialog/jm_row_1 this (JR/fget this :selection)) :item))
        (if (JR/eq (JR/fget @l_item :kind) (GDSettingsDialog/jstatic_TOGGLE))
            (do
            (GDSettingsDialog/jm_adjust_3 this l_state @l_item (if (>= (JR/fget @l_item :value) 0.5) 0 1)))
            (if (JR/eq (JR/fget @l_item :kind) (GDSettingsDialog/jstatic_CHOICE))
            (do
            (vreset! l_step (if (or @l_previous (and @l_hit (< @l_px (unchecked-int (unchecked-add @l_left (JR/idiv (unchecked-int (unchecked-multiply @l_width 3)) 5)))))) (unchecked-int (unchecked-negate (JR/c2i 1))) 1))
            (vreset! l_size (JR/alen (JR/fget @l_item :choices)))
            (if (> @l_size 0)
                (do
                (GDSettingsDialog/jm_adjust_3 this l_state @l_item (rem (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/i32 (JR/fget @l_item :value)) @l_size)) @l_step)) @l_size)))))
            (if @l_hit
            (do
            (vreset! l_sliderLeft (unchecked-int (unchecked-add @l_left (JR/idiv @l_width 2))))
            (vreset! l_fraction (/ (double (double (JR/c2i (unchecked-int (unchecked-subtract @l_px @l_sliderLeft))))) (double (JR/c2i (max 1 (unchecked-int (unchecked-subtract (JR/idiv @l_width 2) 100)))))))
            (GDSettingsDialog/jm_adjust_3 this l_state @l_item (JR/add (JR/fget @l_item :low) (* (- (JR/fget @l_item :high) (JR/fget @l_item :low)) (max 0 (min 1 @l_fraction))))))
            (if (not @l_confirm)
            (do
            (GDSettingsDialog/jm_adjust_3 this l_state @l_item (JR/add (JR/fget @l_item :value) (if @l_previous (- (JR/fget @l_item :step)) (JR/fget @l_item :step))))))))))))
(JR/signature 'GDSettingsDialog :jm_input_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_input_2)

    
(defn jm_box_6 [p_g p_left p_top p_w p_h p_color]
  (let [this nil l_g p_g l_left p_left l_top p_top l_w p_w l_h p_h l_color p_color](JR/method
        (if (or (<= l_w 0) (<= l_h 0))
            (do
            (JR/jreturn)))
        (JR/invoke l_g :jm_setColor_1 (bit-or (unchecked-int 0xff000000) l_color))
        (if (or (< l_w 12) (< l_h 12))
            (do
            (JR/invoke l_g :jm_fillRect_4 l_left l_top l_w l_h)
            (JR/jreturn)))
        (JR/invoke l_g :jm_fillRect_4 l_left (unchecked-int (unchecked-add l_top 4)) l_w (unchecked-int (unchecked-subtract l_h 8)))
        (JR/invoke l_g :jm_fillRect_4 (unchecked-int (unchecked-add l_left 1)) (unchecked-int (unchecked-add l_top 2)) (unchecked-int (unchecked-subtract l_w 2)) 2)
        (JR/invoke l_g :jm_fillRect_4 (unchecked-int (unchecked-add l_left 1)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_top l_h)) 4)) (unchecked-int (unchecked-subtract l_w 2)) 2)
        (JR/invoke l_g :jm_fillRect_4 (unchecked-int (unchecked-add l_left 2)) (unchecked-int (unchecked-add l_top 1)) (unchecked-int (unchecked-subtract l_w 4)) 1)
        (JR/invoke l_g :jm_fillRect_4 (unchecked-int (unchecked-add l_left 2)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_top l_h)) 2)) (unchecked-int (unchecked-subtract l_w 4)) 1)
        (JR/invoke l_g :jm_fillRect_4 (unchecked-int (unchecked-add l_left 4)) l_top (unchecked-int (unchecked-subtract l_w 8)) 1)
        (JR/invoke l_g :jm_fillRect_4 (unchecked-int (unchecked-add l_left 4)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_top l_h)) 1)) (unchecked-int (unchecked-subtract l_w 8)) 1))))

    
(defn jm_text_5 [p_g p_label p_left p_middle p_color]
  (let [this nil l_g p_g l_label p_label l_left p_left l_middle p_middle l_color p_color]
        (JR/invoke l_g :jm_setColor_1 (bit-or (unchecked-int 0xff000000) l_color))
        (JR/invoke l_g :jm_drawString_4 l_label l_left (unchecked-int (unchecked-subtract l_middle (JR/idiv (JR/invoke (JR/invoke l_g :jm_getFont_0) :jm_getHeight_0) 2))) (bit-or (JR/sget 'Graphics "TOP") (JR/sget 'Graphics "LEFT")))))

    
(defn jm_center_4 [p_g p_label p_x p_middle]
  (let [this nil l_g p_g l_label p_label l_x p_x l_middle p_middle]
        (GDSettingsDialog/jm_text_5 l_g l_label (unchecked-int (unchecked-subtract l_x (JR/idiv (JR/invoke (JR/invoke l_g :jm_getFont_0) :jm_stringWidth_1 l_label) 2))) l_middle (unchecked-int 0xffffff))))

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_original (volatile! nil) l_color (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_accent (volatile! nil) l_left (volatile! nil) l_i (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_top (volatile! nil) l_middle (volatile! nil) l_row (volatile! nil) l_item (volatile! nil) l_track (volatile! nil) l_range (volatile! nil) l_fill (volatile! nil)]
        (vreset! l_original (JR/invoke l_graphics :jm_getFont_0))
        (vreset! l_color (JR/invoke l_graphics :jm_getColor_0))
        (vreset! l_width (JR/aget* (JR/fget this :bounds) 0))
        (vreset! l_height (JR/aget* (JR/fget this :bounds) 1))
        (vreset! l_accent (if (JR/fget this :pause) (unchecked-int 0x9959ba) (unchecked-int 0x316eaf)))
        (try (do
            (GDSettingsDialog/jm_box_6 l_graphics (unchecked-int (unchecked-add l_x 16)) (unchecked-int (unchecked-add l_y 16)) (unchecked-int (unchecked-subtract @l_width 32)) (unchecked-int (unchecked-subtract @l_height 32)) (unchecked-int 0x172640))
            (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 30))
            (GDSettingsDialog/jm_center_4 l_graphics (JR/fget this :title) (unchecked-int (unchecked-add l_x (JR/idiv @l_width 2))) (unchecked-int (unchecked-add l_y 58)))
            (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 22))
            (if (not (JR/fget this :pause))
                (do
                (GDSettingsDialog/jm_box_6 l_graphics (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 11))) (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 12))) (JR/aget* (JR/fget this :bounds) 13) (JR/aget* (JR/fget this :bounds) 14) (unchecked-int 0x953a64))
                (GDSettingsDialog/jm_center_4 l_graphics "X" (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 11))) (JR/idiv (JR/aget* (JR/fget this :bounds) 13) 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 12))) (JR/idiv (JR/aget* (JR/fget this :bounds) 14) 2))))
                (if (> (JR/invoke (JR/fget this :categories) :jm_size_0) 1)
                    (do
                    (do (vreset! l_i 0)
                        (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :categories) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                        (vreset! l_left (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 7))) (unchecked-int (unchecked-multiply @l_i (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 9) (JR/aget* (JR/fget this :bounds) 2))))))))
                        (GDSettingsDialog/jm_box_6 l_graphics @l_left (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 8))) (JR/aget* (JR/fget this :bounds) 9) (JR/aget* (JR/fget this :bounds) 10) (if (== @l_i (JR/fget this :page)) @l_accent (unchecked-int 0x324763)))
                        (GDSettingsDialog/jm_center_4 l_graphics (JR/invoke (JR/fget this :categories) :jm_get_1 @l_i) (unchecked-int (unchecked-add @l_left (JR/idiv (JR/aget* (JR/fget this :bounds) 9) 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 8))) (JR/idiv (JR/aget* (JR/fget this :bounds) 10) 2))))))))
                (GDSettingsDialog/jm_box_6 l_graphics (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 15))) (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 16))) (JR/aget* (JR/fget this :bounds) 17) (JR/aget* (JR/fget this :bounds) 18) (unchecked-int 0x804666))
                (GDSettingsDialog/jm_center_4 l_graphics (JR/fget this :resetLabel) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 15))) (JR/idiv (JR/aget* (JR/fget this :bounds) 17) 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 16))) (JR/idiv (JR/aget* (JR/fget this :bounds) 18) 2))))
                (if (and (and (> (GDSettingsDialog/jm_count_0 this) 0) (not (JR/invoke (JR/fget (GDSettingsDialog/jm_row_1 this (JR/fget this :selection)) :description) :jm_isEmpty_0))) (> @l_width 700))
                    (do
                    (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_PLAIN") 18))
                    (GDSettingsDialog/jm_text_5 l_graphics (JR/fget (GDSettingsDialog/jm_row_1 this (JR/fget this :selection)) :description) (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 15))) (JR/aget* (JR/fget this :bounds) 17))) 14)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 16))) (JR/idiv (JR/aget* (JR/fget this :bounds) 18) 2))) (unchecked-int 0xbbcde4))
                    (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 22))))))
            (vreset! l_left (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 3))))
            (vreset! l_w (JR/aget* (JR/fget this :bounds) 5))
            (vreset! l_h (JR/aget* (JR/fget this :bounds) 6))
            (do (vreset! l_i (JR/fget this :first))
                (JR/jfor false false (< @l_i (min (GDSettingsDialog/jm_count_0 this) (unchecked-int (unchecked-add (JR/fget this :first) (GDSettingsDialog/jm_capacity_0 this))))) (do (JR/vinc l_i 1 :int false))
                (vreset! l_top (unchecked-int (unchecked-add l_y (GDSettingsDialog/jm_top_1 this @l_i))))
                (vreset! l_middle (unchecked-int (unchecked-add @l_top (JR/idiv @l_h 2))))
                (GDSettingsDialog/jm_box_6 l_graphics @l_left @l_top @l_w @l_h (if (== @l_i (JR/fget this :selection)) @l_accent (unchecked-int 0x2a415e)))
                (if (JR/fget this :pause)
                    (do
                    (GDSettingsDialog/jm_center_4 l_graphics (JR/aget* (JR/fget this :buttons) @l_i) (unchecked-int (unchecked-add @l_left (JR/idiv @l_w 2))) @l_middle))
                    (do
                    (vreset! l_row (GDSettingsDialog/jm_row_1 this @l_i))
                    (vreset! l_item (JR/fget @l_row :item))
                    (GDSettingsDialog/jm_text_5 l_graphics (JR/fget @l_row :caption) (unchecked-int (unchecked-add @l_left 16)) @l_middle (unchecked-int 0xffffff))
                    (if (JR/eq (JR/fget @l_item :kind) (GDSettingsDialog/jstatic_SLIDER))
                        (do
                        (vreset! l_track (unchecked-int (unchecked-add @l_left (JR/idiv @l_w 2))))
                        (vreset! l_range (unchecked-int (unchecked-subtract (JR/idiv @l_w 2) 100)))
                        (vreset! l_fill (JR/i32 (java.lang.Math/round (double (JR/div (* @l_range (- (JR/fget @l_item :value) (JR/fget @l_item :low))) (max 0.000001 (- (JR/fget @l_item :high) (JR/fget @l_item :low))))))))
                        (GDSettingsDialog/jm_box_6 l_graphics @l_track (unchecked-int (unchecked-subtract @l_middle 4)) @l_range 8 (unchecked-int 0x101c2b))
                        (if (> @l_fill 0)
                            (do
                            (GDSettingsDialog/jm_box_6 l_graphics @l_track (unchecked-int (unchecked-subtract @l_middle 4)) @l_fill 8 (unchecked-int 0x88d9ed))))
                        (JR/invoke l_graphics :jm_setColor_1 (unchecked-int 0xffffffff))
                        (JR/invoke l_graphics :jm_fillArc_6 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_track @l_fill)) 8)) (unchecked-int (unchecked-subtract @l_middle 8)) 16 16 0 360)
                        (GDSettingsDialog/jm_center_4 l_graphics (JR/invoke @l_item :jm_label_0) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left @l_w)) 51)) @l_middle))
                        (if (JR/eq (JR/fget @l_item :kind) (GDSettingsDialog/jstatic_TOGGLE))
                        (do
                        (GDSettingsDialog/jm_box_6 l_graphics (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left @l_w)) 108)) (unchecked-int (unchecked-add @l_top 14)) 90 (unchecked-int (unchecked-subtract @l_h 28)) (if (>= (JR/fget @l_item :value) 0.5) (unchecked-int 0x267958) (unchecked-int 0x536079)))
                        (GDSettingsDialog/jm_center_4 l_graphics (JR/invoke @l_item :jm_label_0) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left @l_w)) 63)) @l_middle))
                        (do
                        (GDSettingsDialog/jm_center_4 l_graphics (str (JR/s (str (JR/s "<  ") (JR/s (JR/invoke @l_item :jm_label_0)))) (JR/s "  >")) (unchecked-int (unchecked-add @l_left (JR/idiv (unchecked-int (unchecked-multiply 3 @l_w)) 4))) @l_middle)))))))))
            (finally
            (JR/invoke l_graphics :jm_setFont_1 @l_original)
            (JR/invoke l_graphics :jm_setColor_1 @l_color)))))
(JR/signature 'GDSettingsDialog :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)


(ns GDSettingsDialog_Values)

(JR/register 'GDSettingsDialog_Values nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :settings nil)
  (JR/fdefault this :active nil)
  (JR/fdefault this :client nil)
        (JR/fset this :settings (JR/jvm-new java.util.HashMap))
        (JR/fset this :active "")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSettingsDialog_Values)] (jinit_0 o) o))

        
(defn jm_bind_1 [this p_client]
  (let [ l_client p_client]
            (JR/fset this :client l_client)))
(JR/signature 'GDSettingsDialog_Values :jm_bind_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_bind_1)

        
(defn jm_clear_0 [this]
  (let []
            (JR/invoke (JR/fget this :settings) :jm_clear_0)
            (JR/fset this :active "")))

        
(defn jm_register_3 [this p_state p_dialog p_item]
  (let [ l_state p_state l_dialog p_dialog l_item p_item l_key (volatile! nil) l_record (volatile! nil) l_entry (volatile! nil) l_number (volatile! nil)](JR/method
            (JR/fset this :active (JR/fget l_dialog :storage))
            (vreset! l_key (str (JR/s (str (JR/s (JR/fget this :active)) (JR/s "/"))) (JR/s (JR/fget l_item :id))))
            (if (JR/invoke (JR/fget this :settings) :jm_containsKey_1 @l_key)
                (do
                (JR/jreturn (JR/invoke (JR/fget this :settings) :jm_get_1 @l_key))))
            (if (and (JR/fget l_dialog :save) (not (JR/invoke (JR/fget this :active) :jm_isEmpty_0)))
                (do
                (vreset! l_record (JR/invoke l_state :jm_load_3 (JR/fget this :active) (JR/fget this :client) true))
                (if (JR/invoke @l_record :jm_has_1 (JR/fget l_item :id))
                    (do
                    (vreset! l_entry (JR/invoke @l_record :jm_get_1 (JR/fget l_item :id)))
                    (vreset! l_number (if (JR/instance-of @l_entry 'JSONObject) (JR/invoke @l_entry :jm_get_1 "value") @l_entry))
                    (JR/invoke l_item :jm_assign_1 (java.lang.Double/parseDouble (JR/to-string-of @l_number)))))))
            (JR/invoke (JR/fget this :settings) :jm_put_2 @l_key l_item)
            l_item)))
(JR/signature 'GDSettingsDialog_Values :jm_register_3 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDSettingsDialog;Lorg/allbinary/game/canvas/GDSettingsDialog$Item;" 'jm_register_3)

        
(defn jm_write_3 [this p_state p_dialog p_item]
  (let [ l_state p_state l_dialog p_dialog l_item p_item]
            (JR/fset this :active (JR/fget l_dialog :storage))
            (if (and (JR/fget l_dialog :save) (not (JR/invoke (JR/fget this :active) :jm_isEmpty_0)))
                (do
                (JR/invoke l_state :jm_storeValue_5 (JR/fget this :active) (JR/invoke l_state :jm_load_3 (JR/fget this :active) (JR/fget this :client) false) (JR/fget l_item :id) (JR/fget l_item :value) (JR/fget this :client))))))
(JR/signature 'GDSettingsDialog_Values :jm_write_3 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDSettingsDialog;Lorg/allbinary/game/canvas/GDSettingsDialog$Item;" 'jm_write_3)

        
(defn jm_number_1 [this p_id]
  (let [ l_id p_id l_key (volatile! nil)]
            (vreset! l_key (str (JR/s (str (JR/s (JR/fget this :active)) (JR/s "/"))) (JR/s l_id)))
            (if (JR/invoke (JR/fget this :settings) :jm_containsKey_1 @l_key) (JR/fget (JR/invoke (JR/fget this :settings) :jm_get_1 @l_key) :value) 0)))
(JR/signature 'GDSettingsDialog_Values :jm_number_1 "Ljava/lang/String;" 'jm_number_1)

        
(defn jm_label_1 [this p_id]
  (let [ l_id p_id l_key (volatile! nil)]
            (vreset! l_key (str (JR/s (str (JR/s (JR/fget this :active)) (JR/s "/"))) (JR/s l_id)))
            (if (JR/invoke (JR/fget this :settings) :jm_containsKey_1 @l_key) (JR/invoke (JR/invoke (JR/fget this :settings) :jm_get_1 @l_key) :jm_label_0) "")))
(JR/signature 'GDSettingsDialog_Values :jm_label_1 "Ljava/lang/String;" 'jm_label_1)


(ns GDSettingsDialog_Item)

(JR/register 'GDSettingsDialog_Item nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :kind 0)
  (JR/fdefault this :id nil)
  (JR/fdefault this :low 0.0)
  (JR/fdefault this :high 0.0)
  (JR/fdefault this :step 0.0)
  (JR/fdefault this :initial 0.0)
  (JR/fdefault this :choices nil)
  (JR/fdefault this :suffix nil)
  (JR/fdefault this :value 0.0)
  this)

        
(defn jinit_8 [this p_kind p_id p_low p_high p_step p_initial p_choices p_suffix]
  (let [ l_kind p_kind l_id p_id l_low p_low l_high p_high l_step p_step l_initial p_initial l_choices p_choices l_suffix p_suffix]
    nil (jinitfields this)
            (JR/fset this :kind l_kind)
            (JR/fset this :id l_id)
            (JR/fset this :low l_low)
            (JR/fset this :high (max l_low l_high))
            (JR/fset this :step (if (> l_step 0.0) l_step 1))
            (JR/fset this :initial l_initial)
            (JR/fset this :choices l_choices)
            (JR/fset this :suffix l_suffix)
            (GDSettingsDialog_Item/jm_assign_1 this l_initial))
  this)

(defn jnew_8 [p_kind p_id p_low p_high p_step p_initial p_choices p_suffix ]
  (let [o (JR/alloc 'GDSettingsDialog_Item)] (jinit_8 o p_kind p_id p_low p_high p_step p_initial p_choices p_suffix) o))

        
(defn jm_assign_1 [this p_requested]
  (let [ l_requested p_requested l_snapped (volatile! nil)]
            (vreset! l_snapped (JR/add (JR/fget this :low) (* (java.lang.Math/round (double (/ (double (- l_requested (JR/fget this :low))) (JR/fget this :step)))) (JR/fget this :step))))
            (JR/fset this :value (max (JR/fget this :low) (min (JR/fget this :high) (/ (double (java.lang.Math/round (double (* @l_snapped 1000000.0)))) 1000000.0))))))
(JR/signature 'GDSettingsDialog_Item :jm_assign_1 "D" 'jm_assign_1)

        
(defn jm_label_0 [this]
  (let [](JR/method
            (if (== (JR/fget this :kind) (GDSettingsDialog/jstatic_TOGGLE))
                (do
                (JR/jreturn (if (>= (JR/fget this :value) 0.5) "On" "Off"))))
            (if (and (== (JR/fget this :kind) (GDSettingsDialog/jstatic_CHOICE)) (> (JR/alen (JR/fget this :choices)) 0))
                (do
                (JR/jreturn (JR/invoke (JR/aget* (JR/fget this :choices) (JR/d2i (JR/fget this :value))) :jm_trim_0))))
            (str (JR/s (if (== (JR/fget this :value) (double (JR/c2i (JR/d2l (JR/fget this :value))))) (JR/s (JR/d2l (JR/fget this :value))) (JR/s (JR/fget this :value)))) (JR/s (JR/fget this :suffix))))))


(ns GDSettingsDialog_Row)

(JR/register 'GDSettingsDialog_Row nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :item nil)
  (JR/fdefault this :caption nil)
  (JR/fdefault this :category nil)
  (JR/fdefault this :description nil)
        (JR/fset this :description "")
  this)

        
(defn jinit_3 [this p_item p_caption p_category]
  (let [ l_item p_item l_caption p_caption l_category p_category]
    nil (jinitfields this)
            (JR/fset this :item l_item)
            (JR/fset this :caption l_caption)
            (JR/fset this :category l_category))
  this)

(defn jnew_3 [p_item p_caption p_category ]
  (let [o (JR/alloc 'GDSettingsDialog_Row)] (jinit_3 o p_item p_caption p_category) o))



