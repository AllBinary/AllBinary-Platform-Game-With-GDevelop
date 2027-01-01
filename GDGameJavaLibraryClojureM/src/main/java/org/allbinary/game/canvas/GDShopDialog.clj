;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; An in-memory inventory and dialog for game tokens, with no payment or network API. 
(ns GDShopDialog)

(JR/register 'GDShopDialog nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDShopDialog/jnew_4 "" false false (JR/anew "INT" 1 0)))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :items nil)
  (JR/fdefault this :groups nil)
  (JR/fdefault this :byId nil)
  (JR/fdefault this :equipped nil)
  (JR/fdefault this :balances nil)
  (JR/fdefault this :icons nil)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :title nil)
  (JR/fdefault this :counter false)
  (JR/fdefault this :autoEquip false)
  (JR/fdefault this :page 0)
  (JR/fdefault this :offset 0)
  (JR/fdefault this :amount 0)
  (JR/fdefault this :last 0)
  (JR/fdefault this :closed 0)
  (JR/fdefault this :bought nil)
  (JR/fdefault this :failure nil)
    (JR/fset this :items (JR/jvm-new java.util.ArrayList))
    (JR/fset this :groups (JR/jvm-new java.util.ArrayList))
    (JR/fset this :byId (JR/jvm-new java.util.HashMap))
    (JR/fset this :equipped (JR/jvm-new java.util.HashMap))
    (JR/fset this :balances (JR/jvm-new java.util.HashMap))
    (JR/fset this :icons (JR/jvm-new java.util.HashMap))
    (JR/fset this :last (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :closed (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :bought "")
    (JR/fset this :failure "")
  this)

    
(defn jinit_4 [this p_title p_counter p_autoEquip p_bounds]
  (let [ l_title p_title l_counter p_counter l_autoEquip p_autoEquip l_bounds p_bounds]
    nil (jinitfields this)
        (JR/fset this :title l_title)
        (JR/fset this :counter l_counter)
        (JR/fset this :autoEquip l_autoEquip)
        (JR/fset this :bounds l_bounds))
  this)

(defn jnew_4 [p_title p_counter p_autoEquip p_bounds ]
  (let [o (JR/alloc 'GDShopDialog)] (jinit_4 o p_title p_counter p_autoEquip p_bounds) o))

    
(defn jm_icon_2 [this p_key p_texture]
  (let [ l_key p_key l_texture p_texture]
        (JR/invoke (JR/fget this :icons) :jm_put_2 l_key l_texture)))
(JR/signature 'GDShopDialog :jm_icon_2 "Ljava/lang/String;[Lorg/allbinary/game/layer/GDWorldImage;" 'jm_icon_2)

    
(defn jm_money_1 [this p_currency]
  (let [ l_currency p_currency]
        (JR/invoke (JR/fget this :balances) :jm_getOrDefault_2 l_currency 0)))
(JR/signature 'GDShopDialog :jm_money_1 "Ljava/lang/String;" 'jm_money_1)

    
(defn jm_amount_0 [this]
  (let []
        (JR/fget this :amount)))

    
(defn jm_count_0 [this]
  (let []
        (JR/invoke (JR/fget this :items) :jm_size_0)))

    
(defn jm_level_1 [this p_id]
  (let [ l_id p_id]
        (if (JR/invoke (JR/fget this :byId) :jm_containsKey_1 l_id) (JR/fget (JR/invoke (JR/fget this :byId) :jm_get_1 l_id) :level) 0)))
(JR/signature 'GDShopDialog :jm_level_1 "Ljava/lang/String;" 'jm_level_1)

    
(defn jm_image_1 [this p_id]
  (let [ l_id p_id]
        (if (JR/invoke (JR/fget this :byId) :jm_containsKey_1 l_id) (JR/fget (JR/invoke (JR/fget this :byId) :jm_get_1 l_id) :icon) "")))
(JR/signature 'GDShopDialog :jm_image_1 "Ljava/lang/String;" 'jm_image_1)

    
(defn jm_equipped_1 [this p_group]
  (let [ l_group p_group]
        (JR/invoke (JR/fget this :equipped) :jm_getOrDefault_2 l_group "")))
(JR/signature 'GDShopDialog :jm_equipped_1 "Ljava/lang/String;" 'jm_equipped_1)

    
(defn jm_failure_0 [this]
  (let []
        (JR/fget this :failure)))

    
(defn jm_bought_0 [this]
  (let []
        (JR/fget this :bought)))

    
(defn jm_closed_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :closed) l_frame)))
(JR/signature 'GDShopDialog :jm_closed_1 "J" 'jm_closed_1)

    
(defn jm_known_1 [this p_id]
  (let [ l_id p_id]
        (JR/invoke (JR/fget this :byId) :jm_containsKey_1 l_id)))
(JR/signature 'GDShopDialog :jm_known_1 "Ljava/lang/String;" 'jm_known_1)

    
(defn jm_item_1 [this p_id]
  (let [ l_id p_id]
        (JR/invoke (JR/fget this :byId) :jm_get_1 l_id)))
(JR/signature 'GDShopDialog :jm_item_1 "Ljava/lang/String;" 'jm_item_1)

    
(defn jm_money_2 [this p_currency p_total]
  (let [ l_currency p_currency l_total p_total]
        (JR/invoke (JR/fget this :balances) :jm_put_2 l_currency (max 0 l_total))))
(JR/signature 'GDShopDialog :jm_money_2 "Ljava/lang/String;I" 'jm_money_2)

    
(defn jm_amount_1 [this p_total]
  (let [ l_total p_total]
        (JR/fset this :amount (max 0 l_total))))
(JR/signature 'GDShopDialog :jm_amount_1 "I" 'jm_amount_1)

    
(defn jm_reset_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :items) :jm_clear_0)
        (JR/invoke (JR/fget this :groups) :jm_clear_0)
        (JR/invoke (JR/fget this :byId) :jm_clear_0)
        (JR/invoke (JR/fget this :equipped) :jm_clear_0)
        (JR/invoke (JR/fget this :balances) :jm_clear_0)
        (JR/fset this :amount 0)
        (JR/fset this :closed (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :last (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :bought "")
        (JR/fset this :failure "")
        (JR/invoke l_layer :jm_setVisible_1 (JR/fget this :counter))))
(JR/signature 'GDShopDialog :jm_reset_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_reset_1)

    
(defn jm_add_6 [this p_id p_title p_description p_price p_icon p_category]
  (let [ l_id p_id l_title p_title l_description p_description l_price p_price l_icon p_icon l_category p_category l_item (volatile! nil)](JR/method
        (if (or (JR/invoke l_id :jm_isEmpty_0) (JR/invoke (JR/fget this :byId) :jm_containsKey_1 l_id))
            (do
            (JR/jreturn)))
        (vreset! l_item (GDShopDialog_Item/jnew_6 l_id l_title l_description l_price l_icon l_category))
        (JR/invoke (JR/fget this :items) :jm_add_1 @l_item)
        (JR/invoke (JR/fget this :byId) :jm_put_2 l_id @l_item)
        (if (not (JR/invoke (JR/fget this :groups) :jm_contains_1 l_category))
            (do
            (JR/invoke (JR/fget this :groups) :jm_add_1 l_category))))))
(JR/signature 'GDShopDialog :jm_add_6 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;" 'jm_add_6)

    
(defn jm_equip_1 [this p_item]
  (let [ l_item p_item]
        (if (and (JR/fget l_item :equip) (> (JR/fget l_item :level) 0))
            (do
            (JR/invoke (JR/fget this :equipped) :jm_put_2 (JR/fget l_item :category) (JR/fget l_item :id))))))
(JR/signature 'GDShopDialog :jm_equip_1 "Lorg/allbinary/game/canvas/GDShopDialog$Item;" 'jm_equip_1)

    
(defn jm_save_0 [this]
  (let [ l_data (volatile! nil) l_state (volatile! nil) l_ (volatile! nil) l_item (volatile! nil)]
        (vreset! l_data (JSONObject/jnew_0))
        (let [jfe_N95326 (JR/invoke (JR/fget this :items) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N95326 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N95326 :jm_next_0))
            (if (<= (JR/fget @l_item :level) 0)
                (do
                (JR/jcontinue)))
            (vreset! l_state (JSONObject/jnew_0))
            (JR/invoke @l_state :jm_put_2 "level" (JR/fget @l_item :level))
            (JR/invoke @l_state :jm_put_2 "equipped" (JR/invoke (JR/fget @l_item :id) :jm_equals_1 (GDShopDialog/jm_equipped_1 this (JR/fget @l_item :category))))
            (JR/invoke @l_data :jm_put_2 (JR/fget @l_item :id) @l_state)))
        (JR/to-string-of @l_data)))

    
(defn jm_load_1 [this p_saved]
  (let [ l_saved p_saved l_data (volatile! nil) l_fields (volatile! nil) l_ (volatile! nil) l_item (volatile! nil)](JR/method
        (if (JR/invoke l_saved :jm_isEmpty_0)
            (do
            (JR/jreturn)))
        (vreset! l_data (JSONObject/jnew_1 l_saved))
        (let [jfe_N95778 (JR/invoke (JR/fget this :items) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N95778 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N95778 :jm_next_0))
            (if (not (JR/invoke @l_data :jm_has_1 (JR/fget @l_item :id)))
                (do
                (JR/jcontinue)))
            (vreset! l_fields (JR/invoke @l_data :jm_getJSONObject_1 (JR/fget @l_item :id)))
            (JR/fset @l_item :level (max 0 (JR/invoke @l_fields :jm_getInt_1 "level")))
            (if (JR/invoke @l_fields :jm_getBoolean_1 "equipped")
                (do
                (GDShopDialog/jm_equip_1 this @l_item))))))))
