# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/LinkedHashMap :as LinkedHashMap)
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Math :as Math)
(defn- GDSettingsDialog/jm_text [& args] (JR/call jfile "./GDSettingsDialog" "jm_text" args))
(defn- GDSettingsDialog/jm_box [& args] (JR/call jfile "./GDSettingsDialog" "jm_box" args))
(defn- GDSettingsDialog/jm_center [& args] (JR/call jfile "./GDSettingsDialog" "jm_center" args))

# Shared state of the objective, inventory and pause panels in a scene. 
# Java class GDQuestUI
(var jproto nil)
(var jnew_0 nil)
(var jm_panel nil)
(var jm_reset nil)
(var jm_quantity nil)
(var jm_process_2 nil)
(JR/aliasClass (curenv) "GDQuestUI/")
(var Task/jproto nil)
(var Task/jnew_3 nil)
(var Item/jproto nil)
(var Item/jnew_2 nil)
(var Panel/jproto nil)
(var Panel/jstatic_EMPTY nil)
(var Panel/jsetstatic_EMPTY nil)
(var Panel/jnew_6 nil)
(var Panel/jm_show nil)
(var Panel/jm_input nil)
(var Panel/jm_process_3 nil)
(var Panel/jm_paint nil)

# Java member class Task
(def- jenv_Task (make-env (curenv)))
(each jform '[
# Java class Task
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_title _target _reward]
    (var this (JR/constructorTable @{:jclass "Task" :jname "org.allbinary.game.canvas.Task" :f_title nil :f_target 0 :f_reward 0 :f_progress 0 :f_claimed false} jproto))
        
        
        
        
        
            (set (this :f_title) _title)
            (set (this :f_target) (max 1 _target))
            (set (this :f_reward) _reward)
    this))

(set jproto @{:java-type "Task" :java-interfaces [] })

] (eval jform jenv_Task))
(JR/mergeClass (curenv) jenv_Task "Task/")

# Java member class Item
(def- jenv_Item (make-env (curenv)))
(each jform '[
# Java class Item
(var jproto nil)
(var jnew_2 nil)

        
(set jnew_2 (fn jnew_2 [_name _consumable]
    (var this (JR/constructorTable @{:jclass "Item" :jname "org.allbinary.game.canvas.Item" :f_name nil :f_consumable false :f_count 0 :f_equipped false} jproto))
        
        
        
        
            (set (this :f_name) _name)
            (set (this :f_consumable) _consumable)
    this))

(set jproto @{:java-type "Item" :java-interfaces [] })

] (eval jform jenv_Item))
(JR/mergeClass (curenv) jenv_Item "Item/")

