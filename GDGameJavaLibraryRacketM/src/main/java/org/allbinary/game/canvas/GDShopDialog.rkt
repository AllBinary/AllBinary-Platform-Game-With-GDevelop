#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_BOLD)])
(lazy-require ["../../../../org/json/me/JSONObject.rkt" (JSONObject.jnew_0 JSONObject.jnew_1)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jm_box_6 GDSettingsDialog.jm_center_4 GDSettingsDialog.jm_text_5)])
(provide (all-defined-out))

; An in-memory inventory and dialog for game tokens, with no payment or network API. 
(define GDShopDialog%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDShopDialog")
    (field [f_items JR.null])
    (field [f_groups JR.null])
    (field [f_byId JR.null])
    (field [f_equipped JR.null])
    (field [f_balances JR.null])
    (field [f_icons JR.null])
    (field [f_bounds JR.null])
    (field [f_title JR.null])
    (field [f_counter #f])
    (field [f_autoEquip #f])
    (field [f_page 0])
    (field [f_offset 0])
    (field [f_amount 0])
    (field [f_last 0])
    (field [f_closed 0])
    (field [f_bought JR.null])
    (field [f_failure JR.null])
    (define/public (jm_icon_2 _key _texture)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_icons this) jm_put_2 _key _texture))))
    (define/public (jm_money_1 _currency)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_balances this) jm_getOrDefault_2 _currency 0)))))
    (define/public (jm_amount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_amount this)))))
    (define/public (jm_count_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_items this) jm_size_0)))))
    (define/public (jm_level_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_byId this) jm_containsKey_1 _id) (JR.get-field f_level (JR.send (JR.get-field f_byId this) jm_get_1 _id)) 0)))))
    (define/public (jm_image_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_byId this) jm_containsKey_1 _id) (JR.get-field f_icon (JR.send (JR.get-field f_byId this) jm_get_1 _id)) "")))))
    (define/public (jm_equipped_1 _group)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_equipped this) jm_getOrDefault_2 _group "")))))
    (define/public (jm_failure_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_failure this)))))
    (define/public (jm_bought_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bought this)))))
    (define/public (jm_closed_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_closed this) _frame)))))
    (define/public (jm_known_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_byId this) jm_containsKey_1 _id)))))
    (define/public (jm_item_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_byId this) jm_get_1 _id)))))
    (define/public (jm_money_2 _currency _total)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_balances this) jm_put_2 _currency (max 0 _total)))))
    (define/public (jm_amount_1 _total)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_amount this (max 0 _total)))))
    (define/public (jm_reset_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_items this) jm_clear_0)
        (JR.send (JR.get-field f_groups this) jm_clear_0)
        (JR.send (JR.get-field f_byId this) jm_clear_0)
        (JR.send (JR.get-field f_equipped this) jm_clear_0)
        (JR.send (JR.get-field f_balances this) jm_clear_0)
        (JR.set-field! f_amount this 0)
        (JR.set-field! f_closed this (JR.i32 (- 1)))
        (JR.set-field! f_last this (JR.i32 (- 1)))
        (JR.set-field! f_bought this "")
        (JR.set-field! f_failure this "")
        (JR.send _layer jm_setVisible_1 (JR.get-field f_counter this)))))
    (define/public (jm_add_6 _id _title _description _price _icon _category)
    (let ([_item JR.null])
      (let/ec jreturn
        (when (or (= (string-length _id) 0) (JR.send (JR.get-field f_byId this) jm_containsKey_1 _id))
            (begin
            (jreturn (void))))
        (set! _item (GDShopDialog_Item.jnew_6 _id _title _description _price _icon _category))
        (JR.send (JR.get-field f_items this) jm_add_1 _item)
        (JR.send (JR.get-field f_byId this) jm_put_2 _id _item)
        (when (not (JR.send (JR.get-field f_groups this) jm_contains_1 _category))
            (begin
            (JR.send (JR.get-field f_groups this) jm_add_1 _category))))))
    (define/public (jm_equip_1 _item)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_equip _item) (> (JR.get-field f_level _item) 0))
            (begin
            (JR.send (JR.get-field f_equipped this) jm_put_2 (JR.get-field f_category _item) (JR.get-field f_id _item)))))))
    (define/public (jm_save_0)
    (let ([_data JR.null][_state JR.null][_item JR.null])
      (let/ec jreturn
        (set! _data (JSONObject.jnew_0))
        (let/ec jbreak (JR.forEach (JR.get-field f_items this) (lambda (_item)
                (let/ec jcontinue
            (when (<= (JR.get-field f_level _item) 0)
                (begin
                (jcontinue (void))))
            (set! _state (JSONObject.jnew_0))
            (JR.send _state jm_put_2 "level" (JR.get-field f_level _item))
            (JR.send _state jm_put_2 "equipped" (JR.equals (JR.get-field f_id _item) (JR.send this jm_equipped_1 (JR.get-field f_category _item))))
            (JR.send _data jm_put_2 (JR.get-field f_id _item) _state)))))
        (jreturn (JR.send _data jm_toString_0)))))
    (define/public (jm_load_1 _saved)
    (let ([_data JR.null][_fields JR.null][_item JR.null])
      (let/ec jreturn
        (when (= (string-length _saved) 0)
            (begin
            (jreturn (void))))
        (set! _data (JSONObject.jnew_1 _saved))
        (let/ec jbreak (JR.forEach (JR.get-field f_items this) (lambda (_item)
                (let/ec jcontinue
            (when (not (JR.send _data jm_has_1 (JR.get-field f_id _item)))
                (begin
                (jcontinue (void))))
            (set! _fields (JR.send _data jm_getJSONObject_1 (JR.get-field f_id _item)))
            (JR.set-field! f_level _item (max 0 (JR.send _fields jm_getInt_1 "level")))
            (when (JR.send _fields jm_getBoolean_1 "equipped")
                (begin
                (JR.send this jm_equip_1 _item))))))))))
    (define/public (jm_open_2 _layer _frame)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_page this 0)
        (JR.set-field! f_offset this 0)
        (JR.set-field! f_bought this "")
        (JR.set-field! f_failure this "")
        (JR.set-field! f_last this _frame)
        (JR.set-field! f_closed this (JR.i32 (- 1)))
        (JR.send _layer jm_setVisible_1 #t))))
    (define/public (jm_spendTokens_1 _item)
    (let ([_funds JR.null][_price JR.null])
      (let/ec jreturn
        (when (JR.get-field f_locked _item)
            (begin
            (JR.set-field! f_failure this "Locked")
            (jreturn (void))))
        (when (JR.send _item jm_maxed_0)
            (begin
            (if (JR.get-field f_equip _item)
                (begin
                (JR.send this jm_equip_1 _item))
                (begin
                (JR.set-field! f_failure this "MaxLevel")))
            (jreturn (void))))
        (set! _funds (JR.send this jm_money_1 (JR.get-field f_currency _item)))
        (set! _price (JR.send _item jm_price_0))
        (when (< _funds _price)
            (begin
            (JR.set-field! f_failure this "NotEnoughMoney")
            (jreturn (void))))
        (JR.send this jm_money_2 (JR.get-field f_currency _item) (JR.i32 (- _funds _price)))
        (JR.update! (JR.get-field f_level _item) jold (JR.i32 (+ jold 1)))
        (when (JR.get-field f_autoEquip this)
            (begin
            (JR.send this jm_equip_1 _item)))
        (JR.set-field! f_bought this (JR.get-field f_id _item)))))
    (define/public (jm_current_1 _item)
    (let ()
      (let/ec jreturn
        (jreturn (or (JR.send (JR.get-field f_groups this) jm_isEmpty_0) (JR.equals (JR.send (JR.get-field f_groups this) jm_get_1 (JR.get-field f_page this)) (JR.get-field f_category _item)))))))
    (define/public (jm_columns_0)
    (let ()
      (let/ec jreturn
        (jreturn (max 1 (vector-ref (JR.get-field f_bounds this) 2))))))
    (define/public (jm_rowHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (> (JR.send this jm_columns_0) 1) (min (vector-ref (JR.get-field f_bounds this) 8) (JR.idiv (JR.i32 (- (vector-ref (JR.get-field f_bounds this) 20) (vector-ref (JR.get-field f_bounds this) 3))) 2)) (vector-ref (JR.get-field f_bounds this) 8))))))
    (define/public (jm_capacity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (* (JR.send this jm_columns_0) (max 1 (JR.idiv (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 20) (vector-ref (JR.get-field f_bounds this) 3))) (JR.i32 (+ (JR.send this jm_rowHeight_0) (vector-ref (JR.get-field f_bounds this) 3)))))))))))
    (define/public (jm_left_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 5) (JR.i32 (* (JR.irem _index (JR.send this jm_columns_0)) (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 7) (vector-ref (JR.get-field f_bounds this) 4)))))))))))
    (define/public (jm_top_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 6) (JR.i32 (* (JR.idiv _index (JR.send this jm_columns_0)) (JR.i32 (+ (JR.send this jm_rowHeight_0) (vector-ref (JR.get-field f_bounds this) 3)))))))))))
    (define/public (jm_visibleCount_0)
    (let ([_size JR.null][_item JR.null])
      (let/ec jreturn
        (set! _size 0)
        (let/ec jbreak (JR.forEach (JR.get-field f_items this) (lambda (_item)
                (let/ec jcontinue
            (when (JR.send this jm_current_1 _item)
                (begin
                (set! _size (JR.i32 (+ _size 1)))))))))
        (jreturn _size))))
    (define/public (jm_input_2 _state _layer)
    (let ([_x JR.null][_y JR.null][_tab JR.null][_size JR.null][_edge JR.null][_available JR.null][_index JR.null][_left JR.null][_top JR.null][_item JR.null])
      (let/ec jreturn
        (when (or (JR.get-field f_counter this) (= (JR.get-field f_last this) (JR.send _state jm_frameIndex_0)))
            (begin
            (jreturn (void))))
        (JR.set-field! f_last this (JR.send _state jm_frameIndex_0))
        (JR.set-field! f_bought this "")
        (JR.set-field! f_failure this "")
        (when (not (JR.send _layer jm_isVisible_0))
            (begin
            (jreturn (void))))
        (set! _x (JR.send _state jm_dialogCoordinate_2 _layer #t))
        (set! _y (JR.send _state jm_dialogCoordinate_2 _layer #f))
        (when (or (JR.send _state jm_justPressed_1 "Escape") (and (and (and (>= _x (vector-ref (JR.get-field f_bounds this) 13)) (< _x (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 13) (vector-ref (JR.get-field f_bounds this) 15))))) (>= _y (vector-ref (JR.get-field f_bounds this) 14))) (< _y (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 14) (vector-ref (JR.get-field f_bounds this) 16))))))
            (begin
            (JR.set-field! f_closed this (JR.get-field f_last this))
            (JR.send _layer jm_setVisible_1 #f)
            (jreturn (void))))
        (when (and (and (and (> (JR.send (JR.get-field f_groups this) jm_size_0) 1) (>= _x (vector-ref (JR.get-field f_bounds this) 9))) (>= _y (vector-ref (JR.get-field f_bounds this) 10))) (< _y (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 10) (vector-ref (JR.get-field f_bounds this) 12)))))
            (begin
            (set! _tab (JR.idiv (JR.i32 (- _x (vector-ref (JR.get-field f_bounds this) 9))) (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 11) (vector-ref (JR.get-field f_bounds this) 4)))))
            (when (< _tab (JR.send (JR.get-field f_groups this) jm_size_0))
                (begin
                (JR.set-field! f_page this _tab)
                (JR.set-field! f_offset this 0)))
            (jreturn (void))))
        (set! _size (JR.send this jm_visibleCount_0))
        (when (> _size (JR.send this jm_capacity_0))
            (begin
            (set! _edge (and (and (>= _x (JR.i32 (- (vector-ref (JR.get-field f_bounds this) 0) 66))) (< _x (vector-ref (JR.get-field f_bounds this) 0))) (>= _y (vector-ref (JR.get-field f_bounds this) 6))))
            (when (or (JR.send _state jm_justPressed_1 "Up") (and _edge (< _y (JR.idiv (vector-ref (JR.get-field f_bounds this) 1) 2))))
                (begin
                (JR.set-field! f_offset this (max 0 (JR.i32 (- (JR.get-field f_offset this) (JR.send this jm_columns_0)))))
                (jreturn (void))))
            (when (or (JR.send _state jm_justPressed_1 "Down") _edge)
                (begin
                (when (< (JR.i32 (+ (JR.get-field f_offset this) (JR.send this jm_capacity_0))) _size)
                    (begin
                    (JR.update! (JR.get-field f_offset this) jold (JR.i32 (+ jold (JR.send this jm_columns_0))))))
                (jreturn (void))))))
        (when (or (< _x 0) (< _y 0))
            (begin
            (jreturn (void))))
        (set! _available 0)
        (let/ec jbreak (JR.forEach (JR.get-field f_items this) (lambda (_item)
                (let/ec jcontinue
            (when (not (JR.send this jm_current_1 _item))
                (begin
                (jcontinue (void))))
            (set! _index (JR.i32 (- (let ([jvalue _available]) (set! _available (JR.i32 (+ _available 1))) jvalue) (JR.get-field f_offset this))))
            (when (< _index 0)
                (begin
                (jcontinue (void))))
            (when (>= _index (JR.send this jm_capacity_0))
                (begin
                (jbreak (void))))
            (set! _left (JR.send this jm_left_1 _index))
            (set! _top (JR.send this jm_top_1 _index))
            (when (and (and (and (>= _x _left) (< _x (JR.i32 (+ _left (vector-ref (JR.get-field f_bounds this) 7))))) (>= _y _top)) (< _y (JR.i32 (+ _top (JR.send this jm_rowHeight_0)))))
                (begin
                (JR.send this jm_spendTokens_1 _item)
                (jreturn (void)))))))))))
    (define/public (jm_glyph_5 _g _key _x _y _size)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_icons this) jm_containsKey_1 _key)
            (begin
            (JR.send (vector-ref (JR.send (JR.get-field f_icons this) jm_get_1 _key) 0) jm_draw_6 _g _x _y 0 _size _size))))))
    (define/public (jm_paintRow_4 _g _item _left _top)
    (let ([_w JR.null][_h JR.null][_state JR.null][_center JR.null])
      (let/ec jreturn
        (set! _w (vector-ref (JR.get-field f_bounds this) 7))
        (set! _h (JR.send this jm_rowHeight_0))
        (GDSettingsDialog.jm_box_6 _g _left _top _w _h (if (JR.get-field f_locked _item) #x503b54 #x283f5e))
        (set! _state (if (JR.get-field f_locked _item) (JR.get-field f_lockReason _item) (if (JR.send _item jm_maxed_0) (if (JR.equals (JR.get-field f_id _item) (JR.send this jm_equipped_1 (JR.get-field f_category _item))) "Equipped" (if (JR.get-field f_equip _item) "Equip" "Owned")) (JR.concat (JR.concat (JR.str (JR.send _item jm_price_0)) " ") (JR.get-field f_currency _item)))))
        (if (= (JR.send this jm_columns_0) 1)
            (begin
            (JR.send this jm_glyph_5 _g (JR.get-field f_icon _item) (JR.i32 (+ _left 14)) (JR.i32 (+ _top (JR.idiv (JR.i32 (- _h 54)) 2))) 54)
            (GDSettingsDialog.jm_text_5 _g (JR.concat (JR.get-field f_title _item) (JR.str (if (> (JR.get-field f_max _item) 1) (JR.concat (JR.concat (JR.concat "   " (JR.str (JR.get-field f_level _item))) "/") (JR.str (JR.get-field f_max _item))) ""))) (JR.i32 (+ _left 86)) (JR.i32 (+ _top (JR.idiv _h 3))) #xffffff)
            (GDSettingsDialog.jm_text_5 _g (JR.get-field f_description _item) (JR.i32 (+ _left 86)) (JR.i32 (+ _top (JR.idiv (JR.i32 (* 2 _h)) 3))) #x99c4ef)
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (- (JR.i32 (+ _left _w)) 177)) (JR.i32 (+ _top 16)) 158 (JR.i32 (- _h 32)) (if (JR.get-field f_locked _item) #x7e4863 #x1b7260))
            (GDSettingsDialog.jm_center_4 _g _state (JR.i32 (- (JR.i32 (+ _left _w)) 98)) (JR.i32 (+ _top (JR.idiv _h 2)))))
            (begin
            (set! _center (JR.i32 (+ _left (JR.idiv _w 2))))
            (JR.send this jm_glyph_5 _g (JR.get-field f_icon _item) (JR.i32 (- _center 40)) (JR.i32 (+ _top 22)) 80)
            (GDSettingsDialog.jm_center_4 _g (JR.get-field f_title _item) _center (JR.i32 (+ _top 122)))
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _left 8)) (JR.i32 (- (JR.i32 (+ _top _h)) 63)) (JR.i32 (- _w 16)) 50 #x1b7260)
            (GDSettingsDialog.jm_center_4 _g _state _center (JR.i32 (- (JR.i32 (+ _top _h)) 38))))))))
    (define/public (jm_paint_3 _g _x _y)
    (let ([_original JR.null][_color JR.null][_width JR.null][_height JR.null][_tab JR.null][_i JR.null][_available JR.null][_index JR.null][_item JR.null][_count JR.null][_edge JR.null])
      (let/ec jreturn
        (set! _original (JR.send _g jm_getFont_0))
        (set! _color (JR.send _g jm_getColor_0))
        (set! _width (vector-ref (JR.get-field f_bounds this) 0))
        (set! _height (vector-ref (JR.get-field f_bounds this) 1))
        (dynamic-wind void (lambda () (begin
            (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))
            (when (JR.get-field f_counter this)
                (begin
                (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _x 5)) (JR.i32 (+ _y 5)) (JR.i32 (- _width 10)) (JR.i32 (- _height 10)) #x162944)
                (JR.send this jm_glyph_5 _g (JR.get-field f_title this) (JR.i32 (+ _x 13)) (JR.i32 (+ _y 7)) 32)
                (GDSettingsDialog.jm_text_5 _g (JR.str (JR.get-field f_amount this)) (JR.i32 (+ _x 51)) (JR.i32 (+ _y (JR.idiv _height 2))) #xffffff)
                (jreturn (void))))
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _x 15)) (JR.i32 (+ _y 15)) (JR.i32 (- _width 30)) (JR.i32 (- _height 30)) #x18263a)
            (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 30))
            (GDSettingsDialog.jm_text_5 _g (JR.get-field f_title this) (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 5))) (JR.i32 (+ _y 64)) #xffffff)
            (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))
            (GDSettingsDialog.jm_text_5 _g (JR.concat (JR.concat (JR.concat "Coins " (JR.str (JR.send this jm_money_1 "Coins"))) "     Gems ") (JR.str (JR.send this jm_money_1 "Gems"))) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y 64)) #xfadb77)
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 13))) (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 14))) (vector-ref (JR.get-field f_bounds this) 15) (vector-ref (JR.get-field f_bounds this) 16) #x9b4564)
            (GDSettingsDialog.jm_center_4 _g "X" (JR.i32 (+ (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 13))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 15) 2))) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 14))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 16) 2))))
            (when (> (JR.send (JR.get-field f_groups this) jm_size_0) 1)
                (begin
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_groups this) jm_size_0))
                        (let/ec jcontinue
                    (set! _tab (JR.i32 (+ (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 9))) (JR.i32 (* _i (JR.i32 (+ (vector-ref (JR.get-field f_bounds this) 11) (vector-ref (JR.get-field f_bounds this) 4))))))))
                    (GDSettingsDialog.jm_box_6 _g _tab (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 10))) (vector-ref (JR.get-field f_bounds this) 11) (vector-ref (JR.get-field f_bounds this) 12) (if (= (JR.get-field f_page this) _i) #x3574aa #x324763))
                    (GDSettingsDialog.jm_center_4 _g (JR.send (JR.get-field f_groups this) jm_get_1 _i) (JR.i32 (+ _tab (JR.idiv (vector-ref (JR.get-field f_bounds this) 11) 2))) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 10))) (JR.idiv (vector-ref (JR.get-field f_bounds this) 12) 2)))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
            (set! _available 0)
            (let/ec jbreak (JR.forEach (JR.get-field f_items this) (lambda (_item)
                    (let/ec jcontinue
                (when (not (JR.send this jm_current_1 _item))
                    (begin
                    (jcontinue (void))))
                (set! _index (JR.i32 (- (let ([jvalue _available]) (set! _available (JR.i32 (+ _available 1))) jvalue) (JR.get-field f_offset this))))
                (when (< _index 0)
                    (begin
                    (jcontinue (void))))
                (when (>= _index (JR.send this jm_capacity_0))
                    (begin
                    (jbreak (void))))
                (JR.send this jm_paintRow_4 _g _item (JR.i32 (+ _x (JR.send this jm_left_1 _index))) (JR.i32 (+ _y (JR.send this jm_top_1 _index))))))))
            (set! _count (JR.send this jm_visibleCount_0))
            (when (> _count (JR.send this jm_capacity_0))
                (begin
                (set! _edge (JR.i32 (- (JR.i32 (+ _x _width)) 61)))
                (GDSettingsDialog.jm_box_6 _g _edge (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 6))) 39 50 #x316eaf)
                (GDSettingsDialog.jm_center_4 _g "^" (JR.i32 (+ _edge 20)) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) 6))) 25)))
                (GDSettingsDialog.jm_box_6 _g _edge (JR.i32 (- (JR.i32 (+ _y _height)) 89)) 39 50 #x316eaf)
                (GDSettingsDialog.jm_center_4 _g "v" (JR.i32 (+ _edge 20)) (JR.i32 (- (JR.i32 (+ _y _height)) 64)))
                (GDSettingsDialog.jm_text_5 _g (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (JR.i32 (+ (JR.get-field f_offset this) 1))) " - ") (JR.str (min _count (JR.i32 (+ (JR.get-field f_offset this) (JR.send this jm_capacity_0)))))) " / ") (JR.str _count)) (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) 5))) (JR.i32 (+ _y 139)) #xb5deff)))))
            (lambda ()
            (JR.send _g jm_setFont_1 _original)
            (JR.send _g jm_setColor_1 _color))))))))
