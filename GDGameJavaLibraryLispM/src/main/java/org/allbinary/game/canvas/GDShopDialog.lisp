;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; An in-memory inventory and dialog for game tokens, with no payment or network API. 
(defclass GDShopDialog (JObject)
  ((f_items :initform nil)
   (f_groups :initform nil)
   (f_byId :initform nil)
   (f_equipped :initform nil)
   (f_balances :initform nil)
   (f_icons :initform nil)
   (f_bounds :initform nil)
   (f_title :initform nil)
   (f_counter :initform nil)
   (f_autoEquip :initform nil)
   (f_page :initform 0)
   (f_offset :initform 0)
   (f_amount :initform 0)
   (f_last :initform 0)
   (f_closed :initform 0)
   (f_bought :initform nil)
   (f_failure :initform nil)))

(defclass GDShopDialog_Item (JObject)
  ((f_id :initform nil)
   (f_title :initform nil)
   (f_description :initform nil)
   (f_icon :initform nil)
   (f_category :initform nil)
   (f_base :initform 0)
   (f_currency :initform nil)
   (f_lockReason :initform nil)
   (f_multiplier :initform 0.0d0)
   (f_level :initform 0)
   (f_max :initform 0)
   (f_equip :initform nil)
   (f_locked :initform nil)))

        