# Java member class Panel
(def- jenv_Panel (make-env (curenv)))
(each jform '[
# Java class Panel
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_6 nil)
(var jm_show nil)
(var jm_input nil)
(var jm_process_3 nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_6 (GDQuestUI/jnew_0) "" "" "" 0 0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

        
(set jnew_6 (fn jnew_6 [_ui _type _title _inventory _width _height]
    (var this (JR/constructorTable @{:jclass "Panel" :jname "org.allbinary.game.canvas.Panel" :f_ui nil :f_type nil :f_title nil :f_inventory nil :f_width 0 :f_height 0 :f_tasks nil :f_opened false :f_interactive false :f_closed 0 :f_used 0 :f_claimed 0 :f_sampled 0 :f_banner nil :f_until 0 :f_previousScale 0.0 :f_markerX 0 :f_markerY 0 :f_pointing false} jproto))
        
        
        
        
        
        
        (put this :f_tasks (LinkedHashMap/jnew_0))
        
        (put this :f_interactive true)
        (put this :f_closed (JR/i32 (- 1)))
        (put this :f_used (JR/i32 (- 1)))
        (put this :f_claimed (JR/i32 (- 1)))
        (put this :f_sampled (JR/i32 (- 1)))
        (put this :f_banner "")
        
        (put this :f_previousScale 1)
        
        
        
            (set (this :f_ui) _ui)
            (set (this :f_type) _type)
            (set (this :f_title) _title)
            (set (this :f_inventory) _inventory)
            (set (this :f_width) _width)
            (set (this :f_height) _height)
    this))
        
(set jm_show (fn jm_show [this _state _open]
            (if (= (this :f_opened) _open)
                (do
                (break)))
            (if (= "PauseDialog" (this :f_type))
                (do
                (if _open
                    (do
                    (set (this :f_previousScale) (_state :f_timeScale))))
                (set (_state :f_timeScale) (if _open 0 (this :f_previousScale)))))
            (set (this :f_opened) _open)
            (if (not _open)
                (do
                (set (this :f_closed) (JR/invoke _state :jm_frameIndex))))))
        
(set jm_input (fn jm_input [this _data _layer]
    (label jreturn
            (var _state (_data :f_state))
            (var _frame (JR/invoke _state :jm_frameIndex))
            (if (= _frame (this :f_sampled))
                (do
                (return jreturn)))
            (set (this :f_sampled) _frame)
            (if (and (and (this :f_opened) (JR/invoke _state :jm_justPressed "Escape")) (not (= "PauseDialog" (this :f_type))))
                (do
                (JR/invoke this :jm_show _state false)))
            (if (and (not (this :f_opened)) (not (= "InventoryBar" (this :f_type))))
                (do
                (return jreturn)))
            (if (= "MissionsDialog" (this :f_type))
                (do
                (var _row 0)
                (do (def jeach (JR/iterableValues (JR/invoke (this :f_tasks) :jm_values))) (var jindex 0)
                    (while (< jindex (length jeach)) (var _task (jeach jindex)) (++ jindex)
                        (do
                    (if (and (and (not (_task :f_claimed)) (>= (_task :f_progress) (_task :f_target))) (= (JR/invoke _state :jm_titleHit _layer @[(this :f_width) (this :f_height) 12 (JR/i32 (+ 54 (JR/i32 (* _row 44)))) (JR/i32 (- (this :f_width) 24)) 40]) 0))
                        (do
                        (set (this :f_claimed) _frame)
                        (set (_task :f_claimed) true)
                        (JR/invoke (_data :f_variables) :jm_set (_layer :f_gdObject) "ClaimedAmount" (_task :f_reward))))
                    (set _row (JR/i32 (+ _row 1)))))))
                (if (= "PauseDialog" (this :f_type))
                (do
                (if (= (JR/invoke _state :jm_titleHit _layer @[(this :f_width) (this :f_height) 0 50 (this :f_width) (JR/i32 (- (this :f_height) 50))]) 0)
                    (do
                    (JR/invoke this :jm_show _state false))))
                (if (this :f_interactive)
                (do
                (var _slot 0)
                (do (def jeach (JR/iterableValues (JR/invoke ((this :f_ui) :f_items) :jm_keySet))) (var jindex 0) (var jbreak false)
                    (while (and (not jbreak) (< jindex (length jeach))) (var _key (jeach jindex)) (++ jindex)
                        (while true
                    (var _item (JR/invoke ((this :f_ui) :f_items) :jm_get _key))
                    (if (< (_item :f_count) 1)
                        (do
                        (break)))
                    (var _bar (= "InventoryBar" (this :f_type)))
                    (var _x (if _bar (JR/i32 (* _slot 84)) 12))
                    (var _y (if _bar 8 (JR/i32 (+ 54 (JR/i32 (* _slot 44))))))
                    (var _w (if _bar 80 (JR/i32 (- (this :f_width) 24))))
                    (if (and (_item :f_consumable) (or (JR/invoke _state :jm_justPressed (string "Num" (JR/str (JR/i32 (+ _slot 1))))) (= (JR/invoke _state :jm_titleHit _layer @[(this :f_width) (this :f_height) _x _y _w (if _bar 88 40)]) 0)))
                        (do
                        (JR/invoke (this :f_ui) :jm_quantity _data (this :f_inventory) _key (JR/i32 (- (_item :f_count) 1)))
                        (set (this :f_used) _frame)
                        (do (set jbreak true) (break))))
                    (set _slot (JR/i32 (+ _slot 1))) (break)))))))))))
        
(set jm_process_3 (fn jm_process_3 [this _data _layer _op]
    (label jreturn
            (var _state (_data :f_state))
            (JR/invoke this :jm_input _data _layer)
            (do (def jswitch _op) (var _mission nil) (var _task nil) (var _targets nil)
                (cond
                    (or (= jswitch "IsOpen")) (do
                    (return jreturn (this :f_opened)))
                    (or (= jswitch "WasClosed")) (do
                    (return jreturn (= (this :f_closed) (JR/invoke _state :jm_frameIndex))))
                    (or (= jswitch "WasItemUsed")) (do
                    (return jreturn (= (this :f_used) (JR/invoke _state :jm_frameIndex))))
                    (or (= jswitch "WasRewardClaimed")) (do
                    (return jreturn (= (this :f_claimed) (JR/invoke _state :jm_frameIndex))))
                    (or (= jswitch "Toggle")) (do
                    (JR/invoke this :jm_show _state (not (this :f_opened)))
                    nil)
                    (or (= jswitch "Open")) (do
                    (JR/invoke this :jm_show _state true)
                    nil)
                    (or (= jswitch "Close")) (do
                    (JR/invoke this :jm_show _state false)
                    nil)
                    (or (= jswitch "SetInteractive")) (do
                    (set (this :f_interactive) (JR/equalsIgnoreCase "yes" (JR/invoke _data :jm_p 1)))
                    nil)
                    (or (= jswitch "StartMission")) (do
                    (set (this :f_banner) (string (string (JR/str (JR/invoke _data :jm_text (JR/invoke _data :jm_p 1))) "  -  ") (JR/str (JR/invoke _data :jm_text (JR/invoke _data :jm_p 2)))))
                    (set (this :f_until) (JR/ladd (JR/currentTimeMillis) 4000))
                    nil)
                    (or (= jswitch "CompleteMission")) (do
                    (set (this :f_banner) "Mission complete!")
                    (set (this :f_until) (JR/ladd (JR/currentTimeMillis) 4000))
                    nil)
                    (or (= jswitch "AddMission") (= jswitch "AddObjective")) (do
                    (var _mission (= _op "AddMission"))
                    (JR/invoke (this :f_tasks) :jm_put (JR/invoke _data :jm_text (JR/invoke _data :jm_p 1)) (Task/jnew_3 (JR/invoke _data :jm_text (JR/invoke _data :jm_p 2)) (JR/d2i (JR/invoke _data :jm_n (if _mission 4 3))) (if _mission (JR/d2i (JR/invoke _data :jm_n 5)) 0)))
                    nil)
                    (or (= jswitch "AddObjectiveProgress") (= jswitch "CompleteObjective") (= jswitch "SetMissionProgress") (= jswitch "AddMissionProgress")) (do
                    (var _task (JR/invoke (this :f_tasks) :jm_get (JR/invoke _data :jm_text (JR/invoke _data :jm_p 1))))
                    (if (nil? _task)
                        (do
                        (return jreturn false)))
                    (if (= _op "CompleteObjective")
                        (do
                        (set (_task :f_progress) (_task :f_target)))
                        (if (= _op "SetMissionProgress")
                        (do
                        (set (_task :f_progress) (JR/d2i (JR/invoke _data :jm_n 2))))
                        (do
                        (set (_task :f_progress) (JR/i32 (+ (_task :f_progress) (JR/d2i (JR/invoke _data :jm_n 2))))))))
                    nil)
                    (or (= jswitch "PointToObject")) (do
                    (var _targets (ArrayList/jnew_0))
                    (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 2) _targets)
                    (set (this :f_pointing) (not (JR/invoke _targets :jm_isEmpty)))
                    (if (this :f_pointing)
                        (do
                        (set (this :f_markerX) (JR/invoke ((JR/invoke _targets :jm_get 0) :f_gdObject) :jm_CenterX))
                        (set (this :f_markerY) (JR/i32 (- (JR/invoke ((JR/invoke _targets :jm_get 0) :f_gdObject) :jm_Y) 16)))))
                    nil)
                    (or (= jswitch "ClearTarget")) (do
                    (set (this :f_pointing) false)
                    nil)
                    (do
                    (return jreturn false))))
            (return jreturn true))))
        
