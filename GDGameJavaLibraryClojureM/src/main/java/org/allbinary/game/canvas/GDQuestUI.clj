;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Shared state of the objective, inventory and pause panels in a scene. 
(ns GDQuestUI)

(JR/register 'GDQuestUI nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :items nil)
  (JR/fdefault this :enabled false)
    (JR/fset this :items (JR/jvm-new java.util.LinkedHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDQuestUI)] (jinit_0 o) o))

    
(defn jm_panel_5 [this p_type p_title p_inventory p_w p_h]
  (let [ l_type p_type l_title p_title l_inventory p_inventory l_w p_w l_h p_h]
        (JR/fset this :enabled true)
        (GDQuestUI_Panel/jnew_6 this l_type l_title l_inventory l_w l_h)))
(JR/signature 'GDQuestUI :jm_panel_5 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II" 'jm_panel_5)

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :items) :jm_clear_0)
        (JR/fset this :enabled false)))

    
(defn jm_quantity_4 [this p_data p_inventory p_id p_count]
  (let [ l_data p_data l_inventory p_inventory l_id p_id l_count p_count l_total (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :items) :jm_containsKey_1 l_id))
            (do
            (JR/invoke (JR/fget this :items) :jm_put_2 l_id (GDQuestUI_Item/jnew_2 l_id false))))
        (vreset! l_total (max 0 l_count))
        (JR/fset (JR/invoke (JR/fget this :items) :jm_get_1 l_id) :count @l_total)
        (JR/invoke (JR/fget l_data :variables) :jm_set_3 (JR/fget l_data :scene) (str (JR/s (str (JR/s (str (JR/s (str (JR/s "Inventories.") (JR/s l_inventory))) (JR/s "."))) (JR/s l_id))) (JR/s ".Count")) @l_total)))
(JR/signature 'GDQuestUI :jm_quantity_4 "Lorg/allbinary/game/canvas/GDInstruction;Ljava/lang/String;Ljava/lang/String;I" 'jm_quantity_4)

    
(defn jm_process_2 [this p_data p_instruction]
  (let [ l_data p_data l_instruction p_instruction l_id (volatile! nil) l_current (volatile! nil) l_item (volatile! nil) l_accepted (volatile! nil) l_operation (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (if (JR/sequals "InventoryUI::DefineItem" l_instruction)
            (do
            (JR/invoke (JR/fget this :items) :jm_put_2 (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 1)) (GDQuestUI_Item/jnew_2 (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 2)) (JR/sequals "Consumable" (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 5)))))
            (JR/jreturn true)))
        (if (JR/sequals "Inventories::SetItemCount" l_instruction)
            (do
            (GDQuestUI/jm_quantity_4 this l_data (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 3)) (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 4)) (JR/d2i (JR/invoke l_data :jm_n_1 2)))
            (JR/jreturn true)))
        (if (or (JR/sequals "InventoryUI::AddItems" l_instruction) (JR/sequals "Inventories::RemoveItem" l_instruction))
            (do
            (vreset! l_id (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 2)))
            (vreset! l_current (if (JR/invoke (JR/fget this :items) :jm_containsKey_1 @l_id) (JR/fget (JR/invoke (JR/fget this :items) :jm_get_1 @l_id) :count) 0))
            (GDQuestUI/jm_quantity_4 this l_data (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 1)) @l_id (unchecked-int (unchecked-add @l_current (if (JR/invoke l_instruction :jm_endsWith_1 "RemoveItem") (unchecked-int (unchecked-negate (JR/c2i 1))) (JR/d2i (JR/invoke l_data :jm_n_1 3))))))
            (JR/jreturn true)))
        (if (JR/sequals "Inventories::SetIsItemEquipped" l_instruction)
            (do
            (vreset! l_item (JR/invoke (JR/fget this :items) :jm_get_1 (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 2))))
            (if (nil? @l_item)
                (do
                (JR/jreturn false)))
            (JR/fset @l_item :equipped (JR/invoke "yes" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 3)))
            (JR/jreturn true)))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 0) (JR/fget l_data :selection))
        (vreset! l_accepted false)
        (vreset! l_operation (JR/invoke l_instruction :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke l_instruction :jm_lastIndexOf_1 "::") 2))))
        (let [jfe_N103937 (JR/invoke (JR/fget l_data :selection) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N103937 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N103937 :jm_next_0))
            (if (not (JR/eq (JR/fget @l_layer :questPanel) (GDQuestUI_Panel/jstatic_EMPTY)))
                (do
                (vreset! l_accepted (or @l_accepted (JR/invoke (JR/fget @l_layer :questPanel) :jm_process_3 l_data @l_layer @l_operation)))))))
        @l_accepted)))