(define (GDShopDialog.jclassValue) GDShopDialog%)
(JR.registerType "GDShopDialog" GDShopDialog%)

(define GDShopDialog.jcell_EMPTY 'jnone)
(define (GDShopDialog.jstatic_EMPTY)
  (when (eq? GDShopDialog.jcell_EMPTY 'jnone) (set! GDShopDialog.jcell_EMPTY (GDShopDialog.jnew_4 "" #f #f (JR.newTypedArray #\I 0 0))))
  GDShopDialog.jcell_EMPTY)
(define (GDShopDialog.jsetstatic_EMPTY value) (set! GDShopDialog.jcell_EMPTY value))

(define (GDShopDialog.jinit_4 this _title _counter _autoEquip _bounds)
    (set-field! f_items this (ArrayList.jnew_0))
    (set-field! f_groups this (ArrayList.jnew_0))
    (set-field! f_byId this (HashMap.jnew_0))
    (set-field! f_equipped this (HashMap.jnew_0))
    (set-field! f_balances this (HashMap.jnew_0))
    (set-field! f_icons this (HashMap.jnew_0))
    
    
    
    
    
    
    
    (set-field! f_last this (JR.i32 (- 1)))
    (set-field! f_closed this (JR.i32 (- 1)))
    (set-field! f_bought this "")
    (set-field! f_failure this "")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this _title)
        (JR.set-field! f_counter this _counter)
        (JR.set-field! f_autoEquip this _autoEquip)
        (JR.set-field! f_bounds this _bounds))))