(set jm_paint (fn jm_paint [this _graphics _x _y]
    (label jreturn
            (if (and (JR/endsWith (this :f_type) "Dialog") (not (this :f_opened)))
                (do
                (return jreturn)))
            (var _oldFont (JR/invoke _graphics :jm_getFont))
            (var _oldColor (JR/invoke _graphics :jm_getColor))
            (defer (do
                (JR/invoke _graphics :jm_setFont _oldFont)
                (JR/invoke _graphics :jm_setColor _oldColor))
                (try
                (do
                (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 16))
                (if (= (this :f_type) "ObjectiveMarker")
                    (do
                    (if (this :f_pointing)
                        (do
                        (GDSettingsDialog/jm_center _graphics "V" (this :f_markerX) (this :f_markerY))))
                    (return jreturn)))
                (if (= (this :f_type) "MissionBanner")
                    (do
                    (if (JR/llt (JR/currentTimeMillis) (this :f_until))
                        (do
                        (GDSettingsDialog/jm_box _graphics _x _y (this :f_width) 46 0x263e5b)
                        (GDSettingsDialog/jm_center _graphics (this :f_banner) (JR/i32 (+ _x (JR/idiv (this :f_width) 2))) (JR/i32 (+ _y 23)))))
                    (return jreturn)))
                (GDSettingsDialog/jm_box _graphics _x _y (this :f_width) (this :f_height) 0x162840)
                (GDSettingsDialog/jm_center _graphics (this :f_title) (JR/i32 (+ _x (JR/idiv (this :f_width) 2))) (JR/i32 (+ _y 18)))
                (if (= (this :f_type) "PauseDialog")
                    (do
                    (GDSettingsDialog/jm_center _graphics "Resume" (JR/i32 (+ _x (JR/idiv (this :f_width) 2))) (JR/i32 (+ _y (JR/idiv (this :f_height) 2)))))
                    (if (JR/startsWith (this :f_type) "Inventory")
                    (do
                    (var _slot 0)
                    (do (def jeach (JR/iterableValues (JR/invoke ((this :f_ui) :f_items) :jm_values))) (var jindex 0)
                        (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                            (while true
                        (if (< (_item :f_count) 1)
                            (do
                            (break)))
                        (var _bar (= (this :f_type) "InventoryBar"))
                        (var _left (if _bar (JR/i32 (+ (JR/i32 (+ _x (JR/i32 (* _slot 84)))) 2)) (JR/i32 (+ _x 12))))
                        (var _top (if _bar (JR/i32 (+ _y 10)) (JR/i32 (+ (JR/i32 (+ _y 54)) (JR/i32 (* _slot 44))))))
                        (var _w (if _bar 80 (JR/i32 (- (this :f_width) 24))))
                        (GDSettingsDialog/jm_box _graphics _left _top _w (if _bar 86 40) (if (_item :f_equipped) 0x236e72 0x34516c))
                        (GDSettingsDialog/jm_center _graphics (_item :f_name) (JR/i32 (+ _left (JR/idiv _w 2))) (JR/i32 (+ _top (if _bar 26 20))))
                        (if _bar
                            (do
                            (GDSettingsDialog/jm_center _graphics (string "x" (JR/str (_item :f_count))) (JR/i32 (+ _left (JR/idiv _w 2))) (JR/i32 (+ _top 60)))))
                        (set _slot (JR/i32 (+ _slot 1))) (break)))))
                    (do
                    (var _row 0)
                    (do (def jeach (JR/iterableValues (JR/invoke (this :f_tasks) :jm_values))) (var jindex 0)
                        (while (< jindex (length jeach)) (var _task (jeach jindex)) (++ jindex)
                            (do
                        (var _progress (string (string (JR/str (min (_task :f_progress) (_task :f_target))) " / ") (JR/str (_task :f_target))))
                        (var _done (>= (_task :f_progress) (_task :f_target)))
                        (var _claim (and (and (not (_task :f_claimed)) _done) (> (_task :f_reward) 0)))
                        (GDSettingsDialog/jm_text _graphics (string (string (JR/str (_task :f_title)) "   ") (JR/str (if _claim (string "Claim " (JR/str (_task :f_reward))) _progress))) (JR/i32 (+ _x 15)) (JR/i32 (+ _y (if (this :f_opened) (JR/i32 (+ 74 (JR/i32 (* 44 _row)))) (JR/i32 (+ 45 (JR/i32 (* 25 _row))))))) (if _done 0x8ce6aa 0xe4edf4))
                        (set _row (JR/i32 (+ _row 1))))))))))
                ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto @{:java-type "Panel" :java-interfaces [] :jm_show jm_show :types_jm_show_2 ["Any" "GDInstructionState" "BOOLEAN" ]  :jm_show_2 jm_show :jm_input jm_input :types_jm_input_2 ["Any" "GDInstruction" "GDGameLayer" ]  :jm_input_2 jm_input :jm_process_3 jm_process_3 :types_jm_process_3 ["Any" "GDInstruction" "GDGameLayer" "String" ]  :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})

] (eval jform jenv_Panel))
(JR/mergeClass (curenv) jenv_Panel "Panel/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDQuestUI" :jname "org.allbinary.game.canvas.GDQuestUI" :f_items nil :f_enabled false} jproto))
    (put this :f_items (LinkedHashMap/jnew_0))
    
    this))

    