(JR/signature 'GDShopDialog :jm_load_1 "Ljava/lang/String;" 'jm_load_1)

    
(defn jm_open_2 [this p_layer p_frame]
  (let [ l_layer p_layer l_frame p_frame]
        (JR/fset this :page 0)
        (JR/fset this :offset 0)
        (JR/fset this :bought "")
        (JR/fset this :failure "")
        (JR/fset this :last l_frame)
        (JR/fset this :closed (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/invoke l_layer :jm_setVisible_1 true)))
(JR/signature 'GDShopDialog :jm_open_2 "Lorg/allbinary/game/layer/GDGameLayer;J" 'jm_open_2)

    
(defn jm_spendTokens_1 [this p_item]
  (let [ l_item p_item l_funds (volatile! nil) l_price (volatile! nil)](JR/method
        (if (JR/fget l_item :locked)
            (do
            (JR/fset this :failure "Locked")
            (JR/jreturn)))
        (if (JR/invoke l_item :jm_maxed_0)
            (do
            (if (JR/fget l_item :equip)
                (do
                (GDShopDialog/jm_equip_1 this l_item))
                (do
                (JR/fset this :failure "MaxLevel")))
            (JR/jreturn)))
        (vreset! l_funds (GDShopDialog/jm_money_1 this (JR/fget l_item :currency)))
        (vreset! l_price (JR/invoke l_item :jm_price_0))
        (if (< @l_funds @l_price)
            (do
            (JR/fset this :failure "NotEnoughMoney")
            (JR/jreturn)))
        (GDShopDialog/jm_money_2 this (JR/fget l_item :currency) (unchecked-int (unchecked-subtract @l_funds @l_price)))
        (JR/finc l_item :level 1 :any false)
        (if (JR/fget this :autoEquip)
            (do
            (GDShopDialog/jm_equip_1 this l_item)))
        (JR/fset this :bought (JR/fget l_item :id)))))
(JR/signature 'GDShopDialog :jm_spendTokens_1 "Lorg/allbinary/game/canvas/GDShopDialog$Item;" 'jm_spendTokens_1)

    
(defn jm_current_1 [this p_item]
  (let [ l_item p_item]
        (or (JR/invoke (JR/fget this :groups) :jm_isEmpty_0) (JR/invoke (JR/invoke (JR/fget this :groups) :jm_get_1 (JR/fget this :page)) :jm_equals_1 (JR/fget l_item :category)))))
(JR/signature 'GDShopDialog :jm_current_1 "Lorg/allbinary/game/canvas/GDShopDialog$Item;" 'jm_current_1)

    
(defn jm_columns_0 [this]
  (let []
        (max 1 (JR/aget* (JR/fget this :bounds) 2))))

    
(defn jm_rowHeight_0 [this]
  (let []
        (if (> (GDShopDialog/jm_columns_0 this) 1) (min (JR/aget* (JR/fget this :bounds) 8) (JR/idiv (unchecked-int (unchecked-subtract (JR/aget* (JR/fget this :bounds) 20) (JR/aget* (JR/fget this :bounds) 3))) 2)) (JR/aget* (JR/fget this :bounds) 8))))

    
(defn jm_capacity_0 [this]
  (let []
        (* (GDShopDialog/jm_columns_0 this) (max 1 (JR/idiv (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 20) (JR/aget* (JR/fget this :bounds) 3))) (unchecked-int (unchecked-add (GDShopDialog/jm_rowHeight_0 this) (JR/aget* (JR/fget this :bounds) 3))))))))

    
