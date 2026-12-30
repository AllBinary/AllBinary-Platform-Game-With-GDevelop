#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_STYLE_PLAIN Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_BOLD)])
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_TOP Graphics.jstatic_LEFT)])
(lazy-require ["../../../../org/json/me/JSONObject.rkt" (JSONObject.jclassValue)])
(provide (all-defined-out))

; Original dialog bounds and labels, shared settings by storage name. 
(define GDSettingsDialog%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSettingsDialog")
    (field [f_pause #f])
    (field [f_freeze #f])
    (field [f_save #f])
    (field [f_closeOnEscape #f])
    (field [f_title JR.null])
    (field [f_storage JR.null])
    (field [f_resetLabel JR.null])
    (field [f_bounds JR.null])
    (field [f_buttons JR.null])
    (field [f_rows JR.null])
    (field [f_categories JR.null])
    (field [f_page 0])
    (field [f_selection 0])
    (field [f_first 0])
    (field [f_previousScale 0.0])
    (field [f_lastInput 0])
    (field [f_changed 0])
    (field [f_moved 0])
    (field [f_closed 0])
    (field [f_clicked JR.null])
    (define/public (jm_add_4 _state _item _caption _category)
    (let ([_row JR.null][_shared JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_rows this) (lambda (_row)
                (let/ec jcontinue
            (when (JR.equals (JR.get-field f_id (JR.get-field f_item _row)) (JR.get-field f_id _item))
                (begin
                (jreturn (void))))))))
        (set! _shared (JR.send (JR.get-field f_dialogs _state) jm_register_3 _state this _item))
        (JR.send (JR.get-field f_rows this) jm_add_1 (GDSettingsDialog_Row.jnew_3 _shared _caption _category))
        (when (not (JR.send (JR.get-field f_categories this) jm_contains_1 _category))
            (begin
            (JR.send (JR.get-field f_categories this) jm_add_1 _category))))))
    (define/public (jm_slider_9 _state _id _label _low _high _initial _step _suffix _group)
    (let ()
      (let/ec jreturn
        (JR.send this jm_add_4 _state (GDSettingsDialog_Item.jnew_8 (GDSettingsDialog.jstatic_SLIDER) _id _low _high _step _initial (JR.newArray JR.null 0) _suffix) _label _group))))
    (define/public (jm_toggle_5 _state _id _label _on _group)
    (let ()
      (let/ec jreturn
        (JR.send this jm_add_4 _state (GDSettingsDialog_Item.jnew_8 (GDSettingsDialog.jstatic_TOGGLE) _id 0 1 1 (if _on 1 0) (JR.newArray JR.null 0) "") _label _group))))
    (define/public (jm_choice_6 _state _id _label _values _initial _group)
    (let ([_options JR.null])
      (let/ec jreturn
        (set! _options (JR.split _values ","))
        (JR.send this jm_add_4 _state (GDSettingsDialog_Item.jnew_8 (GDSettingsDialog.jstatic_CHOICE) _id 0 (JR.i32 (- (JR.length _options) 1)) 1 _initial _options "") _label _group))))
    (define/public (jm_describe_2 _id _text)
    (let ([_row JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_rows this) (lambda (_row)
                (let/ec jcontinue
            (when (JR.equals (JR.get-field f_id (JR.get-field f_item _row)) _id)
                (begin
                (JR.set-field! f_description _row _text))))))))))
    (define/public (jm_reset_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rows this) jm_clear_0)
        (JR.send (JR.get-field f_categories this) jm_clear_0)
        (JR.set-field! f_lastInput this (JR.i32 (- 1)))
        (JR.set-field! f_closed this (JR.i32 (- 1)))
        (JR.set-field! f_moved this (JR.i32 (- 1)))
        (JR.set-field! f_changed this (JR.i32 (- 1)))
        (JR.set-field! f_clicked this "")
        (JR.send _layer jm_setVisible_1 #f))))
    (define/public (jm_open_2 _state _layer)
    (let ()
      (let/ec jreturn
        (when (and (not (JR.send _layer jm_isVisible_0)) (JR.get-field f_freeze this))
            (begin
            (JR.set-field! f_previousScale this (JR.get-field f_timeScale _state))
            (JR.set-field! f_timeScale _state 0.0)))
        (when (not (JR.get-field f_pause this))
            (begin
            (JR.set-field! f_active (JR.get-field f_dialogs _state) (JR.get-field f_storage this))))
        (JR.set-field! f_page this 0)
        (JR.set-field! f_selection this 0)
        (JR.set-field! f_first this 0)
        (JR.set-field! f_lastInput this (JR.send _state jm_frameIndex_0))
        (JR.set-field! f_closed this (JR.i32 (- 1)))
        (JR.set-field! f_clicked this "")
        (JR.send _layer jm_setVisible_1 #t))))
    (define/public (jm_close_2 _state _layer)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_freeze this)
            (begin
            (JR.set-field! f_timeScale _state (JR.get-field f_previousScale this))))
        (JR.set-field! f_closed this (JR.send _state jm_frameIndex_0))
        (JR.send _layer jm_setVisible_1 #f))))
    (define/public (jm_page_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_page this)))))
    (define/public (jm_rowCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_rows this) jm_size_0)))))
    (define/public (jm_wasClosed_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_closed this) _frame)))))
    (define/public (jm_moved_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_moved this) _frame)))))
    (define/public (jm_changed_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_changed this) _frame)))))
    (define/public (jm_clicked_1 _name)
    (let ()
      (let/ec jreturn
        (jreturn (and (not (= (string-length _name) 0)) (JR.equalsIgnoreCase (JR.get-field f_clicked this) _name))))))
    (define/public (jm_count_0)
    (let ([_count JR.null][_category JR.null][_row JR.null])
      (let/ec jreturn
        (when (JR.get-field f_pause this)
            (begin
            (jreturn (JR.length (JR.get-field f_buttons this)))))
        (when (JR.send (JR.get-field f_categories this) jm_isEmpty_0)
            (begin
            (jreturn 0)))
        (set! _count 0)
        (set! _category (JR.send (JR.get-field f_categories this) jm_get_1 (JR.get-field f_page this)))
        (let/ec jbreak (JR.forEach (JR.get-field f_rows this) (lambda (_row)
                (let/ec jcontinue
            (when (JR.equals (JR.get-field f_category _row) _category)
                (begin
                (set! _count (JR.i32 (+ _count 1)))))))))
        (jreturn _count))))
    (define/public (jm_row_1 _index)
    (let ([_category JR.null][_current JR.null][_row JR.null])
      (let/ec jreturn
        (set! _category (JR.send (JR.get-field f_categories this) jm_get_1 (JR.get-field f_page this)))
        (set! _current 0)
        (let/ec jbreak (JR.forEach (JR.get-field f_rows this) (lambda (_row)
                (let/ec jcontinue
            (when (and (JR.equals (JR.get-field f_category _row) _category) (= (let ([jvalue _current]) (set! _current (JR.i32 (+ _current 1))) jvalue) _index))
                (begin
                (jreturn _row)))))))
        (raise (JR.newException "IndexOutOfBoundsException" (JR.concat "Settings row " (JR.str _index)))))))
    (define/public (jm_capacity_0)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_pause this)
            (begin
            (jreturn (JR.length (JR.get-field f_buttons this)))))
        (jreturn (max 1 (JR.idiv (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 22) (vector-ref (JR.get-field f_bounds this) 2))) (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 6) (vector-ref (JR.get-field f_bounds this) 2)))))))))
    (define/public (jm_top_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 4) (JR.i32 (* (JR.i32 (- _index (JR.get-field f_first this))) (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 6) (vector-ref (JR.get-field f_bounds this) 2)))))))))))
    (define/public (jm_adjust_3 _state _item _desired)
    (let ([_previous JR.null])
      (let/ec jreturn
        (set! _previous (JR.get-field f_value _item))
        (JR.send _item jm_assign_1 _desired)
        (when (not (= _previous (JR.get-field f_value _item)))
            (begin
            (JR.set-field! f_changed this (JR.send _state jm_frameIndex_0))
            (JR.send (JR.get-field f_dialogs _state) jm_write_3 _state this _item))))))
    (define/public (jm_select_2 _state _index)
    (let ()
      (let/ec jreturn
        (when (not (= (JR.get-field f_selection this) _index))
            (begin
            (JR.set-field! f_moved this (JR.send _state jm_frameIndex_0))))
        (JR.set-field! f_selection this _index)
        (JR.set-field! f_first this (max 0 (min (JR.get-field f_first this) _index)))
        (when (>= _index (JR.i32 (+ (JR.get-field f_first this) (JR.send this jm_capacity_0))))
            (begin
            (JR.set-field! f_first this (JR.i32 (+ (JR.i32 (- _index (JR.send this jm_capacity_0))) 1))))))))
    (define/public (jm_input_2 _state _layer)
    (let ([_frame JR.null][_px JR.null][_py JR.null][_row JR.null][_requested JR.null][_count JR.null][_left JR.null][_width JR.null][_hit JR.null][_i JR.null][_confirm JR.null][_previous JR.null][_next JR.null][_item JR.null][_sliderLeft JR.null][_fraction JR.null][_step JR.null][_size JR.null])
      (let/ec jreturn
        (set! _frame (JR.send _state jm_frameIndex_0))
        (when (= (JR.get-field f_lastInput this) _frame)
            (begin
            (jreturn (void))))
        (JR.set-field! f_lastInput this _frame)
        (JR.set-field! f_clicked this "")
        (when (not (JR.send _layer jm_isVisible_0))
            (begin
            (jreturn (void))))
        (set! _px (JR.send _state jm_dialogCoordinate_2 _layer #t))
        (set! _py (JR.send _state jm_dialogCoordinate_2 _layer #f))
        (when (or (and (JR.get-field f_closeOnEscape this) (JR.send _state jm_justPressed_1 "Escape")) (and (not (JR.get-field f_pause this)) (GDSettingsDialog.jm_contains_4 (JR.get-field f_bounds this) 11 _px _py)))
            (begin
            (JR.send this jm_close_2 _state _layer)
            (jreturn (void))))
        (when (not (JR.get-field f_pause this))
            (begin
            (when (GDSettingsDialog.jm_contains_4 (JR.get-field f_bounds this) 15 _px _py)
                (begin
                (let/ec jbreak (JR.forEach (JR.get-field f_rows this) (lambda (_row)
                        (let/ec jcontinue
                    (JR.send this jm_adjust_3 _state (JR.get-field f_item _row) (JR.get-field f_initial (JR.get-field f_item _row)))))))
                (jreturn (void))))
            (when (and (and (and (> (JR.send (JR.get-field f_categories this) jm_size_0) 1) (>= _py (vector-ref (JR.get-field f_bounds this) 8))) (< _py (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 8) (vector-ref (JR.get-field f_bounds this) 10))))) (>= _px (vector-ref (JR.get-field f_bounds this) 7)))
                (begin
                (set! _requested (JR.idiv (JR.i32 (- _px (vector-ref (JR.get-field f_bounds this) 7))) (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 9) (vector-ref (JR.get-field f_bounds this) 2)))))
                (when (and (< _requested (JR.send (JR.get-field f_categories this) jm_size_0)) (not (= _requested (JR.get-field f_page this))))
                    (begin
                    (JR.set-field! f_page this _requested)
                    (JR.set-field! f_first this 0)
                    (JR.set-field! f_selection this 0)
                    (JR.set-field! f_moved this _frame)))
                (jreturn (void))))))
        (set! _count (JR.send this jm_count_0))
        (when (= _count 0)
            (begin
            (jreturn (void))))
        (when (or (JR.send _state jm_justPressed_1 "Up") (JR.send _state jm_justPressed_1 "w"))
            (begin
            (JR.send this jm_select_2 _state (JR.irem (JR.i32 (- (JR.i32 (+ (JR.get-field f_selection this) _count)) 1)) _count))))
        (when (or (JR.send _state jm_justPressed_1 "Down") (JR.send _state jm_justPressed_1 "s"))
            (begin
            (JR.send this jm_select_2 _state (JR.irem (JR.i32 (+ (JR.get-field f_selection this) 1)) _count))))
        (set! _left (vector-ref (JR.get-field f_bounds this) 3))
        (set! _width (vector-ref (JR.get-field f_bounds this) 5))
        (set! _hit #f)
        (when (and (>= _px _left) (< _px (JR.i32 (+ _left _width))))
            (begin
            (begin
                (set! _i (JR.get-field f_first this))
                (let/ec jbreak (let jloop () (when (< _i (min _count (JR.i32 (+ (JR.get-field f_first this) (JR.send this jm_capacity_0)))))
                    (let/ec jcontinue
                (when (and (>= _py (JR.send this jm_top_1 _i)) (< _py (JR.i32 (+ (JR.send this jm_top_1 _i) (vector-ref (JR.get-field f_bounds this) 6)))))
                    (begin
                    (JR.send this jm_select_2 _state _i)
                    (set! _hit #t)
                    (jbreak (void)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
        (set! _confirm (or (JR.send _state jm_justPressed_1 "Return") (JR.send _state jm_justPressed_1 "Space")))
        (when (JR.get-field f_pause this)
            (begin
            (when (or _hit _confirm)
                (begin
                (JR.set-field! f_clicked this (vector-ref (JR.get-field f_buttons this) (JR.get-field f_selection this)))
                (JR.send this jm_close_2 _state _layer)))
            (jreturn (void))))
        (set! _previous (or (JR.send _state jm_justPressed_1 "Left") (JR.send _state jm_justPressed_1 "a")))
        (set! _next (or (JR.send _state jm_justPressed_1 "Right") (JR.send _state jm_justPressed_1 "d")))
        (when (and (and (and (not _hit) (not _previous)) (not _next)) (not _confirm))
            (begin
            (jreturn (void))))
        (set! _item (JR.get-field f_item (JR.send this jm_row_1 (JR.get-field f_selection this))))
        (if (= (JR.get-field f_kind _item) (GDSettingsDialog.jstatic_TOGGLE))
            (begin
            (JR.send this jm_adjust_3 _state _item (if (>= (JR.get-field f_value _item) 0.5) 0 1)))
            (if (= (JR.get-field f_kind _item) (GDSettingsDialog.jstatic_CHOICE))
            (begin
            (set! _step (if (or _previous (and _hit (< _px (JR.i32 (+ _left (JR.idiv (JR.i32 (* _width 3)) 5)))))) (JR.i32 (- 1)) 1))
            (set! _size (JR.length (JR.get-field f_choices _item)))
            (when (> _size 0)
                (begin
                (JR.send this jm_adjust_3 _state _item (JR.irem (JR.i32 (+ (JR.i32 (+ (JR.castIntegral 'INT (JR.get-field f_value _item)) _size)) _step)) _size)))))
            (if _hit
            (begin
            (set! _sliderLeft (JR.i32 (+ _left (JR.idiv _width 2))))
            (set! _fraction (JR.fdiv (JR.toDouble (JR.i32 (- _px _sliderLeft))) (JR.toDouble (max 1 (JR.i32 (- (JR.idiv _width 2) 100))))))
            (JR.send this jm_adjust_3 _state _item (+ (JR.get-field f_low _item) (JR.i32 (* (- (JR.get-field f_high _item) (JR.get-field f_low _item)) (max 0 (min 1 _fraction)))))))
            (when (not _confirm)
            (begin
            (JR.send this jm_adjust_3 _state _item (+ (JR.get-field f_value _item) (if _previous (- (JR.get-field f_step _item)) (JR.get-field f_step _item))))))))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_original JR.null][_color JR.null][_width JR.null][_height JR.null][_accent JR.null][_left JR.null][_i JR.null][_w JR.null][_h JR.null][_top JR.null][_middle JR.null][_row JR.null][_item JR.null][_track JR.null][_range JR.null][_fill JR.null])
      (let/ec jreturn
        (set! _original (JR.send _graphics jm_getFont_0))
        (set! _color (JR.send _graphics jm_getColor_0))
        (set! _width (vector-ref (JR.get-field f_bounds this) 0))
        (set! _height (vector-ref (JR.get-field f_bounds this) 1))
        (set! _accent (if (JR.get-field f_pause this) #x9959ba #x316eaf))
        (dynamic-wind void (lambda () (begin
            (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x 16)) (JR.i32 (+ _y 16)) (JR.i32 (- _width 32)) (JR.i32 (- _height 32)) #x172640)
            (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 30))
            (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_title this) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y 58)))
            (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))
            (when (not (JR.get-field f_pause this))
                (begin
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 11))) (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 12))) (vector-ref (JR.get-field f_bounds this) 13) (vector-ref (JR.get-field f_bounds this) 14) #x953a64)
                (GDSettingsDialog.jm_center_4 _graphics "X" (JR.i32 (+ (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 11))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 13) 2))) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 12))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 14) 2))))
                (when (> (JR.send (JR.get-field f_categories this) jm_size_0) 1)
                    (begin
                    (begin
                        (set! _i 0)
                        (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_categories this) jm_size_0))
                            (let/ec jcontinue
                        (set! _left (JR.i32 (+ (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 7))) (JR.i32 (* _i (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 9) (vector-ref (JR.get-field f_bounds this) 2))))))))
                        (GDSettingsDialog.jm_box_6 _graphics _left (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 8))) (vector-ref (JR.get-field f_bounds this) 9) (vector-ref (JR.get-field f_bounds this) 10) (if (= _i (JR.get-field f_page this)) _accent #x324763))
                        (GDSettingsDialog.jm_center_4 _graphics (JR.send (JR.get-field f_categories this) jm_get_1 _i) (JR.i32 (+ _left (JR.idiv (vector-ref (JR.get-field f_bounds this) 9) 2))) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 8))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 10) 2)))))
                            (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 15))) (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 16))) (vector-ref (JR.get-field f_bounds this) 17) (vector-ref (JR.get-field f_bounds this) 18) #x804666)
                (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_resetLabel this) (JR.i32 (+ (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 15))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 17) 2))) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 16))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 18) 2))))
                (when (and (and (> (JR.send this jm_count_0) 0) (not (JR.send (JR.get-field f_description (JR.send this jm_row_1 (JR.get-field f_selection this))) jm_isEmpty_0))) (> _width 700))
                    (begin
                    (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) 18))
                    (GDSettingsDialog.jm_text_5 _graphics (JR.get-field f_description (JR.send this jm_row_1 (JR.get-field f_selection this))) (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 15))) (vector-ref (JR.get-field f_bounds this) 17))) 14)) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 16))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 18) 2))) #xbbcde4)
                    (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))))))
            (set! _left (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 3))))
            (set! _w (vector-ref (JR.get-field f_bounds this) 5))
            (set! _h (vector-ref (JR.get-field f_bounds this) 6))
            (begin
                (set! _i (JR.get-field f_first this))
                (let/ec jbreak (let jloop () (when (< _i (min (JR.send this jm_count_0) (JR.i32 (+ (JR.get-field f_first this) (JR.send this jm_capacity_0)))))
                    (let/ec jcontinue
                (set! _top (JR.i32 (+ _y (JR.send this jm_top_1 _i))))
                (set! _middle (JR.i32 (+ _top (JR.idiv _h 2))))
                (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h (if (= _i (JR.get-field f_selection this)) _accent #x2a415e))
                (if (JR.get-field f_pause this)
                    (begin
                    (GDSettingsDialog.jm_center_4 _graphics (vector-ref (JR.get-field f_buttons this) _i) (JR.i32 (+ _left (JR.idiv _w 2))) _middle))
                    (begin
                    (set! _row (JR.send this jm_row_1 _i))
                    (set! _item (JR.get-field f_item _row))
                    (GDSettingsDialog.jm_text_5 _graphics (JR.get-field f_caption _row) (JR.i32 (+ _left 16)) _middle #xffffff)
                    (if (= (JR.get-field f_kind _item) (GDSettingsDialog.jstatic_SLIDER))
                        (begin
                        (set! _track (JR.i32 (+ _left (JR.idiv _w 2))))
                        (set! _range (JR.i32 (- (JR.idiv _w 2) 100)))
                        (set! _fill (JR.castIntegral 'INT (JR.round JR.d2i (JR.idiv (JR.i32 (* _range (- (JR.get-field f_value _item) (JR.get-field f_low _item)))) (max 0.000001 (- (JR.get-field f_high _item) (JR.get-field f_low _item)))))))
                        (GDSettingsDialog.jm_box_6 _graphics _track (JR.i32 (- _middle 4)) _range 8 #x101c2b)
                        (when (> _fill 0)
                            (begin
                            (GDSettingsDialog.jm_box_6 _graphics _track (JR.i32 (- _middle 4)) _fill 8 #x88d9ed)))
                        (JR.send _graphics jm_setColor_1 (JR.i32 #xffffffff))
                        (JR.send _graphics jm_fillArc_6 (JR.i32 (- (JR.i32 (+ _track _fill)) 8)) (JR.i32 (- _middle 8)) 16 16 0 360)
                        (GDSettingsDialog.jm_center_4 _graphics (JR.send _item jm_label_0) (JR.i32 (- (JR.i32 (+ _left _w)) 51)) _middle))
                        (if (= (JR.get-field f_kind _item) (GDSettingsDialog.jstatic_TOGGLE))
                        (begin
                        (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (- (JR.i32 (+ _left _w)) 108)) (JR.i32 (+ _top 14)) 90 (JR.i32 (- _h 28)) (if (>= (JR.get-field f_value _item) 0.5) #x267958 #x536079))
                        (GDSettingsDialog.jm_center_4 _graphics (JR.send _item jm_label_0) (JR.i32 (- (JR.i32 (+ _left _w)) 63)) _middle))
                        (begin
                        (GDSettingsDialog.jm_center_4 _graphics (JR.concat (JR.concat "<  " (JR.str (JR.send _item jm_label_0))) "  >") (JR.i32 (+ _left (JR.idiv (JR.i32 (* 3 _w)) 4))) _middle)))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
            (lambda ()
            (JR.send _graphics jm_setFont_1 _original)
            (JR.send _graphics jm_setColor_1 _color))))))))
(define (GDSettingsDialog.jclassValue) GDSettingsDialog%)
(JR.registerType "GDSettingsDialog" GDSettingsDialog%)

(define GDSettingsDialog.jcell_EMPTY 'jnone)
(define (GDSettingsDialog.jstatic_EMPTY)
  (when (eq? GDSettingsDialog.jcell_EMPTY 'jnone) (set! GDSettingsDialog.jcell_EMPTY (GDSettingsDialog.jnew_9 #f #f #f #f "" "" "" (JR.newTypedArray #\I 0 0) (JR.newArray JR.null 0))))
  GDSettingsDialog.jcell_EMPTY)
(define (GDSettingsDialog.jsetstatic_EMPTY value) (set! GDSettingsDialog.jcell_EMPTY value))

(define GDSettingsDialog.jcell_SLIDER 'jnone)
(define (GDSettingsDialog.jstatic_SLIDER)
  (when (eq? GDSettingsDialog.jcell_SLIDER 'jnone) (set! GDSettingsDialog.jcell_SLIDER 0))
  GDSettingsDialog.jcell_SLIDER)
(define (GDSettingsDialog.jsetstatic_SLIDER value) (set! GDSettingsDialog.jcell_SLIDER value))

(define GDSettingsDialog.jcell_TOGGLE 'jnone)
(define (GDSettingsDialog.jstatic_TOGGLE)
  (when (eq? GDSettingsDialog.jcell_TOGGLE 'jnone) (set! GDSettingsDialog.jcell_TOGGLE 1))
  GDSettingsDialog.jcell_TOGGLE)
(define (GDSettingsDialog.jsetstatic_TOGGLE value) (set! GDSettingsDialog.jcell_TOGGLE value))

(define GDSettingsDialog.jcell_CHOICE 'jnone)
(define (GDSettingsDialog.jstatic_CHOICE)
  (when (eq? GDSettingsDialog.jcell_CHOICE 'jnone) (set! GDSettingsDialog.jcell_CHOICE 2))
  GDSettingsDialog.jcell_CHOICE)
(define (GDSettingsDialog.jsetstatic_CHOICE value) (set! GDSettingsDialog.jcell_CHOICE value))

(define (GDSettingsDialog.jinit_9 this _pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons)
    
    
    
    
    
    
    
    
    
    (set-field! f_rows this (ArrayList.jnew_0))
    (set-field! f_categories this (ArrayList.jnew_0))
    
    
    
    (set-field! f_previousScale this 1.0)
    (set-field! f_lastInput this (JR.i32 (- 1)))
    (set-field! f_changed this (JR.i32 (- 1)))
    (set-field! f_moved this (JR.i32 (- 1)))
    (set-field! f_closed this (JR.i32 (- 1)))
    (set-field! f_clicked this "")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pause this _pause)
        (JR.set-field! f_freeze this _freeze)
        (JR.set-field! f_save this _save)
        (JR.set-field! f_closeOnEscape this _closeOnEscape)
        (JR.set-field! f_title this _title)
        (JR.set-field! f_storage this _storage)
        (JR.set-field! f_resetLabel this _resetLabel)
        (JR.set-field! f_bounds this _bounds)
        (JR.set-field! f_buttons this _buttons))))
(define (GDSettingsDialog.jnew_9 _pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons)
  (define this (new GDSettingsDialog% [jclass "GDSettingsDialog"]))
  (GDSettingsDialog.jinit_9 this _pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons)
  this)

(define (GDSettingsDialog.jm_contains_4 _bounds _offset _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (and (and (and (>= _x (vector-ref _bounds _offset)) (>= _y (vector-ref _bounds (JR.i32 (+ _offset 1))))) (< _x (JR.i32 (+ (vector-ref _bounds _offset) (vector-ref _bounds (JR.i32 (+ _offset 2))))))) (< _y (JR.i32 (+ (vector-ref _bounds (JR.i32 (+ _offset 1))) (vector-ref _bounds (JR.i32 (+ _offset 3)))))))))))

(define (GDSettingsDialog.jm_box_6 _g _left _top _w _h _color)
    (let ()
      (let/ec jreturn
        (when (or (<= _w 0) (<= _h 0))
            (begin
            (jreturn (void))))
        (JR.send _g jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) _color))
        (when (or (< _w 12) (< _h 12))
            (begin
            (JR.send _g jm_fillRect_4 _left _top _w _h)
            (jreturn (void))))
        (JR.send _g jm_fillRect_4 _left (JR.i32 (+ _top 4)) _w (JR.i32 (- _h 8)))
        (JR.send _g jm_fillRect_4 (JR.i32 (+ _left 1)) (JR.i32 (+ _top 2)) (JR.i32 (- _w 2)) 2)
        (JR.send _g jm_fillRect_4 (JR.i32 (+ _left 1)) (JR.i32 (- (JR.i32 (+ _top _h)) 4)) (JR.i32 (- _w 2)) 2)
        (JR.send _g jm_fillRect_4 (JR.i32 (+ _left 2)) (JR.i32 (+ _top 1)) (JR.i32 (- _w 4)) 1)
        (JR.send _g jm_fillRect_4 (JR.i32 (+ _left 2)) (JR.i32 (- (JR.i32 (+ _top _h)) 2)) (JR.i32 (- _w 4)) 1)
        (JR.send _g jm_fillRect_4 (JR.i32 (+ _left 4)) _top (JR.i32 (- _w 8)) 1)
        (JR.send _g jm_fillRect_4 (JR.i32 (+ _left 4)) (JR.i32 (- (JR.i32 (+ _top _h)) 1)) (JR.i32 (- _w 8)) 1))))

(define (GDSettingsDialog.jm_text_5 _g _label _left _middle _color)
    (let ()
      (let/ec jreturn
        (JR.send _g jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) _color))
        (JR.send _g jm_drawString_4 _label _left (JR.i32 (- _middle (JR.idiv (JR.send (JR.send _g jm_getFont_0) jm_getHeight_0) 2))) (bitwise-ior (Graphics.jstatic_TOP) (Graphics.jstatic_LEFT))))))

(define (GDSettingsDialog.jm_center_4 _g _label _x _middle)
    (let ()
      (let/ec jreturn
        (GDSettingsDialog.jm_text_5 _g _label (JR.i32 (- _x (JR.idiv (JR.send (JR.send _g jm_getFont_0) jm_stringWidth_1 _label) 2))) _middle #xffffff))))

(define GDSettingsDialog_Values%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSettingsDialog_Values")
    (field [f_settings JR.null])
    (field [f_active JR.null])
    (field [f_client JR.null])
    (define/public (jm_bind_1 _client)
    (let ()
      (let/ec jreturn
            (JR.set-field! f_client this _client))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_settings this) jm_clear_0)
            (JR.set-field! f_active this ""))))
    (define/public (jm_register_3 _state _dialog _item)
    (let ([_key JR.null][_record JR.null][_entry JR.null][_number JR.null])
      (let/ec jreturn
            (JR.set-field! f_active this (JR.get-field f_storage _dialog))
            (set! _key (JR.concat (JR.concat (JR.get-field f_active this) "/") (JR.get-field f_id _item)))
            (when (JR.send (JR.get-field f_settings this) jm_containsKey_1 _key)
                (begin
                (jreturn (JR.send (JR.get-field f_settings this) jm_get_1 _key))))
            (when (and (JR.get-field f_save _dialog) (not (= (string-length (JR.get-field f_active this)) 0)))
                (begin
                (set! _record (JR.send _state jm_load_3 (JR.get-field f_active this) (JR.get-field f_client this) #t))
                (when (JR.send _record jm_has_1 (JR.get-field f_id _item))
                    (begin
                    (set! _entry (JR.send _record jm_get_1 (JR.get-field f_id _item)))
                    (set! _number (if (is-a? _entry (JSONObject.jclassValue)) (JR.send _entry jm_get_1 "value") _entry))
                    (JR.send _item jm_assign_1 (Double.jm_parseDouble_1 (JR.toString _number)))))))
            (JR.send (JR.get-field f_settings this) jm_put_2 _key _item)
            (jreturn _item))))
    (define/public (jm_write_3 _state _dialog _item)
    (let ()
      (let/ec jreturn
            (JR.set-field! f_active this (JR.get-field f_storage _dialog))
            (when (and (JR.get-field f_save _dialog) (not (= (string-length (JR.get-field f_active this)) 0)))
                (begin
                (JR.send _state jm_storeValue_5 (JR.get-field f_active this) (JR.send _state jm_load_3 (JR.get-field f_active this) (JR.get-field f_client this) #f) (JR.get-field f_id _item) (JR.get-field f_value _item) (JR.get-field f_client this)))))))
    (define/public (jm_number_1 _id)
    (let ([_key JR.null])
      (let/ec jreturn
            (set! _key (JR.concat (JR.concat (JR.get-field f_active this) "/") _id))
            (jreturn (if (JR.send (JR.get-field f_settings this) jm_containsKey_1 _key) (JR.get-field f_value (JR.send (JR.get-field f_settings this) jm_get_1 _key)) 0)))))
    (define/public (jm_label_1 _id)
    (let ([_key JR.null])
      (let/ec jreturn
            (set! _key (JR.concat (JR.concat (JR.get-field f_active this) "/") _id))
            (jreturn (if (JR.send (JR.get-field f_settings this) jm_containsKey_1 _key) (JR.send (JR.send (JR.get-field f_settings this) jm_get_1 _key) jm_label_0) "")))))))
(define (GDSettingsDialog_Values.jclassValue) GDSettingsDialog_Values%)
(JR.registerType "GDSettingsDialog_Values" GDSettingsDialog_Values%)

(define (GDSettingsDialog_Values.jinit_0 this)
        (set-field! f_settings this (HashMap.jnew_0))
        (set-field! f_active this "")
        
  (void))
(define (GDSettingsDialog_Values.jnew_0)
  (define this (new GDSettingsDialog_Values% [jclass "GDSettingsDialog_Values"]))
  (GDSettingsDialog_Values.jinit_0 this)
  this)


(define GDSettingsDialog_Item%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSettingsDialog_Item")
    (field [f_kind 0])
    (field [f_id JR.null])
    (field [f_low 0.0])
    (field [f_high 0.0])
    (field [f_step 0.0])
    (field [f_initial 0.0])
    (field [f_choices JR.null])
    (field [f_suffix JR.null])
    (field [f_value 0.0])
    (define/public (jm_assign_1 _requested)
    (let ([_snapped JR.null])
      (let/ec jreturn
            (set! _snapped (+ (JR.get-field f_low this) (* (JR.round JR.d2l (JR.fdiv (- _requested (JR.get-field f_low this)) (JR.get-field f_step this))) (JR.get-field f_step this))))
            (JR.set-field! f_value this (max (JR.get-field f_low this) (min (JR.get-field f_high this) (/ (JR.round JR.d2l (* _snapped 1000000.0)) 1000000.0)))))))
    (define/public (jm_label_0)
    (let ()
      (let/ec jreturn
            (when (= (JR.get-field f_kind this) (GDSettingsDialog.jstatic_TOGGLE))
                (begin
                (jreturn (if (>= (JR.get-field f_value this) 0.5) "On" "Off"))))
            (when (and (= (JR.get-field f_kind this) (GDSettingsDialog.jstatic_CHOICE)) (> (JR.length (JR.get-field f_choices this)) 0))
                (begin
                (jreturn (JR.send (vector-ref (JR.get-field f_choices this) (JR.castIntegral 'INT (JR.get-field f_value this))) jm_trim_0))))
            (jreturn (JR.concat (JR.str (if (= (JR.get-field f_value this) (JR.toDouble (JR.castIntegral 'LONG (JR.get-field f_value this)))) (JR.str (JR.castIntegral 'LONG (JR.get-field f_value this))) (JR.float (JR.get-field f_value this)))) (JR.get-field f_suffix this))))))))
(define (GDSettingsDialog_Item.jclassValue) GDSettingsDialog_Item%)
(JR.registerType "GDSettingsDialog_Item" GDSettingsDialog_Item%)

(define (GDSettingsDialog_Item.jinit_8 this _kind _id _low _high _step _initial _choices _suffix)
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_kind this _kind)
            (JR.set-field! f_id this _id)
            (JR.set-field! f_low this _low)
            (JR.set-field! f_high this (max _low _high))
            (JR.set-field! f_step this (if (> _step 0.0) _step (JR.toDouble 1)))
            (JR.set-field! f_initial this _initial)
            (JR.set-field! f_choices this _choices)
            (JR.set-field! f_suffix this _suffix)
            (JR.send this jm_assign_1 _initial))))
(define (GDSettingsDialog_Item.jnew_8 _kind _id _low _high _step _initial _choices _suffix)
  (define this (new GDSettingsDialog_Item% [jclass "GDSettingsDialog_Item"]))
  (GDSettingsDialog_Item.jinit_8 this _kind _id _low _high _step _initial _choices _suffix)
  this)


(define GDSettingsDialog_Row%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSettingsDialog_Row")
    (field [f_item JR.null])
    (field [f_caption JR.null])
    (field [f_category JR.null])
    (field [f_description JR.null])))
(define (GDSettingsDialog_Row.jclassValue) GDSettingsDialog_Row%)
(JR.registerType "GDSettingsDialog_Row" GDSettingsDialog_Row%)

(define (GDSettingsDialog_Row.jinit_3 this _item _caption _category)
        
        
        
        (set-field! f_description this "")
    (let ()
      (let/ec jreturn
            (JR.set-field! f_item this _item)
            (JR.set-field! f_caption this _caption)
            (JR.set-field! f_category this _category))))
(define (GDSettingsDialog_Row.jnew_3 _item _caption _category)
  (define this (new GDSettingsDialog_Row% [jclass "GDSettingsDialog_Row"]))
  (GDSettingsDialog_Row.jinit_3 this _item _caption _category)
  this)