(set jm_panel (fn jm_panel [this _type _title _inventory _w _h]
        (set (this :f_enabled) true)
        (Panel/jnew_6 this _type _title _inventory _w _h)))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_items) :jm_clear)
        (set (this :f_enabled) false)))
    
(set jm_quantity (fn jm_quantity [this _data _inventory _id _count]
        (if (not (JR/invoke (this :f_items) :jm_containsKey _id))
            (do
            (JR/invoke (this :f_items) :jm_put _id (Item/jnew_2 _id false))))
        (var _total (max 0 _count))
        (set ((JR/invoke (this :f_items) :jm_get _id) :f_count) _total)
        (JR/invoke (_data :f_variables) :jm_set (_data :f_scene) (string (string (string (string "Inventories." (JR/str _inventory)) ".") (JR/str _id)) ".Count") _total)))
    
(set jm_process_2 (fn jm_process_2 [this _data _instruction]
    (label jreturn
        (if (= "InventoryUI::DefineItem" _instruction)
            (do
            (JR/invoke (this :f_items) :jm_put (JR/invoke _data :jm_text (JR/invoke _data :jm_p 1)) (Item/jnew_2 (JR/invoke _data :jm_text (JR/invoke _data :jm_p 2)) (= "Consumable" (JR/invoke _data :jm_text (JR/invoke _data :jm_p 5)))))
            (return jreturn true)))
        (if (= "Inventories::SetItemCount" _instruction)
            (do
            (JR/invoke this :jm_quantity _data (JR/invoke _data :jm_text (JR/invoke _data :jm_p 3)) (JR/invoke _data :jm_text (JR/invoke _data :jm_p 4)) (JR/d2i (JR/invoke _data :jm_n 2)))
            (return jreturn true)))
        (if (or (= "InventoryUI::AddItems" _instruction) (= "Inventories::RemoveItem" _instruction))
            (do
            (var _id (JR/invoke _data :jm_text (JR/invoke _data :jm_p 2)))
            (var _current (if (JR/invoke (this :f_items) :jm_containsKey _id) ((JR/invoke (this :f_items) :jm_get _id) :f_count) 0))
            (JR/invoke this :jm_quantity _data (JR/invoke _data :jm_text (JR/invoke _data :jm_p 1)) _id (JR/i32 (+ _current (if (JR/endsWith _instruction "RemoveItem") (JR/i32 (- 1)) (JR/d2i (JR/invoke _data :jm_n 3))))))
            (return jreturn true)))
        (if (= "Inventories::SetIsItemEquipped" _instruction)
            (do
            (var _item (JR/invoke (this :f_items) :jm_get (JR/invoke _data :jm_text (JR/invoke _data :jm_p 2))))
            (if (nil? _item)
                (do
                (return jreturn false)))
            (set (_item :f_equipped) (JR/equalsIgnoreCase "yes" (JR/invoke _data :jm_p 3)))
            (return jreturn true)))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 0) (_data :f_selection))
        (var _accepted false)
        (var _operation (JR/substring _instruction (JR/i32 (+ (JR/lastIndexOf _instruction "::") 2))))
        (do (def jeach (JR/iterableValues (_data :f_selection))) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (do
            (if (not= (_layer :f_questPanel) (Panel/jstatic_EMPTY))
                (do
                (set _accepted (JR/bitOr _accepted (JR/invoke (_layer :f_questPanel) :jm_process _data _layer _operation))))))))
        (return jreturn _accepted))))

(set jproto @{:java-type "GDQuestUI" :java-interfaces [] :jm_panel jm_panel :types_jm_panel_5 ["Any" "String" "String" "String" "INT" "INT" ]  :jm_panel_5 jm_panel :jm_reset jm_reset :jm_reset_0 jm_reset :jm_quantity jm_quantity :types_jm_quantity_4 ["Any" "GDInstruction" "String" "String" "INT" ]  :jm_quantity_4 jm_quantity :jm_process_2 jm_process_2 :types_jm_process_2 ["Any" "GDInstruction" "String" ] })