(defn jm_left_1 [this p_index]
  (let [ l_index p_index]
        (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 5) (unchecked-int (unchecked-multiply (rem l_index (GDShopDialog/jm_columns_0 this)) (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 7) (JR/aget* (JR/fget this :bounds) 4)))))))))
(JR/signature 'GDShopDialog :jm_left_1 "I" 'jm_left_1)

    
(defn jm_top_1 [this p_index]
  (let [ l_index p_index]
        (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 6) (unchecked-int (unchecked-multiply (JR/idiv l_index (GDShopDialog/jm_columns_0 this)) (unchecked-int (unchecked-add (GDShopDialog/jm_rowHeight_0 this) (JR/aget* (JR/fget this :bounds) 3)))))))))
(JR/signature 'GDShopDialog :jm_top_1 "I" 'jm_top_1)

    
(defn jm_visibleCount_0 [this]
  (let [ l_size (volatile! nil) l_ (volatile! nil) l_item (volatile! nil)]
        (vreset! l_size 0)
        (let [jfe_N97799 (JR/invoke (JR/fget this :items) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N97799 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N97799 :jm_next_0))
            (if (GDShopDialog/jm_current_1 this @l_item)
                (do
                (JR/vinc l_size 1 :int false)))))
        @l_size))

    
(defn jm_input_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer l_x (volatile! nil) l_y (volatile! nil) l_tab (volatile! nil) l_size (volatile! nil) l_edge (volatile! nil) l_available (volatile! nil) l_index (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_ (volatile! nil) l_item (volatile! nil)](JR/method
        (if (or (JR/fget this :counter) (== (JR/fget this :last) (JR/invoke l_state :jm_frameIndex_0)))
            (do
            (JR/jreturn)))
        (JR/fset this :last (JR/invoke l_state :jm_frameIndex_0))
        (JR/fset this :bought "")
        (JR/fset this :failure "")
        (if (not (JR/invoke l_layer :jm_isVisible_0))
            (do
            (JR/jreturn)))
        (vreset! l_x (JR/invoke l_state :jm_dialogCoordinate_2 l_layer true))
        (vreset! l_y (JR/invoke l_state :jm_dialogCoordinate_2 l_layer false))
        (if (or (JR/invoke l_state :jm_justPressed_1 "Escape") (and (and (and (>= @l_x (JR/aget* (JR/fget this :bounds) 13)) (< @l_x (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 13) (JR/aget* (JR/fget this :bounds) 15))))) (>= @l_y (JR/aget* (JR/fget this :bounds) 14))) (< @l_y (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 14) (JR/aget* (JR/fget this :bounds) 16))))))
            (do
            (JR/fset this :closed (JR/fget this :last))
            (JR/invoke l_layer :jm_setVisible_1 false)
            (JR/jreturn)))
        (if (and (and (and (> (JR/invoke (JR/fget this :groups) :jm_size_0) 1) (>= @l_x (JR/aget* (JR/fget this :bounds) 9))) (>= @l_y (JR/aget* (JR/fget this :bounds) 10))) (< @l_y (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 10) (JR/aget* (JR/fget this :bounds) 12)))))
            (do
            (vreset! l_tab (JR/idiv (unchecked-int (unchecked-subtract @l_x (JR/aget* (JR/fget this :bounds) 9))) (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 11) (JR/aget* (JR/fget this :bounds) 4)))))
            (if (< @l_tab (JR/invoke (JR/fget this :groups) :jm_size_0))
                (do
                (JR/fset this :page @l_tab)
                (JR/fset this :offset 0)))
            (JR/jreturn)))
        (vreset! l_size (GDShopDialog/jm_visibleCount_0 this))
        (if (> @l_size (GDShopDialog/jm_capacity_0 this))
            (do
            (vreset! l_edge (and (and (>= @l_x (unchecked-int (unchecked-subtract (JR/aget* (JR/fget this :bounds) 0) 66))) (< @l_x (JR/aget* (JR/fget this :bounds) 0))) (>= @l_y (JR/aget* (JR/fget this :bounds) 6))))
            (if (or (JR/invoke l_state :jm_justPressed_1 "Up") (and @l_edge (< @l_y (JR/idiv (JR/aget* (JR/fget this :bounds) 1) 2))))
                (do
                (JR/fset this :offset (max 0 (unchecked-int (unchecked-subtract (JR/fget this :offset) (GDShopDialog/jm_columns_0 this)))))
                (JR/jreturn)))
            (if (or (JR/invoke l_state :jm_justPressed_1 "Down") @l_edge)
                (do
                (if (< (unchecked-int (unchecked-add (JR/fget this :offset) (GDShopDialog/jm_capacity_0 this))) @l_size)
                    (do
                    (JR/fset this :offset (unchecked-int (unchecked-add (JR/fget this :offset) (GDShopDialog/jm_columns_0 this))))))
                (JR/jreturn)))))
        (if (or (< @l_x 0) (< @l_y 0))
            (do
            (JR/jreturn)))
        (vreset! l_available 0)
        (let [jfe_N99530 (JR/invoke (JR/fget this :items) :jm_iterator_0)]
            (JR/jwhile true true (JR/invoke jfe_N99530 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N99530 :jm_next_0))
            (if (not (GDShopDialog/jm_current_1 this @l_item))
                (do
                (JR/jcontinue)))
            (vreset! l_index (unchecked-int (unchecked-subtract (JR/vinc l_available 1 :int true) (JR/fget this :offset))))
            (if (< @l_index 0)
                (do
                (JR/jcontinue)))
            (if (>= @l_index (GDShopDialog/jm_capacity_0 this))
                (do
                (JR/jbreak)))
            (vreset! l_left (GDShopDialog/jm_left_1 this @l_index))
            (vreset! l_top (GDShopDialog/jm_top_1 this @l_index))
            (if (and (and (and (>= @l_x @l_left) (< @l_x (unchecked-int (unchecked-add @l_left (JR/aget* (JR/fget this :bounds) 7))))) (>= @l_y @l_top)) (< @l_y (unchecked-int (unchecked-add @l_top (GDShopDialog/jm_rowHeight_0 this)))))
                (do
                (GDShopDialog/jm_spendTokens_1 this @l_item)
                (JR/jreturn))))))))