(JR/signature 'GDQuestUI :jm_process_2 "Lorg/allbinary/game/canvas/GDInstruction;Ljava/lang/String;" 'jm_process_2)


(ns GDQuestUI_Task)

(JR/register 'GDQuestUI_Task nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :title nil)
  (JR/fdefault this :target 0)
  (JR/fdefault this :reward 0)
  (JR/fdefault this :progress 0)
  (JR/fdefault this :claimed false)
  this)

        
(defn jinit_3 [this p_title p_target p_reward]
  (let [ l_title p_title l_target p_target l_reward p_reward]
    nil (jinitfields this)
            (JR/fset this :title l_title)
            (JR/fset this :target (max 1 l_target))
            (JR/fset this :reward l_reward))
  this)

(defn jnew_3 [p_title p_target p_reward ]
  (let [o (JR/alloc 'GDQuestUI_Task)] (jinit_3 o p_title p_target p_reward) o))


(ns GDQuestUI_Item)

(JR/register 'GDQuestUI_Item nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :consumable false)
  (JR/fdefault this :count 0)
  (JR/fdefault this :equipped false)
  this)

        
(defn jinit_2 [this p_name p_consumable]
  (let [ l_name p_name l_consumable p_consumable]
    nil (jinitfields this)
            (JR/fset this :name l_name)
            (JR/fset this :consumable l_consumable))
  this)

(defn jnew_2 [p_name p_consumable ]
  (let [o (JR/alloc 'GDQuestUI_Item)] (jinit_2 o p_name p_consumable) o))


(ns GDQuestUI_Panel)

(JR/register 'GDQuestUI_Panel nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
        (reset! jsv_EMPTY (GDQuestUI_Panel/jnew_6 (GDQuestUI/jnew_0) "" "" "" 0 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :ui nil)
  (JR/fdefault this :type nil)
  (JR/fdefault this :title nil)
  (JR/fdefault this :inventory nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :tasks nil)
  (JR/fdefault this :opened false)
  (JR/fdefault this :interactive false)
  (JR/fdefault this :closed 0)
  (JR/fdefault this :used 0)
  (JR/fdefault this :claimed 0)
  (JR/fdefault this :sampled 0)
  (JR/fdefault this :banner nil)
  (JR/fdefault this :until 0)
  (JR/fdefault this :previousScale 0.0)
  (JR/fdefault this :markerX 0)
  (JR/fdefault this :markerY 0)
  (JR/fdefault this :pointing false)
        (JR/fset this :tasks (JR/jvm-new java.util.LinkedHashMap))
        (JR/fset this :interactive true)
        (JR/fset this :closed (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :used (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :claimed (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :sampled (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :banner "")
        (JR/fset this :previousScale 1.0)
  this)

        
(defn jinit_6 [this p_ui p_type p_title p_inventory p_width p_height]
  (let [ l_ui p_ui l_type p_type l_title p_title l_inventory p_inventory l_width p_width l_height p_height]
    nil (jinitfields this)
            (JR/fset this :ui l_ui)
            (JR/fset this :type l_type)
            (JR/fset this :title l_title)
            (JR/fset this :inventory l_inventory)
            (JR/fset this :width l_width)
            (JR/fset this :height l_height))
  this)

(defn jnew_6 [p_ui p_type p_title p_inventory p_width p_height ]
  (let [o (JR/alloc 'GDQuestUI_Panel)] (jinit_6 o p_ui p_type p_title p_inventory p_width p_height) o))

        
(defn jm_show_2 [this p_state p_open]
  (let [ l_state p_state l_open p_open](JR/method
            (if (= (JR/fget this :opened) l_open)
                (do
                (JR/jreturn)))
            (if (JR/sequals "PauseDialog" (JR/fget this :type))
                (do
                (if l_open
                    (do
                    (JR/fset this :previousScale (JR/fget l_state :timeScale))))
                (JR/fset l_state :timeScale (if l_open 0 (JR/fget this :previousScale)))))
            (JR/fset this :opened l_open)
            (if (not l_open)
                (do
                (JR/fset this :closed (JR/invoke l_state :jm_frameIndex_0)))))))
(JR/signature 'GDQuestUI_Panel :jm_show_2 "Lorg/allbinary/game/canvas/GDInstructionState;Z" 'jm_show_2)

        
(defn jm_input_2 [this p_data p_layer]
  (let [ l_data p_data l_layer p_layer l_state (volatile! nil) l_frame (volatile! nil) l_slot (volatile! nil) l_item (volatile! nil) l_bar (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_w (volatile! nil) l_ (volatile! nil) l_key (volatile! nil) l_row (volatile! nil) l_ (volatile! nil) l_task (volatile! nil)](JR/method
            (vreset! l_state (JR/fget l_data :state))
            (vreset! l_frame (JR/invoke @l_state :jm_frameIndex_0))
            (if (== @l_frame (JR/fget this :sampled))
                (do
                (JR/jreturn)))
            (JR/fset this :sampled @l_frame)
            (if (and (and (JR/fget this :opened) (JR/invoke @l_state :jm_justPressed_1 "Escape")) (not (JR/sequals "PauseDialog" (JR/fget this :type))))
                (do
                (GDQuestUI_Panel/jm_show_2 this @l_state false)))
            (if (and (not (JR/fget this :opened)) (not (JR/sequals "InventoryBar" (JR/fget this :type))))
                (do
                (JR/jreturn)))
            (if (JR/sequals "MissionsDialog" (JR/fget this :type))
                (do
                (vreset! l_row 0)
                (let [jfe_N96797 (JR/invoke (JR/fget this :tasks) :jm_values_0) jfi_N96797 (volatile! 0)]
                    (JR/jfor false false (< @jfi_N96797 (JR/alen jfe_N96797)) (vswap! jfi_N96797 inc) (vreset! l_task (JR/aget* jfe_N96797 @jfi_N96797))
                    (if (and (and (not (JR/fget @l_task :claimed)) (>= (JR/fget @l_task :progress) (JR/fget @l_task :target))) (== (JR/invoke @l_state :jm_titleHit_2 l_layer (JR/afrom "INT" 1 [(JR/fget this :width) (JR/fget this :height) 12 (unchecked-int (unchecked-add 54 (unchecked-int (unchecked-multiply @l_row 44)))) (unchecked-int (unchecked-subtract (JR/fget this :width) 24)) 40])) 0))
                        (do
                        (JR/fset this :claimed @l_frame)
                        (JR/fset @l_task :claimed true)
                        (JR/invoke (JR/fget l_data :variables) :jm_set_3 (JR/fget l_layer :gdObject) "ClaimedAmount" (JR/fget @l_task :reward))))
                    (JR/vinc l_row 1 :int false))))
                (if (JR/sequals "PauseDialog" (JR/fget this :type))
                (do
                (if (== (JR/invoke @l_state :jm_titleHit_2 l_layer (JR/afrom "INT" 1 [(JR/fget this :width) (JR/fget this :height) 0 50 (JR/fget this :width) (unchecked-int (unchecked-subtract (JR/fget this :height) 50))])) 0)
                    (do
                    (GDQuestUI_Panel/jm_show_2 this @l_state false))))
                (if (JR/fget this :interactive)
                (do
                (vreset! l_slot 0)
                (let [jfe_N95820 (JR/invoke (JR/invoke (JR/fget (JR/fget this :ui) :items) :jm_keySet_0) :jm_iterator_0)]
                    (JR/jwhile true true (JR/invoke jfe_N95820 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N95820 :jm_next_0))
                    (vreset! l_item (JR/invoke (JR/fget (JR/fget this :ui) :items) :jm_get_1 @l_key))
                    (if (< (JR/fget @l_item :count) 1)
                        (do
                        (JR/jcontinue)))
                    (vreset! l_bar (JR/sequals "InventoryBar" (JR/fget this :type)))
                    (vreset! l_x (if @l_bar (unchecked-int (unchecked-multiply @l_slot 84)) 12))
                    (vreset! l_y (if @l_bar 8 (unchecked-int (unchecked-add 54 (unchecked-int (unchecked-multiply @l_slot 44))))))
                    (vreset! l_w (if @l_bar 80 (unchecked-int (unchecked-subtract (JR/fget this :width) 24))))
                    (if (and (JR/fget @l_item :consumable) (or (JR/invoke @l_state :jm_justPressed_1 (str (JR/s "Num") (JR/s (unchecked-int (unchecked-add @l_slot 1))))) (== (JR/invoke @l_state :jm_titleHit_2 l_layer (JR/afrom "INT" 1 [(JR/fget this :width) (JR/fget this :height) @l_x @l_y @l_w (if @l_bar 88 40)])) 0)))
                        (do
                        (JR/invoke (JR/fget this :ui) :jm_quantity_4 l_data (JR/fget this :inventory) @l_key (- (JR/fget @l_item :count) 1))
                        (JR/fset this :used @l_frame)
                        (JR/jbreak)))
                    (JR/vinc l_slot 1 :int false))))))))))
(JR/signature 'GDQuestUI_Panel :jm_input_2 "Lorg/allbinary/game/canvas/GDInstruction;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_input_2)

        
(defn jm_process_3 [this p_data p_layer p_op]
  (let [ l_data p_data l_layer p_layer l_op p_op l_state (volatile! nil) l_mission (volatile! nil) l_task (volatile! nil) l_targets (volatile! nil)](JR/method
            (vreset! l_state (JR/fget l_data :state))
            (GDQuestUI_Panel/jm_input_2 this l_data l_layer)
            (let [jswitch l_op]
                (cond
                (or (JR/case-eq jswitch "IsOpen")) (do
                    (JR/jreturn (JR/fget this :opened)))
                (or (JR/case-eq jswitch "WasClosed")) (do
                    (JR/jreturn (== (JR/fget this :closed) (JR/invoke @l_state :jm_frameIndex_0))))
                (or (JR/case-eq jswitch "WasItemUsed")) (do
                    (JR/jreturn (== (JR/fget this :used) (JR/invoke @l_state :jm_frameIndex_0))))
                (or (JR/case-eq jswitch "WasRewardClaimed")) (do
                    (JR/jreturn (== (JR/fget this :claimed) (JR/invoke @l_state :jm_frameIndex_0))))
                (or (JR/case-eq jswitch "Toggle")) (do
                    (GDQuestUI_Panel/jm_show_2 this @l_state (not (JR/fget this :opened)))
                    nil)
                (or (JR/case-eq jswitch "Open")) (do
                    (GDQuestUI_Panel/jm_show_2 this @l_state true)
                    nil)
                (or (JR/case-eq jswitch "Close")) (do
                    (GDQuestUI_Panel/jm_show_2 this @l_state false)
                    nil)
                (or (JR/case-eq jswitch "SetInteractive")) (do
                    (JR/fset this :interactive (JR/invoke "yes" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 1)))
                    nil)
                (or (JR/case-eq jswitch "StartMission")) (do
                    (JR/fset this :banner (str (JR/s (str (JR/s (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 1))) (JR/s "  -  "))) (JR/s (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 2)))))
                    (JR/fset this :until (unchecked-add (java.lang.System/currentTimeMillis) 4000))
                    nil)
                (or (JR/case-eq jswitch "CompleteMission")) (do
                    (JR/fset this :banner "Mission complete!")
                    (JR/fset this :until (unchecked-add (java.lang.System/currentTimeMillis) 4000))
                    nil)
                (or (JR/case-eq jswitch "AddMission") (JR/case-eq jswitch "AddObjective")) (do
                    (vreset! l_mission (JR/sequals l_op "AddMission"))
                    (JR/invoke (JR/fget this :tasks) :jm_put_2 (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 1)) (GDQuestUI_Task/jnew_3 (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 2)) (JR/d2i (JR/invoke l_data :jm_n_1 (if @l_mission 4 3))) (if @l_mission (JR/d2i (JR/invoke l_data :jm_n_1 5)) 0)))
                    nil)
                (or (JR/case-eq jswitch "AddObjectiveProgress") (JR/case-eq jswitch "CompleteObjective") (JR/case-eq jswitch "SetMissionProgress") (JR/case-eq jswitch "AddMissionProgress")) (do
                    (vreset! l_task (JR/invoke (JR/fget this :tasks) :jm_get_1 (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 1))))
                    (if (nil? @l_task)
                        (do
                        (JR/jreturn false)))
                    (if (JR/sequals l_op "CompleteObjective")
                        (do
                        (JR/fset @l_task :progress (JR/fget @l_task :target)))
                        (if (JR/sequals l_op "SetMissionProgress")
                        (do
                        (JR/fset @l_task :progress (JR/d2i (JR/invoke l_data :jm_n_1 2))))
                        (do
                        (JR/fset @l_task :progress (JR/add (JR/fget @l_task :progress) (JR/d2i (JR/invoke l_data :jm_n_1 2)))))))
                    nil)
                (or (JR/case-eq jswitch "PointToObject")) (do
                    (vreset! l_targets (JR/jvm-new java.util.ArrayList))
                    (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 2) @l_targets)
                    (JR/fset this :pointing (not (JR/invoke @l_targets :jm_isEmpty_0)))
                    (if (JR/fget this :pointing)
                        (do
                        (JR/fset this :markerX (JR/invoke (JR/fget (JR/invoke @l_targets :jm_get_1 0) :gdObject) :jm_CenterX_0))
                        (JR/fset this :markerY (unchecked-int (unchecked-subtract (JR/invoke (JR/fget (JR/invoke @l_targets :jm_get_1 0) :gdObject) :jm_Y_0) 16)))))
                    nil)
                (or (JR/case-eq jswitch "ClearTarget")) (do
                    (JR/fset this :pointing false)
                    nil)
                :else (do
                    (JR/jreturn false))))
            true)))
(JR/signature 'GDQuestUI_Panel :jm_process_3 "Lorg/allbinary/game/canvas/GDInstruction;Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_process_3)

        
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_oldFont (volatile! nil) l_oldColor (volatile! nil) l_row (volatile! nil) l_progress (volatile! nil) l_done (volatile! nil) l_claim (volatile! nil) l_ (volatile! nil) l_task (volatile! nil) l_slot (volatile! nil) l_bar (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_w (volatile! nil) l_ (volatile! nil) l_item (volatile! nil)](JR/method
            (if (and (JR/invoke (JR/fget this :type) :jm_endsWith_1 "Dialog") (not (JR/fget this :opened)))
                (do
                (JR/jreturn)))
            (vreset! l_oldFont (JR/invoke l_graphics :jm_getFont_0))
            (vreset! l_oldColor (JR/invoke l_graphics :jm_getColor_0))
            (try (do
                (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 16))
                (if (JR/sequals (JR/fget this :type) "ObjectiveMarker")
                    (do
                    (if (JR/fget this :pointing)
                        (do
                        (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics "V" (JR/fget this :markerX) (JR/fget this :markerY))))
                    (JR/jreturn)))
                (if (JR/sequals (JR/fget this :type) "MissionBanner")
                    (do
                    (if (< (java.lang.System/currentTimeMillis) (JR/fget this :until))
                        (do
                        (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics l_x l_y (JR/fget this :width) 46 (unchecked-int 0x263e5b))
                        (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :banner) (unchecked-int (unchecked-add l_x (JR/idiv (JR/fget this :width) 2))) (unchecked-int (unchecked-add l_y 23)))))
                    (JR/jreturn)))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics l_x l_y (JR/fget this :width) (JR/fget this :height) (unchecked-int 0x162840))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :title) (unchecked-int (unchecked-add l_x (JR/idiv (JR/fget this :width) 2))) (unchecked-int (unchecked-add l_y 18)))
                (if (JR/sequals (JR/fget this :type) "PauseDialog")
                    (do
                    (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics "Resume" (unchecked-int (unchecked-add l_x (JR/idiv (JR/fget this :width) 2))) (unchecked-int (unchecked-add l_y (JR/idiv (JR/fget this :height) 2)))))
                    (if (JR/invoke (JR/fget this :type) :jm_startsWith_1 "Inventory")
                    (do
                    (vreset! l_slot 0)
                    (let [jfe_N100862 (JR/invoke (JR/fget (JR/fget this :ui) :items) :jm_values_0) jfi_N100862 (volatile! 0)]
                        (JR/jfor false true (< @jfi_N100862 (JR/alen jfe_N100862)) (vswap! jfi_N100862 inc) (vreset! l_item (JR/aget* jfe_N100862 @jfi_N100862))
                        (if (< (JR/fget @l_item :count) 1)
                            (do
                            (JR/jcontinue)))
                        (vreset! l_bar (JR/sequals (JR/fget this :type) "InventoryBar"))
                        (vreset! l_left (if @l_bar (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (unchecked-int (unchecked-multiply @l_slot 84)))) 2)) (unchecked-int (unchecked-add l_x 12))))
                        (vreset! l_top (if @l_bar (unchecked-int (unchecked-add l_y 10)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y 54)) (unchecked-int (unchecked-multiply @l_slot 44))))))
                        (vreset! l_w (if @l_bar 80 (unchecked-int (unchecked-subtract (JR/fget this :width) 24))))
                        (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics @l_left @l_top @l_w (if @l_bar 86 40) (if (JR/fget @l_item :equipped) (unchecked-int 0x236e72) (unchecked-int 0x34516c)))
                        (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget @l_item :name) (unchecked-int (unchecked-add @l_left (JR/idiv @l_w 2))) (unchecked-int (unchecked-add @l_top (if @l_bar 26 20))))
                        (if @l_bar
                            (do
                            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (str (JR/s "x") (JR/s (JR/fget @l_item :count))) (unchecked-int (unchecked-add @l_left (JR/idiv @l_w 2))) (unchecked-int (unchecked-add @l_top 60)))))
                        (JR/vinc l_slot 1 :int false))))
                    (do
                    (vreset! l_row 0)
                    (let [jfe_N100244 (JR/invoke (JR/fget this :tasks) :jm_values_0) jfi_N100244 (volatile! 0)]
                        (JR/jfor false false (< @jfi_N100244 (JR/alen jfe_N100244)) (vswap! jfi_N100244 inc) (vreset! l_task (JR/aget* jfe_N100244 @jfi_N100244))
                        (vreset! l_progress (str (JR/s (str (JR/s (min (JR/fget @l_task :progress) (JR/fget @l_task :target))) (JR/s " / "))) (JR/s (JR/fget @l_task :target))))
                        (vreset! l_done (>= (JR/fget @l_task :progress) (JR/fget @l_task :target)))
                        (vreset! l_claim (and (and (not (JR/fget @l_task :claimed)) @l_done) (> (JR/fget @l_task :reward) 0)))
                        (JR/scall 'GDSettingsDialog :jm_text_5 l_graphics (str (JR/s (str (JR/s (JR/fget @l_task :title)) (JR/s "   "))) (JR/s (if @l_claim (str (JR/s "Claim ") (JR/s (JR/fget @l_task :reward))) @l_progress))) (unchecked-int (unchecked-add l_x 15)) (unchecked-int (unchecked-add l_y (if (JR/fget this :opened) (unchecked-int (unchecked-add 74 (unchecked-int (unchecked-multiply 44 @l_row)))) (unchecked-int (unchecked-add 45 (unchecked-int (unchecked-multiply 25 @l_row))))))) (if @l_done (unchecked-int 0x8ce6aa) (unchecked-int 0xe4edf4)))
                        (JR/vinc l_row 1 :int false)))))))
                (finally
                (JR/invoke l_graphics :jm_setFont_1 @l_oldFont)
                (JR/invoke l_graphics :jm_setColor_1 @l_oldColor))))))
(JR/signature 'GDQuestUI_Panel :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



