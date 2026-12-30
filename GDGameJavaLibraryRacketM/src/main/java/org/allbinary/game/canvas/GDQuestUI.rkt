#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/LinkedHashMap.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_BOLD)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jm_text_5 GDSettingsDialog.jm_box_6 GDSettingsDialog.jm_center_4)])
(provide (all-defined-out))

; Shared state of the objective, inventory and pause panels in a scene. 
(define GDQuestUI%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDQuestUI")
    (field [f_items JR.null])
    (field [f_enabled #f])
    (define/public (jm_panel_5 _type _title _inventory _w _h)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_enabled this #t)
        (jreturn (GDQuestUI_Panel.jnew_6 this _type _title _inventory _w _h)))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_items this) jm_clear_0)
        (JR.set-field! f_enabled this #f))))
    (define/public (jm_quantity_4 _data _inventory _id _count)
    (let ([_total JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_items this) jm_containsKey_1 _id))
            (begin
            (JR.send (JR.get-field f_items this) jm_put_2 _id (GDQuestUI_Item.jnew_2 _id #f))))
        (set! _total (max 0 _count))
        (JR.set-field! f_count (JR.send (JR.get-field f_items this) jm_get_1 _id) _total)
        (JR.send (JR.get-field f_variables _data) jm_set_3 (JR.get-field f_scene _data) (JR.concat (JR.concat (JR.concat (JR.concat "Inventories." _inventory) ".") _id) ".Count") _total))))
    (define/public (jm_process_2 _data _instruction)
    (let ([_id JR.null][_current JR.null][_item JR.null][_accepted JR.null][_operation JR.null][_layer JR.null])
      (let/ec jreturn
        (when (equal? "InventoryUI::DefineItem" _instruction)
            (begin
            (JR.send (JR.get-field f_items this) jm_put_2 (JR.send _data jm_text_1 (JR.send _data jm_p_1 1)) (GDQuestUI_Item.jnew_2 (JR.send _data jm_text_1 (JR.send _data jm_p_1 2)) (equal? "Consumable" (JR.send _data jm_text_1 (JR.send _data jm_p_1 5)))))
            (jreturn #t)))
        (when (equal? "Inventories::SetItemCount" _instruction)
            (begin
            (JR.send this jm_quantity_4 _data (JR.send _data jm_text_1 (JR.send _data jm_p_1 3)) (JR.send _data jm_text_1 (JR.send _data jm_p_1 4)) (JR.castIntegral 'INT (JR.send _data jm_n_1 2)))
            (jreturn #t)))
        (when (or (equal? "InventoryUI::AddItems" _instruction) (equal? "Inventories::RemoveItem" _instruction))
            (begin
            (set! _id (JR.send _data jm_text_1 (JR.send _data jm_p_1 2)))
            (set! _current (if (JR.send (JR.get-field f_items this) jm_containsKey_1 _id) (JR.get-field f_count (JR.send (JR.get-field f_items this) jm_get_1 _id)) 0))
            (JR.send this jm_quantity_4 _data (JR.send _data jm_text_1 (JR.send _data jm_p_1 1)) _id (JR.i32 (+ _current (if (JR.endsWith _instruction "RemoveItem") (JR.i32 (- 1)) (JR.castIntegral 'INT (JR.send _data jm_n_1 3))))))
            (jreturn #t)))
        (when (equal? "Inventories::SetIsItemEquipped" _instruction)
            (begin
            (set! _item (JR.send (JR.get-field f_items this) jm_get_1 (JR.send _data jm_text_1 (JR.send _data jm_p_1 2))))
            (when (JR.null? _item)
                (begin
                (jreturn #f)))
            (JR.set-field! f_equipped _item (JR.equalsIgnoreCase "yes" (JR.send _data jm_p_1 3)))
            (jreturn #t)))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 0) (JR.get-field f_selection _data))
        (set! _accepted #f)
        (set! _operation (JR.substring _instruction (JR.i32 (+ (JR.lastIndexOf _instruction "::") 2))))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection _data) (lambda (_layer)
                (let/ec jcontinue
            (when (not (eq? (JR.get-field f_questPanel _layer) (GDQuestUI_Panel.jstatic_EMPTY)))
                (begin
                (set! _accepted (JR.bor _accepted (JR.send (JR.get-field f_questPanel _layer) jm_process_3 _data _layer _operation)))))))))
        (jreturn _accepted))))))
(define (GDQuestUI.jclassValue) GDQuestUI%)
(JR.registerType "GDQuestUI" GDQuestUI%)

(define (GDQuestUI.jinit_0 this)
    (set-field! f_items this (LinkedHashMap.jnew_0))
    
  (void))
(define (GDQuestUI.jnew_0)
  (define this (new GDQuestUI% [jclass "GDQuestUI"]))
  (GDQuestUI.jinit_0 this)
  this)

(define GDQuestUI_Task%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDQuestUI_Task")
    (field [f_title JR.null])
    (field [f_target 0])
    (field [f_reward 0])
    (field [f_progress 0])
    (field [f_claimed #f])))
(define (GDQuestUI_Task.jclassValue) GDQuestUI_Task%)
(JR.registerType "GDQuestUI_Task" GDQuestUI_Task%)

(define (GDQuestUI_Task.jinit_3 this _title _target _reward)
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_title this _title)
            (JR.set-field! f_target this (max 1 _target))
            (JR.set-field! f_reward this _reward))))
(define (GDQuestUI_Task.jnew_3 _title _target _reward)
  (define this (new GDQuestUI_Task% [jclass "GDQuestUI_Task"]))
  (GDQuestUI_Task.jinit_3 this _title _target _reward)
  this)


(define GDQuestUI_Item%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDQuestUI_Item")
    (field [f_name JR.null])
    (field [f_consumable #f])
    (field [f_count 0])
    (field [f_equipped #f])))
(define (GDQuestUI_Item.jclassValue) GDQuestUI_Item%)
(JR.registerType "GDQuestUI_Item" GDQuestUI_Item%)

(define (GDQuestUI_Item.jinit_2 this _name _consumable)
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_name this _name)
            (JR.set-field! f_consumable this _consumable))))
(define (GDQuestUI_Item.jnew_2 _name _consumable)
  (define this (new GDQuestUI_Item% [jclass "GDQuestUI_Item"]))
  (GDQuestUI_Item.jinit_2 this _name _consumable)
  this)


(define GDQuestUI_Panel%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDQuestUI_Panel")
    (field [f_ui JR.null])
    (field [f_type JR.null])
    (field [f_title JR.null])
    (field [f_inventory JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_tasks JR.null])
    (field [f_opened #f])
    (field [f_interactive #f])
    (field [f_closed 0])
    (field [f_used 0])
    (field [f_claimed 0])
    (field [f_sampled 0])
    (field [f_banner JR.null])
    (field [f_until 0])
    (field [f_previousScale 0.0])
    (field [f_markerX 0])
    (field [f_markerY 0])
    (field [f_pointing #f])
    (define/public (jm_show_2 _state _open)
    (let ()
      (let/ec jreturn
            (when (eq? (JR.get-field f_opened this) _open)
                (begin
                (jreturn (void))))
            (when (equal? "PauseDialog" (JR.get-field f_type this))
                (begin
                (when _open
                    (begin
                    (JR.set-field! f_previousScale this (JR.get-field f_timeScale _state))))
                (JR.set-field! f_timeScale _state (if _open (JR.toDouble 0) (JR.get-field f_previousScale this)))))
            (JR.set-field! f_opened this _open)
            (when (not _open)
                (begin
                (JR.set-field! f_closed this (JR.send _state jm_frameIndex_0)))))))
    (define/public (jm_input_2 _data _layer)
    (let ([_state JR.null][_frame JR.null][_slot JR.null][_item JR.null][_bar JR.null][_x JR.null][_y JR.null][_w JR.null][_key JR.null][_row JR.null][_task JR.null])
      (let/ec jreturn
            (set! _state (JR.get-field f_state _data))
            (set! _frame (JR.send _state jm_frameIndex_0))
            (when (= _frame (JR.get-field f_sampled this))
                (begin
                (jreturn (void))))
            (JR.set-field! f_sampled this _frame)
            (when (and (and (JR.get-field f_opened this) (JR.send _state jm_justPressed_1 "Escape")) (not (equal? "PauseDialog" (JR.get-field f_type this))))
                (begin
                (JR.send this jm_show_2 _state #f)))
            (when (and (not (JR.get-field f_opened this)) (not (equal? "InventoryBar" (JR.get-field f_type this))))
                (begin
                (jreturn (void))))
            (if (equal? "MissionsDialog" (JR.get-field f_type this))
                (begin
                (set! _row 0)
                (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_tasks this) jm_values_0) (lambda (_task)
                        (let/ec jcontinue
                    (when (and (and (not (JR.get-field f_claimed _task)) (>= (JR.get-field f_progress _task) (JR.get-field f_target _task))) (= (JR.send _state jm_titleHit_2 _layer (JR.typedArray #\I (vector (JR.get-field f_width this) (JR.get-field f_height this) 12 (JR.i32 (+ 54 (JR.i32 (* _row 44)))) (JR.i32 (- (JR.get-field f_width this) 24)) 40))) 0))
                        (begin
                        (JR.set-field! f_claimed this _frame)
                        (JR.set-field! f_claimed _task #t)
                        (JR.send (JR.get-field f_variables _data) jm_set_3 (JR.get-field f_gdObject _layer) "ClaimedAmount" (JR.get-field f_reward _task))))
                    (set! _row (JR.i32 (+ _row 1))))))))
                (if (equal? "PauseDialog" (JR.get-field f_type this))
                (begin
                (when (= (JR.send _state jm_titleHit_2 _layer (JR.typedArray #\I (vector (JR.get-field f_width this) (JR.get-field f_height this) 0 50 (JR.get-field f_width this) (JR.i32 (- (JR.get-field f_height this) 50))))) 0)
                    (begin
                    (JR.send this jm_show_2 _state #f))))
                (when (JR.get-field f_interactive this)
                (begin
                (set! _slot 0)
                (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_items (JR.get-field f_ui this)) jm_keySet_0) (lambda (_key)
                        (let/ec jcontinue
                    (set! _item (JR.send (JR.get-field f_items (JR.get-field f_ui this)) jm_get_1 _key))
                    (when (< (JR.get-field f_count _item) 1)
                        (begin
                        (jcontinue (void))))
                    (set! _bar (equal? "InventoryBar" (JR.get-field f_type this)))
                    (set! _x (if _bar (JR.i32 (* _slot 84)) 12))
                    (set! _y (if _bar 8 (JR.i32 (+ 54 (JR.i32 (* _slot 44))))))
                    (set! _w (if _bar 80 (JR.i32 (- (JR.get-field f_width this) 24))))
                    (when (and (JR.get-field f_consumable _item) (or (JR.send _state jm_justPressed_1 (JR.concat "Num" (JR.str (JR.i32 (+ _slot 1))))) (= (JR.send _state jm_titleHit_2 _layer (JR.typedArray #\I (vector (JR.get-field f_width this) (JR.get-field f_height this) _x _y _w (if _bar 88 40)))) 0)))
                        (begin
                        (JR.send (JR.get-field f_ui this) jm_quantity_4 _data (JR.get-field f_inventory this) _key (JR.i32 (- (JR.get-field f_count _item) 1)))
                        (JR.set-field! f_used this _frame)
                        (jbreak (void))))
                    (set! _slot (JR.i32 (+ _slot 1))))))))))))))
    (define/public (jm_process_3 _data _layer _op)
    (let ([_state JR.null][_mission JR.null][_task JR.null][_targets JR.null])
      (let/ec jreturn
            (set! _state (JR.get-field f_state _data))
            (JR.send this jm_input_2 _data _layer)
            (let ([jswitch _op]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (jreturn (JR.get-field f_opened this)) (jcase2))]
            [jcase2 (lambda () (void)
                    (jreturn (= (JR.get-field f_closed this) (JR.send _state jm_frameIndex_0))) (jcase3))]
            [jcase3 (lambda () (void)
                    (jreturn (= (JR.get-field f_used this) (JR.send _state jm_frameIndex_0))) (jcase4))]
            [jcase4 (lambda () (void)
                    (jreturn (eq? (JR.get-field f_claimed this) (JR.send _state jm_frameIndex_0))) (jcase5))]
            [jcase5 (lambda () (void)
                    (JR.send this jm_show_2 _state (not (JR.get-field f_opened this)))
                    (jbreak (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (JR.send this jm_show_2 _state #t)
                    (jbreak (void)) (jcase7))]
            [jcase7 (lambda () (void)
                    (JR.send this jm_show_2 _state #f)
                    (jbreak (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (JR.set-field! f_interactive this (JR.equalsIgnoreCase "yes" (JR.send _data jm_p_1 1)))
                    (jbreak (void)) (jcase9))]
            [jcase9 (lambda () (void)
                    (JR.set-field! f_banner this (JR.concat (JR.concat (JR.send _data jm_text_1 (JR.send _data jm_p_1 1)) "  -  ") (JR.send _data jm_text_1 (JR.send _data jm_p_1 2))))
                    (JR.set-field! f_until this (JR.i64 (+ (JR.currentTimeMillis) 4000)))
                    (jbreak (void)) (jcase10))]
            [jcase10 (lambda () (void)
                    (JR.set-field! f_banner this "Mission complete!")
                    (JR.set-field! f_until this (JR.i64 (+ (JR.currentTimeMillis) 4000)))
                    (jbreak (void)) (jcase11))]
            [jcase11 (lambda () (void)
                (void) (jcase12))]
            [jcase12 (lambda () (void)
                    (set! _mission (equal? _op "AddMission"))
                    (JR.send (JR.get-field f_tasks this) jm_put_2 (JR.send _data jm_text_1 (JR.send _data jm_p_1 1)) (GDQuestUI_Task.jnew_3 (JR.send _data jm_text_1 (JR.send _data jm_p_1 2)) (JR.castIntegral 'INT (JR.send _data jm_n_1 (if _mission 4 3))) (if _mission (JR.castIntegral 'INT (JR.send _data jm_n_1 5)) 0)))
                    (jbreak (void)) (jcase13))]
            [jcase13 (lambda () (void)
                (void) (jcase14))]
            [jcase14 (lambda () (void)
                (void) (jcase15))]
            [jcase15 (lambda () (void)
                (void) (jcase16))]
            [jcase16 (lambda () (void)
                    (set! _task (JR.send (JR.get-field f_tasks this) jm_get_1 (JR.send _data jm_text_1 (JR.send _data jm_p_1 1))))
                    (when (JR.null? _task)
                        (begin
                        (jreturn #f)))
                    (if (equal? _op "CompleteObjective")
                        (begin
                        (JR.set-field! f_progress _task (JR.get-field f_target _task)))
                        (if (equal? _op "SetMissionProgress")
                        (begin
                        (JR.set-field! f_progress _task (JR.castIntegral 'INT (JR.send _data jm_n_1 2))))
                        (begin
                        (JR.update! (JR.get-field f_progress _task) jold (JR.i32 (+ jold (JR.castIntegral 'INT (JR.send _data jm_n_1 2))))))))
                    (jbreak (void)) (jcase17))]
            [jcase17 (lambda () (void)
                    (set! _targets (ArrayList.jnew_0))
                    (JR.send _data jm_collect_2 (JR.send _data jm_p_1 2) _targets)
                    (JR.set-field! f_pointing this (not (JR.send _targets jm_isEmpty_0)))
                    (when (JR.get-field f_pointing this)
                        (begin
                        (JR.set-field! f_markerX this (JR.send (JR.get-field f_gdObject (JR.send _targets jm_get_1 0)) jm_CenterX_0))
                        (JR.set-field! f_markerY this (JR.i32 (- (JR.send (JR.get-field f_gdObject (JR.send _targets jm_get_1 0)) jm_Y_0) 16)))))
                    (jbreak (void)) (jcase18))]
            [jcase18 (lambda () (void)
                    (JR.set-field! f_pointing this #f)
                    (jbreak (void)) (jcase19))]
            [jcase19 (lambda () (void)
                    (jreturn #f))]) (cond
            [(or (equal? jswitch "IsOpen")) (jcase1)]
            [(or (equal? jswitch "WasClosed")) (jcase2)]
            [(or (equal? jswitch "WasItemUsed")) (jcase3)]
            [(or (equal? jswitch "WasRewardClaimed")) (jcase4)]
            [(or (equal? jswitch "Toggle")) (jcase5)]
            [(or (equal? jswitch "Open")) (jcase6)]
            [(or (equal? jswitch "Close")) (jcase7)]
            [(or (equal? jswitch "SetInteractive")) (jcase8)]
            [(or (equal? jswitch "StartMission")) (jcase9)]
            [(or (equal? jswitch "CompleteMission")) (jcase10)]
            [(or (equal? jswitch "AddMission")) (jcase11)]
            [(or (equal? jswitch "AddObjective")) (jcase12)]
            [(or (equal? jswitch "AddObjectiveProgress")) (jcase13)]
            [(or (equal? jswitch "CompleteObjective")) (jcase14)]
            [(or (equal? jswitch "SetMissionProgress")) (jcase15)]
            [(or (equal? jswitch "AddMissionProgress")) (jcase16)]
            [(or (equal? jswitch "PointToObject")) (jcase17)]
            [(or (equal? jswitch "ClearTarget")) (jcase18)] [else (jcase19)]))))
            (jreturn #t))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_oldFont JR.null][_oldColor JR.null][_row JR.null][_progress JR.null][_done JR.null][_claim JR.null][_task JR.null][_slot JR.null][_bar JR.null][_left JR.null][_top JR.null][_w JR.null][_item JR.null])
      (let/ec jreturn
            (when (and (JR.endsWith (JR.get-field f_type this) "Dialog") (not (JR.get-field f_opened this)))
                (begin
                (jreturn (void))))
            (set! _oldFont (JR.send _graphics jm_getFont_0))
            (set! _oldColor (JR.send _graphics jm_getColor_0))
            (dynamic-wind void (lambda () (begin
                (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 16))
                (when (equal? (JR.get-field f_type this) "ObjectiveMarker")
                    (begin
                    (when (JR.get-field f_pointing this)
                        (begin
                        (GDSettingsDialog.jm_center_4 _graphics "V" (JR.get-field f_markerX this) (JR.get-field f_markerY this))))
                    (jreturn (void))))
                (when (equal? (JR.get-field f_type this) "MissionBanner")
                    (begin
                    (when (< (JR.currentTimeMillis) (JR.get-field f_until this))
                        (begin
                        (GDSettingsDialog.jm_box_6 _graphics _x _y (JR.get-field f_width this) 46 #x263e5b)
                        (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_banner this) (JR.i32 (+ _x (JR.idiv (JR.get-field f_width this) 2))) (JR.i32 (+ _y 23)))))
                    (jreturn (void))))
                (GDSettingsDialog.jm_box_6 _graphics _x _y (JR.get-field f_width this) (JR.get-field f_height this) #x162840)
                (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_title this) (JR.i32 (+ _x (JR.idiv (JR.get-field f_width this) 2))) (JR.i32 (+ _y 18)))
                (if (equal? (JR.get-field f_type this) "PauseDialog")
                    (begin
                    (GDSettingsDialog.jm_center_4 _graphics "Resume" (JR.i32 (+ _x (JR.idiv (JR.get-field f_width this) 2))) (JR.i32 (+ _y (JR.idiv (JR.get-field f_height this) 2)))))
                    (if (JR.startsWith (JR.get-field f_type this) "Inventory")
                    (begin
                    (set! _slot 0)
                    (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_items (JR.get-field f_ui this)) jm_values_0) (lambda (_item)
                            (let/ec jcontinue
                        (when (< (JR.get-field f_count _item) 1)
                            (begin
                            (jcontinue (void))))
                        (set! _bar (equal? (JR.get-field f_type this) "InventoryBar"))
                        (set! _left (if _bar (JR.i32 (+ (JR.i32 (+ _x (JR.i32 (* _slot 84)))) 2)) (JR.i32 (+ _x 12))))
                        (set! _top (if _bar (JR.i32 (+ _y 10)) (JR.i32 (+ (JR.i32 (+ _y 54)) (JR.i32 (* _slot 44))))))
                        (set! _w (if _bar 80 (JR.i32 (- (JR.get-field f_width this) 24))))
                        (GDSettingsDialog.jm_box_6 _graphics _left _top _w (if _bar 86 40) (if (JR.get-field f_equipped _item) #x236e72 #x34516c))
                        (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_name _item) (JR.i32 (+ _left (JR.idiv _w 2))) (JR.i32 (+ _top (if _bar 26 20))))
                        (when _bar
                            (begin
                            (GDSettingsDialog.jm_center_4 _graphics (JR.concat "x" (JR.str (JR.get-field f_count _item))) (JR.i32 (+ _left (JR.idiv _w 2))) (JR.i32 (+ _top 60)))))
                        (set! _slot (JR.i32 (+ _slot 1))))))))
                    (begin
                    (set! _row 0)
                    (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_tasks this) jm_values_0) (lambda (_task)
                            (let/ec jcontinue
                        (set! _progress (JR.concat (JR.concat (JR.str (min (JR.get-field f_progress _task) (JR.get-field f_target _task))) " / ") (JR.str (JR.get-field f_target _task))))
                        (set! _done (>= (JR.get-field f_progress _task) (JR.get-field f_target _task)))
                        (set! _claim (and (and (not (JR.get-field f_claimed _task)) _done) (> (JR.get-field f_reward _task) 0)))
                        (GDSettingsDialog.jm_text_5 _graphics (JR.concat (JR.concat (JR.get-field f_title _task) "   ") (JR.str (if _claim (JR.concat "Claim " (JR.str (JR.get-field f_reward _task))) _progress))) (JR.i32 (+ _x 15)) (JR.i32 (+ _y (if (JR.get-field f_opened this) (JR.i32 (+ 74 (JR.i32 (* 44 _row)))) (JR.i32 (+ 45 (JR.i32 (* 25 _row))))))) (if _done #x8ce6aa #xe4edf4))
                        (set! _row (JR.i32 (+ _row 1))))))))))))
                (lambda ()
                (JR.send _graphics jm_setFont_1 _oldFont)
                (JR.send _graphics jm_setColor_1 _oldColor))))))))
(define (GDQuestUI_Panel.jclassValue) GDQuestUI_Panel%)
(JR.registerType "GDQuestUI_Panel" GDQuestUI_Panel%)

(define GDQuestUI_Panel.jcell_EMPTY 'jnone)
(define (GDQuestUI_Panel.jstatic_EMPTY)
  (when (eq? GDQuestUI_Panel.jcell_EMPTY 'jnone) (set! GDQuestUI_Panel.jcell_EMPTY (GDQuestUI_Panel.jnew_6 (GDQuestUI.jnew_0) "" "" "" 0 0)))
  GDQuestUI_Panel.jcell_EMPTY)
(define (GDQuestUI_Panel.jsetstatic_EMPTY value) (set! GDQuestUI_Panel.jcell_EMPTY value))

(define (GDQuestUI_Panel.jinit_6 this _ui _type _title _inventory _width _height)
        
        
        
        
        
        
        (set-field! f_tasks this (LinkedHashMap.jnew_0))
        
        (set-field! f_interactive this #t)
        (set-field! f_closed this (JR.i32 (- 1)))
        (set-field! f_used this (JR.i32 (- 1)))
        (set-field! f_claimed this (JR.i32 (- 1)))
        (set-field! f_sampled this (JR.i32 (- 1)))
        (set-field! f_banner this "")
        
        (set-field! f_previousScale this 1.0)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_ui this _ui)
            (JR.set-field! f_type this _type)
            (JR.set-field! f_title this _title)
            (JR.set-field! f_inventory this _inventory)
            (JR.set-field! f_width this _width)
            (JR.set-field! f_height this _height))))
(define (GDQuestUI_Panel.jnew_6 _ui _type _title _inventory _width _height)
  (define this (new GDQuestUI_Panel% [jclass "GDQuestUI_Panel"]))
  (GDQuestUI_Panel.jinit_6 this _ui _type _title _inventory _width _height)
  this)