(JR/signature 'GDShopDialog :jm_input_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_input_2)

    
(defn jm_glyph_5 [this p_g p_key p_x p_y p_size]
  (let [ l_g p_g l_key p_key l_x p_x l_y p_y l_size p_size]
        (if (JR/invoke (JR/fget this :icons) :jm_containsKey_1 l_key)
            (do
            (JR/invoke (JR/aget* (JR/invoke (JR/fget this :icons) :jm_get_1 l_key) 0) :jm_draw_6 l_g l_x l_y 0 l_size l_size)))))
(JR/signature 'GDShopDialog :jm_glyph_5 "Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;III" 'jm_glyph_5)

    
(defn jm_paintRow_4 [this p_g p_item p_left p_top]
  (let [ l_g p_g l_item p_item l_left p_left l_top p_top l_w (volatile! nil) l_h (volatile! nil) l_state (volatile! nil) l_center (volatile! nil)]
        (vreset! l_w (JR/aget* (JR/fget this :bounds) 7))
        (vreset! l_h (GDShopDialog/jm_rowHeight_0 this))
        (JR/scall 'GDSettingsDialog :jm_box_6 l_g l_left l_top @l_w @l_h (if (JR/fget l_item :locked) (unchecked-int 0x503b54) (unchecked-int 0x283f5e)))
        (vreset! l_state (if (JR/fget l_item :locked) (JR/fget l_item :lockReason) (if (JR/invoke l_item :jm_maxed_0) (if (JR/invoke (JR/fget l_item :id) :jm_equals_1 (GDShopDialog/jm_equipped_1 this (JR/fget l_item :category))) "Equipped" (if (JR/fget l_item :equip) "Equip" "Owned")) (str (JR/s (str (JR/s (JR/invoke l_item :jm_price_0)) (JR/s " "))) (JR/s (JR/fget l_item :currency))))))
        (if (== (GDShopDialog/jm_columns_0 this) 1)
            (do
            (GDShopDialog/jm_glyph_5 this l_g (JR/fget l_item :icon) (unchecked-int (unchecked-add l_left 14)) (unchecked-int (unchecked-add l_top (JR/idiv (unchecked-int (unchecked-subtract @l_h 54)) 2))) 54)
            (JR/scall 'GDSettingsDialog :jm_text_5 l_g (str (JR/s (JR/fget l_item :title)) (JR/s (if (> (JR/fget l_item :max) 1) (str (JR/s (str (JR/s (str (JR/s "   ") (JR/s (JR/fget l_item :level)))) (JR/s "/"))) (JR/s (JR/fget l_item :max))) ""))) (unchecked-int (unchecked-add l_left 86)) (unchecked-int (unchecked-add l_top (JR/idiv @l_h 3))) (unchecked-int 0xffffff))
            (JR/scall 'GDSettingsDialog :jm_text_5 l_g (JR/fget l_item :description) (unchecked-int (unchecked-add l_left 86)) (unchecked-int (unchecked-add l_top (JR/idiv (unchecked-int (unchecked-multiply 2 @l_h)) 3))) (unchecked-int 0x99c4ef))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_left @l_w)) 177)) (unchecked-int (unchecked-add l_top 16)) 158 (unchecked-int (unchecked-subtract @l_h 32)) (if (JR/fget l_item :locked) (unchecked-int 0x7e4863) (unchecked-int 0x1b7260)))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_g @l_state (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_left @l_w)) 98)) (unchecked-int (unchecked-add l_top (JR/idiv @l_h 2)))))
            (do
            (vreset! l_center (unchecked-int (unchecked-add l_left (JR/idiv @l_w 2))))
            (GDShopDialog/jm_glyph_5 this l_g (JR/fget l_item :icon) (unchecked-int (unchecked-subtract @l_center 40)) (unchecked-int (unchecked-add l_top 22)) 80)
            (JR/scall 'GDSettingsDialog :jm_center_4 l_g (JR/fget l_item :title) @l_center (unchecked-int (unchecked-add l_top 122)))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-add l_left 8)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_top @l_h)) 63)) (unchecked-int (unchecked-subtract @l_w 16)) 50 (unchecked-int 0x1b7260))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_g @l_state @l_center (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_top @l_h)) 38)))))))
(JR/signature 'GDShopDialog :jm_paintRow_4 "Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/canvas/GDShopDialog$Item;II" 'jm_paintRow_4)

    
(defn jm_paintNotice_4 [p_g p_x p_y p_message]
  (let [this nil l_g p_g l_x p_x l_y p_y l_message p_message l_font (volatile! nil) l_color (volatile! nil) l_w (volatile! nil)]
        (vreset! l_font (JR/invoke l_g :jm_getFont_0))
        (vreset! l_color (JR/invoke l_g :jm_getColor_0))
        (try (do
            (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 26))
            (vreset! l_w (unchecked-int (unchecked-add (JR/invoke (JR/invoke l_g :jm_getFont_0) :jm_stringWidth_1 l_message) 22)))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-subtract l_x (JR/idiv @l_w 2))) (unchecked-int (unchecked-subtract l_y 20)) @l_w 40 (unchecked-int 0x18354e))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_g l_message l_x l_y))
            (finally
            (JR/invoke l_g :jm_setFont_1 @l_font)
            (JR/invoke l_g :jm_setColor_1 @l_color)))))

    
(defn jm_paint_3 [this p_g p_x p_y]
  (let [ l_g p_g l_x p_x l_y p_y l_original (volatile! nil) l_color (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_tab (volatile! nil) l_i (volatile! nil) l_available (volatile! nil) l_index (volatile! nil) l_ (volatile! nil) l_item (volatile! nil) l_count (volatile! nil) l_edge (volatile! nil)](JR/method
        (vreset! l_original (JR/invoke l_g :jm_getFont_0))
        (vreset! l_color (JR/invoke l_g :jm_getColor_0))
        (vreset! l_width (JR/aget* (JR/fget this :bounds) 0))
        (vreset! l_height (JR/aget* (JR/fget this :bounds) 1))
        (try (do
            (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 22))
            (if (JR/fget this :counter)
                (do
                (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-add l_x 5)) (unchecked-int (unchecked-add l_y 5)) (unchecked-int (unchecked-subtract @l_width 10)) (unchecked-int (unchecked-subtract @l_height 10)) (unchecked-int 0x162944))
                (GDShopDialog/jm_glyph_5 this l_g (JR/fget this :title) (unchecked-int (unchecked-add l_x 13)) (unchecked-int (unchecked-add l_y 7)) 32)
                (JR/scall 'GDSettingsDialog :jm_text_5 l_g (JR/s (JR/fget this :amount)) (unchecked-int (unchecked-add l_x 51)) (unchecked-int (unchecked-add l_y (JR/idiv @l_height 2))) (unchecked-int 0xffffff))
                (JR/jreturn)))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-add l_x 15)) (unchecked-int (unchecked-add l_y 15)) (unchecked-int (unchecked-subtract @l_width 30)) (unchecked-int (unchecked-subtract @l_height 30)) (unchecked-int 0x18263a))
            (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 30))
            (JR/scall 'GDSettingsDialog :jm_text_5 l_g (JR/fget this :title) (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 5))) (unchecked-int (unchecked-add l_y 64)) (unchecked-int 0xffffff))
            (JR/invoke l_g :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") 22))
            (JR/scall 'GDSettingsDialog :jm_text_5 l_g (str (JR/s (str (JR/s (str (JR/s "Coins ") (JR/s (GDShopDialog/jm_money_1 this "Coins")))) (JR/s "     Gems "))) (JR/s (GDShopDialog/jm_money_1 this "Gems"))) (unchecked-int (unchecked-add l_x (JR/idiv @l_width 2))) (unchecked-int (unchecked-add l_y 64)) (unchecked-int 0xfadb77))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_g (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 13))) (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 14))) (JR/aget* (JR/fget this :bounds) 15) (JR/aget* (JR/fget this :bounds) 16) (unchecked-int 0x9b4564))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_g "X" (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 13))) (JR/idiv (JR/aget* (JR/fget this :bounds) 15) 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 14))) (JR/idiv (JR/aget* (JR/fget this :bounds) 16) 2))))
            (if (> (JR/invoke (JR/fget this :groups) :jm_size_0) 1)
                (do
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :groups) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_tab (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 9))) (unchecked-int (unchecked-multiply @l_i (unchecked-int (unchecked-add (JR/aget* (JR/fget this :bounds) 11) (JR/aget* (JR/fget this :bounds) 4))))))))
                    (JR/scall 'GDSettingsDialog :jm_box_6 l_g @l_tab (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 10))) (JR/aget* (JR/fget this :bounds) 11) (JR/aget* (JR/fget this :bounds) 12) (if (== (JR/fget this :page) @l_i) (unchecked-int 0x3574aa) (unchecked-int 0x324763)))
                    (JR/scall 'GDSettingsDialog :jm_center_4 l_g (JR/invoke (JR/fget this :groups) :jm_get_1 @l_i) (unchecked-int (unchecked-add @l_tab (JR/idiv (JR/aget* (JR/fget this :bounds) 11) 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 10))) (JR/idiv (JR/aget* (JR/fget this :bounds) 12) 2))))))))
            (vreset! l_available 0)
            (let [jfe_N104619 (JR/invoke (JR/fget this :items) :jm_iterator_0)]
                (JR/jwhile true true (JR/invoke jfe_N104619 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N104619 :jm_next_0))
                (if (not (GDShopDialog/jm_current_1 this @l_item))
                    (do
                    (JR/jcontinue)))
                (vreset! l_index (unchecked-int (unchecked-subtract (JR/vinc l_available 1 :int true) (JR/fget this :offset))))
                (if (< @l_index 0)
                    (do
                    (JR/jcontinue)))
                (if (>= @l_index (GDShopDialog/jm_capacity_0 this))
                    (do
                    (JR/jbreak)))
                (GDShopDialog/jm_paintRow_4 this l_g @l_item (unchecked-int (unchecked-add l_x (GDShopDialog/jm_left_1 this @l_index))) (unchecked-int (unchecked-add l_y (GDShopDialog/jm_top_1 this @l_index))))))
            (vreset! l_count (GDShopDialog/jm_visibleCount_0 this))
            (if (> @l_count (GDShopDialog/jm_capacity_0 this))
                (do
                (vreset! l_edge (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_x @l_width)) 61)))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_g @l_edge (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 6))) 39 50 (unchecked-int 0x316eaf))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_g "^" (unchecked-int (unchecked-add @l_edge 20)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) 6))) 25)))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_g @l_edge (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_y @l_height)) 89)) 39 50 (unchecked-int 0x316eaf))
                (JR/scall 'GDSettingsDialog :jm_center_4 l_g "v" (unchecked-int (unchecked-add @l_edge 20)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_y @l_height)) 64)))
                (JR/scall 'GDSettingsDialog :jm_text_5 l_g (str (JR/s (str (JR/s (str (JR/s (str (JR/s (unchecked-int (unchecked-add (JR/fget this :offset) 1))) (JR/s " - "))) (JR/s (min @l_count (unchecked-int (unchecked-add (JR/fget this :offset) (GDShopDialog/jm_capacity_0 this))))))) (JR/s " / "))) (JR/s @l_count)) (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) 5))) (unchecked-int (unchecked-add l_y 139)) (unchecked-int 0xb5deff)))))
            (finally
            (JR/invoke l_g :jm_setFont_1 @l_original)
            (JR/invoke l_g :jm_setColor_1 @l_color))))))