(defun GDShopDialog_Item.jnew_6 (_id _title _description _price _icon _category)
  (declare (ignorable _id _title _description _price _icon _category))
  (let ((this (make-instance 'GDShopDialog_Item)))
    (JR.rememberOuter this)
    (GDShopDialog_Item.jinit_6 this _id _title _description _price _icon _category)
    this))

(defun GDShopDialog_Item.jinit_6 (this _id _title _description _price _icon _category)
  (declare (ignorable this _id _title _description _price _icon _category))
        
        
        
        
        
        
        (setf (slot-value this 'f_currency) "Coins")
        (setf (slot-value this 'f_lockReason) "")
        (setf (slot-value this 'f_multiplier) 1.0d0)
        
        (setf (slot-value this 'f_max) 1)
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_id) _id)
            (setf (JR.lexicalField this 'f_title) _title)
            (setf (JR.lexicalField this 'f_description) _description)
            (setf (JR.lexicalField this 'f_base) (max 0 _price))
            (setf (JR.lexicalField this 'f_icon) _icon)
            (setf (JR.lexicalField this 'f_category) _category)))
  this)

        
(unless (fboundp 'jm_price_0) (defgeneric jm_price_0 (this)))
(defmethod jm_price_0 ((this GDShopDialog_Item))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (return-from jreturn (JR.i32 (min (Integer.jstatic_MAX_VALUE) (JR.round (* (coerce (JR.lexicalField this 'f_base) 'double-float) (JR.pow (JR.lexicalField this 'f_multiplier) (JR.lexicalField this 'f_level))))))))))

        
(unless (fboundp 'jm_maxed_0) (defgeneric jm_maxed_0 (this)))
(defmethod jm_maxed_0 ((this GDShopDialog_Item))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (return-from jreturn (and (> (JR.lexicalField this 'f_max) 0) (>= (JR.lexicalField this 'f_level) (JR.lexicalField this 'f_max)))))))


(defvar GDShopDialog.jcell_EMPTY :jnone)
(defun GDShopDialog.jstatic_EMPTY ()
  (when (eq GDShopDialog.jcell_EMPTY :jnone) (setf GDShopDialog.jcell_EMPTY (GDShopDialog.jnew_4 "" nil nil (JR.tagArray "I" (JR.newArray 0 0)))))
  GDShopDialog.jcell_EMPTY)
(defun (setf GDShopDialog.jstatic_EMPTY) (value) (setf GDShopDialog.jcell_EMPTY value))

    
(defun GDShopDialog.jnew_4 (_title _counter _autoEquip _bounds)
  (declare (ignorable _title _counter _autoEquip _bounds))
  (let ((this (make-instance 'GDShopDialog)))
    (GDShopDialog.jinit_4 this _title _counter _autoEquip _bounds)
    this))

(defun GDShopDialog.jinit_4 (this _title _counter _autoEquip _bounds)
  (declare (ignorable this _title _counter _autoEquip _bounds))
    (setf (slot-value this 'f_items) (ArrayList.jnew_0))
    (setf (slot-value this 'f_groups) (ArrayList.jnew_0))
    (setf (slot-value this 'f_byId) (HashMap.jnew_0))
    (setf (slot-value this 'f_equipped) (HashMap.jnew_0))
    (setf (slot-value this 'f_balances) (HashMap.jnew_0))
    (setf (slot-value this 'f_icons) (HashMap.jnew_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_last) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_closed) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_bought) "")
    (setf (slot-value this 'f_failure) "")
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_title) _title)
        (setf (JR.lexicalField this 'f_counter) _counter)
        (setf (JR.lexicalField this 'f_autoEquip) _autoEquip)
        (setf (JR.lexicalField this 'f_bounds) _bounds)))
  this)

    
(unless (fboundp 'jm_icon_2) (defgeneric jm_icon_2 (this p1 p2)))
(defmethod jm_icon_2 ((this GDShopDialog) _key _texture)
  (declare (ignorable this _key _texture))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_icons) _key _texture))))

    
(unless (fboundp 'jm_money_1) (defgeneric jm_money_1 (this p1)))
(defmethod jm_money_1 ((this GDShopDialog) _currency)
  (declare (ignorable this _currency))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_balances) _currency 0)))))

    
(unless (fboundp 'jm_amount_0) (defgeneric jm_amount_0 (this)))
(defmethod jm_amount_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_amount)))))

    
(unless (fboundp 'jm_count_0) (defgeneric jm_count_0 (this)))
(defmethod jm_count_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_items))))))

    
(unless (fboundp 'jm_level_1) (defgeneric jm_level_1 (this p1)))
(defmethod jm_level_1 ((this GDShopDialog) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_byId) _id) (slot-value (jm_get_1 (JR.lexicalField this 'f_byId) _id) 'f_level) 0)))))

    
(unless (fboundp 'jm_image_1) (defgeneric jm_image_1 (this p1)))
(defmethod jm_image_1 ((this GDShopDialog) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_byId) _id) (slot-value (jm_get_1 (JR.lexicalField this 'f_byId) _id) 'f_icon) "")))))

    
(unless (fboundp 'jm_equipped_1) (defgeneric jm_equipped_1 (this p1)))
(defmethod jm_equipped_1 ((this GDShopDialog) _group)
  (declare (ignorable this _group))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_equipped) _group "")))))

    
(unless (fboundp 'jm_failure_0) (defgeneric jm_failure_0 (this)))
(defmethod jm_failure_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_failure)))))

    
(unless (fboundp 'jm_bought_0) (defgeneric jm_bought_0 (this)))
(defmethod jm_bought_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_bought)))))

    
(unless (fboundp 'jm_closed_1) (defgeneric jm_closed_1 (this p1)))
(defmethod jm_closed_1 ((this GDShopDialog) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_closed) _frame)))))

    
(unless (fboundp 'jm_known_1) (defgeneric jm_known_1 (this p1)))
(defmethod jm_known_1 ((this GDShopDialog) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (jm_containsKey_1 (JR.lexicalField this 'f_byId) _id)))))

    
(unless (fboundp 'jm_item_1) (defgeneric jm_item_1 (this p1)))
(defmethod jm_item_1 ((this GDShopDialog) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_byId) _id)))))

    
(unless (fboundp 'jm_money_2) (defgeneric jm_money_2 (this p1 p2)))
(defmethod jm_money_2 ((this GDShopDialog) _currency _total)
  (declare (ignorable this _currency _total))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_balances) _currency (max 0 _total)))))

    
(unless (fboundp 'jm_amount_1) (defgeneric jm_amount_1 (this p1)))
(defmethod jm_amount_1 ((this GDShopDialog) _total)
  (declare (ignorable this _total))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_amount) (max 0 _total)))))

    
(unless (fboundp 'jm_reset_1) (defgeneric jm_reset_1 (this p1)))
(defmethod jm_reset_1 ((this GDShopDialog) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_items))
        (jm_clear_0 (JR.lexicalField this 'f_groups))
        (jm_clear_0 (JR.lexicalField this 'f_byId))
        (jm_clear_0 (JR.lexicalField this 'f_equipped))
        (jm_clear_0 (JR.lexicalField this 'f_balances))
        (setf (JR.lexicalField this 'f_amount) 0)
        (setf (JR.lexicalField this 'f_closed) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_last) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_bought) "")
        (setf (JR.lexicalField this 'f_failure) "")
        (jm_setVisible_1 _layer (JR.lexicalField this 'f_counter)))))

    
(unless (fboundp 'jm_add_6) (defgeneric jm_add_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_add_6 ((this GDShopDialog) _id _title _description _price _icon _category)
  (declare (ignorable this _id _title _description _price _icon _category))
  (let (_item)
  (declare (ignorable _item))
    (block jreturn
        (if (or (= (length _id) 0) (jm_containsKey_1 (JR.lexicalField this 'f_byId) _id))
            (progn
            (return-from jreturn)))
        (setf _item (let ((*JR.enclosingInstance* this)) (GDShopDialog_Item.jnew_6 _id _title _description _price _icon _category)))
        (jm_add_1 (JR.lexicalField this 'f_items) _item)
        (jm_put_2 (JR.lexicalField this 'f_byId) _id _item)
        (if (not (jm_contains_1 (JR.lexicalField this 'f_groups) _category))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_groups) _category))))))

    
(unless (fboundp 'jm_equip_1) (defgeneric jm_equip_1 (this p1)))
(defmethod jm_equip_1 ((this GDShopDialog) _item)
  (declare (ignorable this _item))
  (let ()
    (block jreturn
        (if (and (slot-value _item 'f_equip) (> (slot-value _item 'f_level) 0))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_equipped) (slot-value _item 'f_category) (slot-value _item 'f_id)))))))

    
(unless (fboundp 'jm_save_0) (defgeneric jm_save_0 (this)))
(defmethod jm_save_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let (_data _state _item)
  (declare (ignorable _data _state _item))
    (block jreturn
        (setf _data (JSONObject.jnew_0))
        (let* ((jitems (JR.lexicalField this 'f_items)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (<= (slot-value _item 'f_level) 0)
                (progn
                (return-from jcontinue)))
            (setf _state (JSONObject.jnew_0))
            (jm_put_2 _state "level" (slot-value _item 'f_level))
            (jm_put_2 _state "equipped" (jm_equals_1 (slot-value _item 'f_id) (jm_equipped_1 this (slot-value _item 'f_category))))
            (jm_put_2 _data (slot-value _item 'f_id) _state))))))
        (return-from jreturn (jm_toString_0 _data)))))

    
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this GDShopDialog) _saved)
  (declare (ignorable this _saved))
  (let (_data _fields _item)
  (declare (ignorable _data _fields _item))
    (block jreturn
        (if (= (length _saved) 0)
            (progn
            (return-from jreturn)))
        (setf _data (JSONObject.jnew_1 _saved))
        (let* ((jitems (JR.lexicalField this 'f_items)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_has_1 _data (slot-value _item 'f_id)))
                (progn
                (return-from jcontinue)))
            (setf _fields (jm_getJSONObject_1 _data (slot-value _item 'f_id)))
            (setf (slot-value _item 'f_level) (max 0 (jm_getInt_1 _fields "level")))
            (if (jm_getBoolean_1 _fields "equipped")
                (progn
                (jm_equip_1 this _item)))))))))))

    
(unless (fboundp 'jm_open_2) (defgeneric jm_open_2 (this p1 p2)))
(defmethod jm_open_2 ((this GDShopDialog) _layer _frame)
  (declare (ignorable this _layer _frame))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_page) 0)
        (setf (JR.lexicalField this 'f_offset) 0)
        (setf (JR.lexicalField this 'f_bought) "")
        (setf (JR.lexicalField this 'f_failure) "")
        (setf (JR.lexicalField this 'f_last) _frame)
        (setf (JR.lexicalField this 'f_closed) (JR.i64 (JR.i32 (- 1))))
        (jm_setVisible_1 _layer t))))

    
(unless (fboundp 'jm_spendTokens_1) (defgeneric jm_spendTokens_1 (this p1)))
(defmethod jm_spendTokens_1 ((this GDShopDialog) _item)
  (declare (ignorable this _item))
  (let (_funds _price)
  (declare (ignorable _funds _price))
    (block jreturn
        (if (slot-value _item 'f_locked)
            (progn
            (setf (JR.lexicalField this 'f_failure) "Locked")
            (return-from jreturn)))
        (if (jm_maxed_0 _item)
            (progn
            (if (slot-value _item 'f_equip)
                (progn
                (jm_equip_1 this _item))
                (progn
                (setf (JR.lexicalField this 'f_failure) "MaxLevel")))
            (return-from jreturn)))
        (setf _funds (jm_money_1 this (slot-value _item 'f_currency)))
        (setf _price (jm_price_0 _item))
        (if (< _funds _price)
            (progn
            (setf (JR.lexicalField this 'f_failure) "NotEnoughMoney")
            (return-from jreturn)))
        (jm_money_2 this (slot-value _item 'f_currency) (JR.i32 (- _funds _price)))
        (setf (slot-value _item 'f_level) (JR.i32 (+ (slot-value _item 'f_level) 1)))
        (if (JR.lexicalField this 'f_autoEquip)
            (progn
            (jm_equip_1 this _item)))
        (setf (JR.lexicalField this 'f_bought) (slot-value _item 'f_id)))))

    
(unless (fboundp 'jm_current_1) (defgeneric jm_current_1 (this p1)))
(defmethod jm_current_1 ((this GDShopDialog) _item)
  (declare (ignorable this _item))
  (let ()
    (block jreturn
        (return-from jreturn (or (jm_isEmpty_0 (JR.lexicalField this 'f_groups)) (jm_equals_1 (jm_get_1 (JR.lexicalField this 'f_groups) (JR.lexicalField this 'f_page)) (slot-value _item 'f_category)))))))

    
(unless (fboundp 'jm_columns_0) (defgeneric jm_columns_0 (this)))
(defmethod jm_columns_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (max 1 (aref (JR.lexicalField this 'f_bounds) 2))))))

    
(unless (fboundp 'jm_rowHeight_0) (defgeneric jm_rowHeight_0 (this)))
(defmethod jm_rowHeight_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (> (jm_columns_0 this) 1) (min (aref (JR.lexicalField this 'f_bounds) 8) (JR.idiv (JR.i32 (- (aref (JR.lexicalField this 'f_bounds) 20) (aref (JR.lexicalField this 'f_bounds) 3))) 2)) (aref (JR.lexicalField this 'f_bounds) 8))))))

    
(unless (fboundp 'jm_capacity_0) (defgeneric jm_capacity_0 (this)))
(defmethod jm_capacity_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (* (jm_columns_0 this) (max 1 (JR.idiv (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 20) (aref (JR.lexicalField this 'f_bounds) 3))) (JR.i32 (+ (jm_rowHeight_0 this) (aref (JR.lexicalField this 'f_bounds) 3)))))))))))

    
(unless (fboundp 'jm_left_1) (defgeneric jm_left_1 (this p1)))
(defmethod jm_left_1 ((this GDShopDialog) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 5) (JR.i32 (* (rem _index (jm_columns_0 this)) (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 7) (aref (JR.lexicalField this 'f_bounds) 4)))))))))))

    
(unless (fboundp 'jm_top_1) (defgeneric jm_top_1 (this p1)))
(defmethod jm_top_1 ((this GDShopDialog) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 6) (JR.i32 (* (JR.idiv _index (jm_columns_0 this)) (JR.i32 (+ (jm_rowHeight_0 this) (aref (JR.lexicalField this 'f_bounds) 3)))))))))))

    
(unless (fboundp 'jm_visibleCount_0) (defgeneric jm_visibleCount_0 (this)))
(defmethod jm_visibleCount_0 ((this GDShopDialog))
  (declare (ignorable this))
  (let (_size _item)
  (declare (ignorable _size _item))
    (block jreturn
        (setf _size 0)
        (let* ((jitems (JR.lexicalField this 'f_items)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_current_1 this _item)
                (progn
                (setf _size (JR.i32 (+ _size 1))))))))))
        (return-from jreturn _size))))

    
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDShopDialog) _state _layer)
  (declare (ignorable this _state _layer))
  (let (_x _y _tab _size _edge _available _index _left _top _item)
  (declare (ignorable _x _y _tab _size _edge _available _index _left _top _item))
    (block jreturn
        (if (or (JR.lexicalField this 'f_counter) (= (JR.lexicalField this 'f_last) (jm_frameIndex_0 _state)))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_last) (jm_frameIndex_0 _state))
        (setf (JR.lexicalField this 'f_bought) "")
        (setf (JR.lexicalField this 'f_failure) "")
        (if (not (jm_isVisible_0 _layer))
            (progn
            (return-from jreturn)))
        (setf _x (jm_dialogCoordinate_2 _state _layer t))
        (setf _y (jm_dialogCoordinate_2 _state _layer nil))
        (if (or (jm_justPressed_1 _state "Escape") (and (and (and (>= _x (aref (JR.lexicalField this 'f_bounds) 13)) (< _x (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 13) (aref (JR.lexicalField this 'f_bounds) 15))))) (>= _y (aref (JR.lexicalField this 'f_bounds) 14))) (< _y (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 14) (aref (JR.lexicalField this 'f_bounds) 16))))))
            (progn
            (setf (JR.lexicalField this 'f_closed) (JR.lexicalField this 'f_last))
            (jm_setVisible_1 _layer nil)
            (return-from jreturn)))
        (if (and (and (and (> (jm_size_0 (JR.lexicalField this 'f_groups)) 1) (>= _x (aref (JR.lexicalField this 'f_bounds) 9))) (>= _y (aref (JR.lexicalField this 'f_bounds) 10))) (< _y (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 10) (aref (JR.lexicalField this 'f_bounds) 12)))))
            (progn
            (setf _tab (JR.idiv (JR.i32 (- _x (aref (JR.lexicalField this 'f_bounds) 9))) (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 11) (aref (JR.lexicalField this 'f_bounds) 4)))))
            (if (< _tab (jm_size_0 (JR.lexicalField this 'f_groups)))
                (progn
                (setf (JR.lexicalField this 'f_page) _tab)
                (setf (JR.lexicalField this 'f_offset) 0)))
            (return-from jreturn)))
        (setf _size (jm_visibleCount_0 this))
        (if (> _size (jm_capacity_0 this))
            (progn
            (setf _edge (and (and (>= _x (JR.i32 (- (aref (JR.lexicalField this 'f_bounds) 0) 66))) (< _x (aref (JR.lexicalField this 'f_bounds) 0))) (>= _y (aref (JR.lexicalField this 'f_bounds) 6))))
            (if (or (jm_justPressed_1 _state "Up") (and _edge (< _y (JR.idiv (aref (JR.lexicalField this 'f_bounds) 1) 2))))
                (progn
                (setf (JR.lexicalField this 'f_offset) (max 0 (JR.i32 (- (JR.lexicalField this 'f_offset) (jm_columns_0 this)))))
                (return-from jreturn)))
            (if (or (jm_justPressed_1 _state "Down") _edge)
                (progn
                (if (< (JR.i32 (+ (JR.lexicalField this 'f_offset) (jm_capacity_0 this))) _size)
                    (progn
                    (setf (JR.lexicalField this 'f_offset) (JR.i32 (+ (JR.lexicalField this 'f_offset) (jm_columns_0 this))))))
                (return-from jreturn)))))
        (if (or (< _x 0) (< _y 0))
            (progn
            (return-from jreturn)))
        (setf _available 0)
        (let* ((jitems (JR.lexicalField this 'f_items)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_current_1 this _item))
                (progn
                (return-from jcontinue)))
            (setf _index (JR.i32 (- (prog1 _available (setf _available (JR.i32 (+ _available 1)))) (JR.lexicalField this 'f_offset))))
            (if (< _index 0)
                (progn
                (return-from jcontinue)))
            (if (>= _index (jm_capacity_0 this))
                (progn
                (return-from jbreak)))
            (setf _left (jm_left_1 this _index))
            (setf _top (jm_top_1 this _index))
            (if (and (and (and (>= _x _left) (< _x (JR.i32 (+ _left (aref (JR.lexicalField this 'f_bounds) 7))))) (>= _y _top)) (< _y (JR.i32 (+ _top (jm_rowHeight_0 this)))))
                (progn
                (jm_spendTokens_1 this _item)
                (return-from jreturn)))))))))))

    
(unless (fboundp 'jm_glyph_5) (defgeneric jm_glyph_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_glyph_5 ((this GDShopDialog) _g _key _x _y _size)
  (declare (ignorable this _g _key _x _y _size))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_icons) _key)
            (progn
            (jm_draw_6 (aref (jm_get_1 (JR.lexicalField this 'f_icons) _key) 0) _g _x _y 0 _size _size))))))

    
(unless (fboundp 'jm_paintRow_4) (defgeneric jm_paintRow_4 (this p1 p2 p3 p4)))
(defmethod jm_paintRow_4 ((this GDShopDialog) _g _item _left _top)
  (declare (ignorable this _g _item _left _top))
  (let (_w _h _state _center)
  (declare (ignorable _w _h _state _center))
    (block jreturn
        (setf _w (aref (JR.lexicalField this 'f_bounds) 7))
        (setf _h (jm_rowHeight_0 this))
        (GDSettingsDialog.jm_box_6 _g _left _top _w _h (if (slot-value _item 'f_locked) #x503b54 #x283f5e))
        (setf _state (if (slot-value _item 'f_locked) (slot-value _item 'f_lockReason) (if (jm_maxed_0 _item) (if (jm_equals_1 (slot-value _item 'f_id) (jm_equipped_1 this (slot-value _item 'f_category))) "Equipped" (if (slot-value _item 'f_equip) "Equip" "Owned")) (JR.concat (JR.concat (JR.str (jm_price_0 _item)) " ") (slot-value _item 'f_currency)))))
        (if (= (jm_columns_0 this) 1)
            (progn
            (jm_glyph_5 this _g (slot-value _item 'f_icon) (JR.i32 (+ _left 14)) (JR.i32 (+ _top (JR.idiv (JR.i32 (- _h 54)) 2))) 54)
            (GDSettingsDialog.jm_text_5 _g (JR.concat (slot-value _item 'f_title) (JR.str (if (> (slot-value _item 'f_max) 1) (JR.concat (JR.concat (JR.concat "   " (JR.str (slot-value _item 'f_level))) "/") (JR.str (slot-value _item 'f_max))) ""))) (JR.i32 (+ _left 86)) (JR.i32 (+ _top (JR.idiv _h 3))) #xffffff)
            (GDSettingsDialog.jm_text_5 _g (slot-value _item 'f_description) (JR.i32 (+ _left 86)) (JR.i32 (+ _top (JR.idiv (JR.i32 (* 2 _h)) 3))) #x99c4ef)
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (- (JR.i32 (+ _left _w)) 177)) (JR.i32 (+ _top 16)) 158 (JR.i32 (- _h 32)) (if (slot-value _item 'f_locked) #x7e4863 #x1b7260))
            (GDSettingsDialog.jm_center_4 _g _state (JR.i32 (- (JR.i32 (+ _left _w)) 98)) (JR.i32 (+ _top (JR.idiv _h 2)))))
            (progn
            (setf _center (JR.i32 (+ _left (JR.idiv _w 2))))
            (jm_glyph_5 this _g (slot-value _item 'f_icon) (JR.i32 (- _center 40)) (JR.i32 (+ _top 22)) 80)
            (GDSettingsDialog.jm_center_4 _g (slot-value _item 'f_title) _center (JR.i32 (+ _top 122)))
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _left 8)) (JR.i32 (- (JR.i32 (+ _top _h)) 63)) (JR.i32 (- _w 16)) 50 #x1b7260)
            (GDSettingsDialog.jm_center_4 _g _state _center (JR.i32 (- (JR.i32 (+ _top _h)) 38))))))))

    
(defun GDShopDialog.jm_paintNotice_4 (_g _x _y _message)
  (declare (ignorable _g _x _y _message))
  (let (_font _color _w)
  (declare (ignorable _font _color _w))
    (block jreturn
        (setf _font (jm_getFont_0 _g))
        (setf _color (jm_getColor_0 _g))
        (unwind-protect (progn
            (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 26))
            (setf _w (JR.i32 (+ (jm_stringWidth_1 (jm_getFont_0 _g) _message) 22)))
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (- _x (JR.idiv _w 2))) (JR.i32 (- _y 20)) _w 40 #x18354e)
            (GDSettingsDialog.jm_center_4 _g _message _x _y))
            (progn
            (jm_setFont_1 _g _font)
            (jm_setColor_1 _g _color))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDShopDialog) _g _x _y)
  (declare (ignorable this _g _x _y))
  (let (_original _color _width _height _tab _i _available _index _item _count _edge)
  (declare (ignorable _original _color _width _height _tab _i _available _index _item _count _edge))
    (block jreturn
        (setf _original (jm_getFont_0 _g))
        (setf _color (jm_getColor_0 _g))
        (setf _width (aref (JR.lexicalField this 'f_bounds) 0))
        (setf _height (aref (JR.lexicalField this 'f_bounds) 1))
        (unwind-protect (progn
            (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))
            (if (JR.lexicalField this 'f_counter)
                (progn
                (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _x 5)) (JR.i32 (+ _y 5)) (JR.i32 (- _width 10)) (JR.i32 (- _height 10)) #x162944)
                (jm_glyph_5 this _g (JR.lexicalField this 'f_title) (JR.i32 (+ _x 13)) (JR.i32 (+ _y 7)) 32)
                (GDSettingsDialog.jm_text_5 _g (JR.str (JR.lexicalField this 'f_amount)) (JR.i32 (+ _x 51)) (JR.i32 (+ _y (JR.idiv _height 2))) #xffffff)
                (return-from jreturn)))
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _x 15)) (JR.i32 (+ _y 15)) (JR.i32 (- _width 30)) (JR.i32 (- _height 30)) #x18263a)
            (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 30))
            (GDSettingsDialog.jm_text_5 _g (JR.lexicalField this 'f_title) (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 5))) (JR.i32 (+ _y 64)) #xffffff)
            (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))
            (GDSettingsDialog.jm_text_5 _g (JR.concat (JR.concat (JR.concat "Coins " (JR.str (jm_money_1 this "Coins"))) "     Gems ") (JR.str (jm_money_1 this "Gems"))) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y 64)) #xfadb77)
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 13))) (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 14))) (aref (JR.lexicalField this 'f_bounds) 15) (aref (JR.lexicalField this 'f_bounds) 16) #x9b4564)
            (GDSettingsDialog.jm_center_4 _g "X" (JR.i32 (+ (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 13))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 15) 2))) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 14))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 16) 2))))
            (if (> (jm_size_0 (JR.lexicalField this 'f_groups)) 1)
                (progn
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_groups))) do
                        (block jcontinue
                    (setf _tab (JR.i32 (+ (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 9))) (JR.i32 (* _i (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 11) (aref (JR.lexicalField this 'f_bounds) 4))))))))
                    (GDSettingsDialog.jm_box_6 _g _tab (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 10))) (aref (JR.lexicalField this 'f_bounds) 11) (aref (JR.lexicalField this 'f_bounds) 12) (if (= (JR.lexicalField this 'f_page) _i) #x3574aa #x324763))
                    (GDSettingsDialog.jm_center_4 _g (jm_get_1 (JR.lexicalField this 'f_groups) _i) (JR.i32 (+ _tab (JR.idiv (aref (JR.lexicalField this 'f_bounds) 11) 2))) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 10))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 12) 2)))))
                        (setf _i (JR.i32 (+ _i 1))))))))
            (setf _available 0)
            (let* ((jitems (JR.lexicalField this 'f_items)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (not (jm_current_1 this _item))
                    (progn
                    (return-from jcontinue)))
                (setf _index (JR.i32 (- (prog1 _available (setf _available (JR.i32 (+ _available 1)))) (JR.lexicalField this 'f_offset))))
                (if (< _index 0)
                    (progn
                    (return-from jcontinue)))
                (if (>= _index (jm_capacity_0 this))
                    (progn
                    (return-from jbreak)))
                (jm_paintRow_4 this _g _item (JR.i32 (+ _x (jm_left_1 this _index))) (JR.i32 (+ _y (jm_top_1 this _index)))))))))
            (setf _count (jm_visibleCount_0 this))
            (if (> _count (jm_capacity_0 this))
                (progn
                (setf _edge (JR.i32 (- (JR.i32 (+ _x _width)) 61)))
                (GDSettingsDialog.jm_box_6 _g _edge (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 6))) 39 50 #x316eaf)
                (GDSettingsDialog.jm_center_4 _g "^" (JR.i32 (+ _edge 20)) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 6))) 25)))
                (GDSettingsDialog.jm_box_6 _g _edge (JR.i32 (- (JR.i32 (+ _y _height)) 89)) 39 50 #x316eaf)
                (GDSettingsDialog.jm_center_4 _g "v" (JR.i32 (+ _edge 20)) (JR.i32 (- (JR.i32 (+ _y _height)) 64)))
                (GDSettingsDialog.jm_text_5 _g (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (JR.i32 (+ (JR.lexicalField this 'f_offset) 1))) " - ") (JR.str (min _count (JR.i32 (+ (JR.lexicalField this 'f_offset) (jm_capacity_0 this)))))) " / ") (JR.str _count)) (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 5))) (JR.i32 (+ _y 139)) #xb5deff))))
            (progn
            (jm_setFont_1 _g _original)
            (jm_setColor_1 _g _color))))))


(JR.classPackage "GDShopDialog" "org.allbinary.game.canvas")

