;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Shared state of the objective, inventory and pause panels in a scene. 
(defclass GDQuestUI (JObject)
  ((f_items :initform nil)
   (f_enabled :initform nil)))

(defclass GDQuestUI_Task (JObject)
  ((f_title :initform nil)
   (f_target :initform 0)
   (f_reward :initform 0)
   (f_progress :initform 0)
   (f_claimed :initform nil)))

        
(defun GDQuestUI_Task.jnew_3 (_title _target _reward)
  (declare (ignorable _title _target _reward))
  (let ((this (make-instance 'GDQuestUI_Task)))
    (JR.rememberOuter this)
    (GDQuestUI_Task.jinit_3 this _title _target _reward)
    this))

(defun GDQuestUI_Task.jinit_3 (this _title _target _reward)
  (declare (ignorable this _title _target _reward))
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_title) _title)
            (setf (JR.lexicalField this 'f_target) (max 1 _target))
            (setf (JR.lexicalField this 'f_reward) _reward)))
  this)


(defclass GDQuestUI_Item (JObject)
  ((f_name :initform nil)
   (f_consumable :initform nil)
   (f_count :initform 0)
   (f_equipped :initform nil)))

        
(defun GDQuestUI_Item.jnew_2 (_name _consumable)
  (declare (ignorable _name _consumable))
  (let ((this (make-instance 'GDQuestUI_Item)))
    (JR.rememberOuter this)
    (GDQuestUI_Item.jinit_2 this _name _consumable)
    this))

(defun GDQuestUI_Item.jinit_2 (this _name _consumable)
  (declare (ignorable this _name _consumable))
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_name) _name)
            (setf (JR.lexicalField this 'f_consumable) _consumable)))
  this)


(defclass GDQuestUI_Panel (JObject)
  ((f_ui :initform nil)
   (f_type :initform nil)
   (f_title :initform nil)
   (f_inventory :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_tasks :initform nil)
   (f_opened :initform nil)
   (f_interactive :initform nil)
   (f_closed :initform 0)
   (f_used :initform 0)
   (f_claimed :initform 0)
   (f_sampled :initform 0)
   (f_banner :initform nil)
   (f_until :initform 0)
   (f_previousScale :initform 0.0d0)
   (f_markerX :initform 0)
   (f_markerY :initform 0)
   (f_pointing :initform nil)))

(defvar GDQuestUI_Panel.jcell_EMPTY :jnone)
(defun GDQuestUI_Panel.jstatic_EMPTY ()
  (when (eq GDQuestUI_Panel.jcell_EMPTY :jnone) (setf GDQuestUI_Panel.jcell_EMPTY (GDQuestUI_Panel.jnew_6 (GDQuestUI.jnew_0) "" "" "" 0 0)))
  GDQuestUI_Panel.jcell_EMPTY)
(defun (setf GDQuestUI_Panel.jstatic_EMPTY) (value) (setf GDQuestUI_Panel.jcell_EMPTY value))

        
(defun GDQuestUI_Panel.jnew_6 (_ui _type _title _inventory _width _height)
  (declare (ignorable _ui _type _title _inventory _width _height))
  (let ((this (make-instance 'GDQuestUI_Panel)))
    (JR.rememberOuter this)
    (GDQuestUI_Panel.jinit_6 this _ui _type _title _inventory _width _height)
    this))

(defun GDQuestUI_Panel.jinit_6 (this _ui _type _title _inventory _width _height)
  (declare (ignorable this _ui _type _title _inventory _width _height))
        
        
        
        
        
        
        (setf (slot-value this 'f_tasks) (LinkedHashMap.jnew_0))
        
        (setf (slot-value this 'f_interactive) t)
        (setf (slot-value this 'f_closed) (JR.i64 (JR.i32 (- 1))))
        (setf (slot-value this 'f_used) (JR.i64 (JR.i32 (- 1))))
        (setf (slot-value this 'f_claimed) (JR.i64 (JR.i32 (- 1))))
        (setf (slot-value this 'f_sampled) (JR.i64 (JR.i32 (- 1))))
        (setf (slot-value this 'f_banner) "")
        
        (setf (slot-value this 'f_previousScale) 1.0d0)
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_ui) _ui)
            (setf (JR.lexicalField this 'f_type) _type)
            (setf (JR.lexicalField this 'f_title) _title)
            (setf (JR.lexicalField this 'f_inventory) _inventory)
            (setf (JR.lexicalField this 'f_width) _width)
            (setf (JR.lexicalField this 'f_height) _height)))
  this)

        
(unless (fboundp 'jm_show_2) (defgeneric jm_show_2 (this p1 p2)))
(defmethod jm_show_2 ((this GDQuestUI_Panel) _state _open)
  (declare (ignorable this _state _open))
  (let ()
    (block jreturn
            (if (eq (JR.lexicalField this 'f_opened) _open)
                (progn
                (return-from jreturn)))
            (if (equal "PauseDialog" (JR.lexicalField this 'f_type))
                (progn
                (if _open
                    (progn
                    (setf (JR.lexicalField this 'f_previousScale) (slot-value _state 'f_timeScale))))
                (setf (slot-value _state 'f_timeScale) (if _open 0 (JR.lexicalField this 'f_previousScale)))))
            (setf (JR.lexicalField this 'f_opened) _open)
            (if (not _open)
                (progn
                (setf (JR.lexicalField this 'f_closed) (jm_frameIndex_0 _state)))))))

        
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDQuestUI_Panel) _data _layer)
  (declare (ignorable this _data _layer))
  (let (_state _frame _slot _item _bar _x _y _w _key _row _task)
  (declare (ignorable _state _frame _slot _item _bar _x _y _w _key _row _task))
    (block jreturn
            (setf _state (slot-value _data 'f_state))
            (setf _frame (jm_frameIndex_0 _state))
            (if (= _frame (JR.lexicalField this 'f_sampled))
                (progn
                (return-from jreturn)))
            (setf (JR.lexicalField this 'f_sampled) _frame)
            (if (and (and (JR.lexicalField this 'f_opened) (jm_justPressed_1 _state "Escape")) (not (equal "PauseDialog" (JR.lexicalField this 'f_type))))
                (progn
                (jm_show_2 this _state nil)))
            (if (and (not (JR.lexicalField this 'f_opened)) (not (equal "InventoryBar" (JR.lexicalField this 'f_type))))
                (progn
                (return-from jreturn)))
            (if (equal "MissionsDialog" (JR.lexicalField this 'f_type))
                (progn
                (setf _row 0)
                (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_tasks))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_task (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (and (and (not (slot-value _task 'f_claimed)) (>= (slot-value _task 'f_progress) (slot-value _task 'f_target))) (= (jm_titleHit_2 _state _layer (vector (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) 12 (JR.i32 (+ 54 (JR.i32 (* _row 44)))) (JR.i32 (- (JR.lexicalField this 'f_width) 24)) 40)) 0))
                        (progn
                        (setf (JR.lexicalField this 'f_claimed) _frame)
                        (setf (slot-value _task 'f_claimed) t)
                        (jm_set_3 (slot-value _data 'f_variables) (slot-value _layer 'f_gdObject) "ClaimedAmount" (slot-value _task 'f_reward))))
                    (setf _row (JR.i32 (+ _row 1)))))))))
                (if (equal "PauseDialog" (JR.lexicalField this 'f_type))
                (progn
                (if (= (jm_titleHit_2 _state _layer (vector (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) 0 50 (JR.lexicalField this 'f_width) (JR.i32 (- (JR.lexicalField this 'f_height) 50)))) 0)
                    (progn
                    (jm_show_2 this _state nil))))
                (if (JR.lexicalField this 'f_interactive)
                (progn
                (setf _slot 0)
                (let* ((jitems (jm_keySet_0 (slot-value (JR.lexicalField this 'f_ui) 'f_items))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (setf _item (jm_get_1 (slot-value (JR.lexicalField this 'f_ui) 'f_items) _key))
                    (if (< (slot-value _item 'f_count) 1)
                        (progn
                        (return-from jcontinue)))
                    (setf _bar (equal "InventoryBar" (JR.lexicalField this 'f_type)))
                    (setf _x (if _bar (JR.i32 (* _slot 84)) 12))
                    (setf _y (if _bar 8 (JR.i32 (+ 54 (JR.i32 (* _slot 44))))))
                    (setf _w (if _bar 80 (JR.i32 (- (JR.lexicalField this 'f_width) 24))))
                    (if (and (slot-value _item 'f_consumable) (or (jm_justPressed_1 _state (JR.concat "Num" (JR.str (JR.i32 (+ _slot 1))))) (= (jm_titleHit_2 _state _layer (vector (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) _x _y _w (if _bar 88 40))) 0)))
                        (progn
                        (jm_quantity_4 (JR.lexicalField this 'f_ui) _data (JR.lexicalField this 'f_inventory) _key (JR.i32 (- (slot-value _item 'f_count) 1)))
                        (setf (JR.lexicalField this 'f_used) _frame)
                        (return-from jbreak)))
                    (setf _slot (JR.i32 (+ _slot 1)))))))))))))))

        
(unless (fboundp 'jm_process_3) (defgeneric jm_process_3 (this p1 p2 p3)))
(defmethod jm_process_3 ((this GDQuestUI_Panel) _data _layer _op)
  (declare (ignorable this _data _layer _op))
  (let (_state _mission _task _targets)
  (declare (ignorable _state _mission _task _targets))
    (block jreturn
            (setf _state (slot-value _data 'f_state))
            (jm_input_2 this _data _layer)
            (let ((jswitch _op))
                (cond
                    ((or (equal jswitch "IsOpen"))
                    (return-from jreturn (JR.lexicalField this 'f_opened)))
                    ((or (equal jswitch "WasClosed"))
                    (return-from jreturn (= (JR.lexicalField this 'f_closed) (jm_frameIndex_0 _state))))
                    ((or (equal jswitch "WasItemUsed"))
                    (return-from jreturn (= (JR.lexicalField this 'f_used) (jm_frameIndex_0 _state))))
                    ((or (equal jswitch "WasRewardClaimed"))
                    (return-from jreturn (eq (JR.lexicalField this 'f_claimed) (jm_frameIndex_0 _state))))
                    ((or (equal jswitch "Toggle"))
                    (jm_show_2 this _state (not (JR.lexicalField this 'f_opened)))
                    nil)
                    ((or (equal jswitch "Open"))
                    (jm_show_2 this _state t)
                    nil)
                    ((or (equal jswitch "Close"))
                    (jm_show_2 this _state nil)
                    nil)
                    ((or (equal jswitch "SetInteractive"))
                    (setf (JR.lexicalField this 'f_interactive) (JR.equalsIgnoreCase "yes" (jm_p_1 _data 1)))
                    nil)
                    ((or (equal jswitch "StartMission"))
                    (setf (JR.lexicalField this 'f_banner) (JR.concat (JR.concat (jm_text_1 _data (jm_p_1 _data 1)) "  -  ") (jm_text_1 _data (jm_p_1 _data 2))))
                    (setf (JR.lexicalField this 'f_until) (JR.i64 (+ (JR.currentTimeMillis) 4000)))
                    nil)
                    ((or (equal jswitch "CompleteMission"))
                    (setf (JR.lexicalField this 'f_banner) "Mission complete!")
                    (setf (JR.lexicalField this 'f_until) (JR.i64 (+ (JR.currentTimeMillis) 4000)))
                    nil)
                    ((or (equal jswitch "AddMission") (equal jswitch "AddObjective"))
                    (setf _mission (equal _op "AddMission"))
                    (jm_put_2 (JR.lexicalField this 'f_tasks) (jm_text_1 _data (jm_p_1 _data 1)) (let ((*JR.enclosingInstance* this)) (GDQuestUI_Task.jnew_3 (jm_text_1 _data (jm_p_1 _data 2)) (JR.i32 (jm_n_1 _data (if _mission 4 3))) (if _mission (JR.i32 (jm_n_1 _data 5)) 0))))
                    nil)
                    ((or (equal jswitch "AddObjectiveProgress") (equal jswitch "CompleteObjective") (equal jswitch "SetMissionProgress") (equal jswitch "AddMissionProgress"))
                    (setf _task (jm_get_1 (JR.lexicalField this 'f_tasks) (jm_text_1 _data (jm_p_1 _data 1))))
                    (if (null _task)
                        (progn
                        (return-from jreturn nil)))
                    (if (equal _op "CompleteObjective")
                        (progn
                        (setf (slot-value _task 'f_progress) (slot-value _task 'f_target)))
                        (if (equal _op "SetMissionProgress")
                        (progn
                        (setf (slot-value _task 'f_progress) (JR.i32 (jm_n_1 _data 2))))
                        (progn
                        (setf (slot-value _task 'f_progress) (JR.i32 (+ (slot-value _task 'f_progress) (JR.i32 (jm_n_1 _data 2))))))))
                    nil)
                    ((or (equal jswitch "PointToObject"))
                    (setf _targets (ArrayList.jnew_0))
                    (jm_collect_2 _data (jm_p_1 _data 2) _targets)
                    (setf (JR.lexicalField this 'f_pointing) (not (jm_isEmpty_0 _targets)))
                    (if (JR.lexicalField this 'f_pointing)
                        (progn
                        (setf (JR.lexicalField this 'f_markerX) (jm_CenterX_0 (slot-value (jm_get_1 _targets 0) 'f_gdObject)))
                        (setf (JR.lexicalField this 'f_markerY) (JR.i32 (- (jm_Y_0 (slot-value (jm_get_1 _targets 0) 'f_gdObject)) 16)))))
                    nil)
                    ((or (equal jswitch "ClearTarget"))
                    (setf (JR.lexicalField this 'f_pointing) nil)
                    nil)
                    (t
                    (return-from jreturn nil))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDQuestUI_Panel) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_oldFont _oldColor _row _progress _done _claim _task _slot _bar _left _top _w _item)
  (declare (ignorable _oldFont _oldColor _row _progress _done _claim _task _slot _bar _left _top _w _item))
    (block jreturn
            (if (and (JR.endsWith (JR.lexicalField this 'f_type) "Dialog") (not (JR.lexicalField this 'f_opened)))
                (progn
                (return-from jreturn)))
            (setf _oldFont (jm_getFont_0 _graphics))
            (setf _oldColor (jm_getColor_0 _graphics))
            (unwind-protect (progn
                (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 16))
                (if (equal (JR.lexicalField this 'f_type) "ObjectiveMarker")
                    (progn
                    (if (JR.lexicalField this 'f_pointing)
                        (progn
                        (GDSettingsDialog.jm_center_4 _graphics "V" (JR.lexicalField this 'f_markerX) (JR.lexicalField this 'f_markerY))))
                    (return-from jreturn)))
                (if (equal (JR.lexicalField this 'f_type) "MissionBanner")
                    (progn
                    (if (< (JR.currentTimeMillis) (JR.lexicalField this 'f_until))
                        (progn
                        (GDSettingsDialog.jm_box_6 _graphics _x _y (JR.lexicalField this 'f_width) 46 #x263e5b)
                        (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_banner) (JR.i32 (+ _x (JR.idiv (JR.lexicalField this 'f_width) 2))) (JR.i32 (+ _y 23)))))
                    (return-from jreturn)))
                (GDSettingsDialog.jm_box_6 _graphics _x _y (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) #x162840)
                (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_title) (JR.i32 (+ _x (JR.idiv (JR.lexicalField this 'f_width) 2))) (JR.i32 (+ _y 18)))
                (if (equal (JR.lexicalField this 'f_type) "PauseDialog")
                    (progn
                    (GDSettingsDialog.jm_center_4 _graphics "Resume" (JR.i32 (+ _x (JR.idiv (JR.lexicalField this 'f_width) 2))) (JR.i32 (+ _y (JR.idiv (JR.lexicalField this 'f_height) 2)))))
                    (if (JR.startsWith (JR.lexicalField this 'f_type) "Inventory")
                    (progn
                    (setf _slot 0)
                    (let* ((jitems (jm_values_0 (slot-value (JR.lexicalField this 'f_ui) 'f_items))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (< (slot-value _item 'f_count) 1)
                            (progn
                            (return-from jcontinue)))
                        (setf _bar (equal (JR.lexicalField this 'f_type) "InventoryBar"))
                        (setf _left (if _bar (JR.i32 (+ (JR.i32 (+ _x (JR.i32 (* _slot 84)))) 2)) (JR.i32 (+ _x 12))))
                        (setf _top (if _bar (JR.i32 (+ _y 10)) (JR.i32 (+ (JR.i32 (+ _y 54)) (JR.i32 (* _slot 44))))))
                        (setf _w (if _bar 80 (JR.i32 (- (JR.lexicalField this 'f_width) 24))))
                        (GDSettingsDialog.jm_box_6 _graphics _left _top _w (if _bar 86 40) (if (slot-value _item 'f_equipped) #x236e72 #x34516c))
                        (GDSettingsDialog.jm_center_4 _graphics (slot-value _item 'f_name) (JR.i32 (+ _left (JR.idiv _w 2))) (JR.i32 (+ _top (if _bar 26 20))))
                        (if _bar
                            (progn
                            (GDSettingsDialog.jm_center_4 _graphics (JR.concat "x" (JR.str (slot-value _item 'f_count))) (JR.i32 (+ _left (JR.idiv _w 2))) (JR.i32 (+ _top 60)))))
                        (setf _slot (JR.i32 (+ _slot 1)))))))))
                    (progn
                    (setf _row 0)
                    (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_tasks))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_task (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (setf _progress (JR.concat (JR.concat (JR.str (min (slot-value _task 'f_progress) (slot-value _task 'f_target))) " / ") (JR.str (slot-value _task 'f_target))))
                        (setf _done (>= (slot-value _task 'f_progress) (slot-value _task 'f_target)))
                        (setf _claim (and (and (not (slot-value _task 'f_claimed)) _done) (> (slot-value _task 'f_reward) 0)))
                        (GDSettingsDialog.jm_text_5 _graphics (JR.concat (JR.concat (slot-value _task 'f_title) "   ") (JR.str (if _claim (JR.concat "Claim " (JR.str (slot-value _task 'f_reward))) _progress))) (JR.i32 (+ _x 15)) (JR.i32 (+ _y (if (JR.lexicalField this 'f_opened) (JR.i32 (+ 74 (JR.i32 (* 44 _row)))) (JR.i32 (+ 45 (JR.i32 (* 25 _row))))))) (if _done #x8ce6aa #xe4edf4))
                        (setf _row (JR.i32 (+ _row 1))))))))))))
                (progn
                (jm_setFont_1 _graphics _oldFont)
                (jm_setColor_1 _graphics _oldColor))))))


(defun GDQuestUI.jnew_0 ()
  (let ((this (make-instance 'GDQuestUI)))
    (GDQuestUI.jinit_0 this)
    this))

(defun GDQuestUI.jinit_0 (this)
    (setf (slot-value this 'f_items) (LinkedHashMap.jnew_0))
    
  this)

    
(unless (fboundp 'jm_panel_5) (defgeneric jm_panel_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_panel_5 ((this GDQuestUI) _type _title _inventory _w _h)
  (declare (ignorable this _type _title _inventory _w _h))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_enabled) t)
        (return-from jreturn (let ((*JR.enclosingInstance* this)) (GDQuestUI_Panel.jnew_6 this _type _title _inventory _w _h))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDQuestUI))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_items))
        (setf (JR.lexicalField this 'f_enabled) nil))))

    
(unless (fboundp 'jm_quantity_4) (defgeneric jm_quantity_4 (this p1 p2 p3 p4)))
(defmethod jm_quantity_4 ((this GDQuestUI) _data _inventory _id _count)
  (declare (ignorable this _data _inventory _id _count))
  (let (_total)
  (declare (ignorable _total))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_items) _id))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_items) _id (let ((*JR.enclosingInstance* this)) (GDQuestUI_Item.jnew_2 _id nil)))))
        (setf _total (max 0 _count))
        (setf (slot-value (jm_get_1 (JR.lexicalField this 'f_items) _id) 'f_count) _total)
        (jm_set_3 (slot-value _data 'f_variables) (slot-value _data 'f_scene) (JR.concat (JR.concat (JR.concat (JR.concat "Inventories." _inventory) ".") _id) ".Count") _total))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this GDQuestUI) _data _instruction)
  (declare (ignorable this _data _instruction))
  (let (_id _current _item _accepted _operation _layer)
  (declare (ignorable _id _current _item _accepted _operation _layer))
    (block jreturn
        (if (equal "InventoryUI::DefineItem" _instruction)
            (progn
            (jm_put_2 (JR.lexicalField this 'f_items) (jm_text_1 _data (jm_p_1 _data 1)) (let ((*JR.enclosingInstance* this)) (GDQuestUI_Item.jnew_2 (jm_text_1 _data (jm_p_1 _data 2)) (equal "Consumable" (jm_text_1 _data (jm_p_1 _data 5))))))
            (return-from jreturn t)))
        (if (equal "Inventories::SetItemCount" _instruction)
            (progn
            (jm_quantity_4 this _data (jm_text_1 _data (jm_p_1 _data 3)) (jm_text_1 _data (jm_p_1 _data 4)) (JR.i32 (jm_n_1 _data 2)))
            (return-from jreturn t)))
        (if (or (equal "InventoryUI::AddItems" _instruction) (equal "Inventories::RemoveItem" _instruction))
            (progn
            (setf _id (jm_text_1 _data (jm_p_1 _data 2)))
            (setf _current (if (jm_containsKey_1 (JR.lexicalField this 'f_items) _id) (slot-value (jm_get_1 (JR.lexicalField this 'f_items) _id) 'f_count) 0))
            (jm_quantity_4 this _data (jm_text_1 _data (jm_p_1 _data 1)) _id (JR.i32 (+ _current (if (JR.endsWith _instruction "RemoveItem") (JR.i32 (- 1)) (JR.i32 (jm_n_1 _data 3))))))
            (return-from jreturn t)))
        (if (equal "Inventories::SetIsItemEquipped" _instruction)
            (progn
            (setf _item (jm_get_1 (JR.lexicalField this 'f_items) (jm_text_1 _data (jm_p_1 _data 2))))
            (if (null _item)
                (progn
                (return-from jreturn nil)))
            (setf (slot-value _item 'f_equipped) (JR.equalsIgnoreCase "yes" (jm_p_1 _data 3)))
            (return-from jreturn t)))
        (jm_collect_2 _data (jm_p_1 _data 0) (slot-value _data 'f_selection))
        (setf _accepted nil)
        (setf _operation (JR.substring _instruction (JR.i32 (+ (JR.lastIndexOf _instruction "::") 2))))
        (let* ((jitems (slot-value _data 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (eq (slot-value _layer 'f_questPanel) (GDQuestUI_Panel.jstatic_EMPTY)))
                (progn
                (setf _accepted (or _accepted (jm_process_3 (slot-value _layer 'f_questPanel) _data _layer _operation))))))))))
        (return-from jreturn _accepted))))


(JR.classPackage "GDQuestUI" "org.allbinary.game.canvas")