(JR/signature 'GDShopDialog :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)


(ns GDShopDialog_Item)

(JR/register 'GDShopDialog_Item nil '[])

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
  (JR/fdefault this :category nil)
  (JR/fdefault this :base 0)
  (JR/fdefault this :currency nil)
  (JR/fdefault this :lockReason nil)
  (JR/fdefault this :multiplier 0.0)
  (JR/fdefault this :level 0)
  (JR/fdefault this :max 0)
  (JR/fdefault this :equip false)
  (JR/fdefault this :locked false)
        (JR/fset this :currency "Coins")
        (JR/fset this :lockReason "")
        (JR/fset this :multiplier 1.0)
        (JR/fset this :max 1)
  this)

        
(defn jinit_6 [this p_id p_title p_description p_price p_icon p_category]
  (let [ l_id p_id l_title p_title l_description p_description l_price p_price l_icon p_icon l_category p_category]
    nil (jinitfields this)
            (JR/fset this :id l_id)
            (JR/fset this :title l_title)
            (JR/fset this :description l_description)
            (JR/fset this :base (max 0 l_price))
            (JR/fset this :icon l_icon)
            (JR/fset this :category l_category))
  this)

(defn jnew_6 [p_id p_title p_description p_price p_icon p_category ]
  (let [o (JR/alloc 'GDShopDialog_Item)] (jinit_6 o p_id p_title p_description p_price p_icon p_category) o))

        
(defn jm_price_0 [this]
  (let []
            (JR/i32 (min java.lang.Integer/MAX_VALUE (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :base))) (java.lang.Math/pow (double (JR/fget this :multiplier)) (double (JR/fget this :level))))))))))

        
(defn jm_maxed_0 [this]
  (let []
            (and (> (JR/fget this :max) 0) (>= (JR/fget this :level) (JR/fget this :max)))))