(define (GDShopDialog.jnew_4 _title _counter _autoEquip _bounds)
  (define this (new GDShopDialog% [jclass "GDShopDialog"]))
  (GDShopDialog.jinit_4 this _title _counter _autoEquip _bounds)
  this)

(define (GDShopDialog.jm_paintNotice_4 _g _x _y _message)
    (let ([_font JR.null][_color JR.null][_w JR.null])
      (let/ec jreturn
        (set! _font (JR.send _g jm_getFont_0))
        (set! _color (JR.send _g jm_getColor_0))
        (dynamic-wind void (lambda () (begin
            (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 26))
            (set! _w (JR.i32 (+ (JR.send (JR.send _g jm_getFont_0) jm_stringWidth_1 _message) 22)))
            (GDSettingsDialog.jm_box_6 _g (JR.i32 (- _x (JR.idiv _w 2))) (JR.i32 (- _y 20)) _w 40 #x18354e)
            (GDSettingsDialog.jm_center_4 _g _message _x _y)))
            (lambda ()
            (JR.send _g jm_setFont_1 _font)
            (JR.send _g jm_setColor_1 _color))))))

(define GDShopDialog_Item%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDShopDialog_Item")
    (field [f_id JR.null])
    (field [f_title JR.null])
    (field [f_description JR.null])
    (field [f_icon JR.null])
    (field [f_category JR.null])
    (field [f_base 0])
    (field [f_currency JR.null])
    (field [f_lockReason JR.null])
    (field [f_multiplier 0.0])
    (field [f_level 0])
    (field [f_max 0])
    (field [f_equip #f])
    (field [f_locked #f])
    (define/public (jm_price_0)
    (let ()
      (let/ec jreturn
            (jreturn (JR.castIntegral 'INT (min (Integer.jstatic_MAX_VALUE) (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_base this)) (pow (JR.get-field f_multiplier this) (JR.get-field f_level this))))))))))
    (define/public (jm_maxed_0)
    (let ()
      (let/ec jreturn
            (jreturn (and (> (JR.get-field f_max this) 0) (>= (JR.get-field f_level this) (JR.get-field f_max this)))))))))
(define (GDShopDialog_Item.jclassValue) GDShopDialog_Item%)
(JR.registerType "GDShopDialog_Item" GDShopDialog_Item%)

(define (GDShopDialog_Item.jinit_6 this _id _title _description _price _icon _category)
        
        
        
        
        
        
        (set-field! f_currency this "Coins")
        (set-field! f_lockReason this "")
        (set-field! f_multiplier this 1.0)
        
        (set-field! f_max this 1)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_id this _id)
            (JR.set-field! f_title this _title)
            (JR.set-field! f_description this _description)
            (JR.set-field! f_base this (max 0 _price))
            (JR.set-field! f_icon this _icon)
            (JR.set-field! f_category this _category))))
(define (GDShopDialog_Item.jnew_6 _id _title _description _price _icon _category)
  (define this (new GDShopDialog_Item% [jclass "GDShopDialog_Item"]))
  (GDShopDialog_Item.jinit_6 this _id _title _description _price _icon _category)
  this)




