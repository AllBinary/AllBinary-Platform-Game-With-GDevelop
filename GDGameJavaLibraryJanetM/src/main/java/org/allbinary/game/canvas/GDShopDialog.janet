# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(defn- JSONObject/jnew_0 [& args] (JR/call jfile "../../../../org/json/me/JSONObject" "jnew_0" args))
(defn- JSONObject/jnew_1 [& args] (JR/call jfile "../../../../org/json/me/JSONObject" "jnew_1" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDSettingsDialog/jm_box [& args] (JR/call jfile "./GDSettingsDialog" "jm_box" args))
(defn- GDSettingsDialog/jm_center [& args] (JR/call jfile "./GDSettingsDialog" "jm_center" args))
(defn- GDSettingsDialog/jm_text [& args] (JR/call jfile "./GDSettingsDialog" "jm_text" args))

# An in-memory inventory and dialog for game tokens, with no payment or network API. 
# Java class GDShopDialog
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_4 nil)
(var jm_icon nil)
(var jm_money_1 nil)
(var jm_amount_0 nil)
(var jm_count nil)
(var jm_level nil)
(var jm_image nil)
(var jm_equipped nil)
(var jm_failure nil)
(var jm_bought nil)
(var jm_closed nil)
(var jm_known nil)
(var jm_item nil)
(var jm_money_2 nil)
(var jm_amount_1 nil)
(var jm_reset nil)
(var jm_add nil)
(var jm_equip nil)
(var jm_save nil)
(var jm_load nil)
(var jm_open nil)
(var jm_spendTokens nil)
(var jm_current nil)
(var jm_columns nil)
(var jm_rowHeight nil)
(var jm_capacity nil)
(var jm_left nil)
(var jm_top nil)
(var jm_visibleCount nil)
(var jm_input nil)
(var jm_glyph nil)
(var jm_paintRow nil)
(var jm_paintNotice nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDShopDialog/")
(var Item/jproto nil)
(var Item/jnew_6 nil)
(var Item/jm_price nil)
(var Item/jm_maxed nil)

# Java member class Item
(def- jenv_Item (make-env (curenv)))
(each jform '[
# Java class Item
(var jproto nil)
(var jnew_6 nil)
(var jm_price nil)
(var jm_maxed nil)

        
(set jnew_6 (fn jnew_6 [_id _title _description _price _icon _category]
    (var this (JR/constructorTable @{:jclass "Item" :jname "org.allbinary.game.canvas.Item" :f_id nil :f_title nil :f_description nil :f_icon nil :f_category nil :f_base 0 :f_currency nil :f_lockReason nil :f_multiplier 0.0 :f_level 0 :f_max 0 :f_equip false :f_locked false} jproto))
        
        
        
        
        
        
        (put this :f_currency "Coins")
        (put this :f_lockReason "")
        (put this :f_multiplier 1)
        
        (put this :f_max 1)
        
        
            (set (this :f_id) _id)
            (set (this :f_title) _title)
            (set (this :f_description) _description)
            (set (this :f_base) (max 0 _price))
            (set (this :f_icon) _icon)
            (set (this :f_category) _category)
    this))
        
(set jm_price (fn jm_price [this]
            (JR/l2i (min (Integer/jstatic_MAX_VALUE) (JR/javaRound (* (this :f_base) (math/pow (this :f_multiplier) (this :f_level))) false)))))
        
(set jm_maxed (fn jm_maxed [this]
            (and (> (this :f_max) 0) (>= (this :f_level) (this :f_max)))))

(set jproto @{:java-type "Item" :java-interfaces [] :jm_price jm_price :jm_price_0 jm_price :jm_maxed jm_maxed :jm_maxed_0 jm_maxed})

] (eval jform jenv_Item))
(JR/mergeClass (curenv) jenv_Item "Item/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_4 "" false false (JR/tagArray "I" (array/new-filled 0 0)))))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_4 (fn jnew_4 [_title _counter _autoEquip _bounds]
    (var this (JR/constructorTable @{:jclass "GDShopDialog" :jname "org.allbinary.game.canvas.GDShopDialog" :f_items nil :f_groups nil :f_byId nil :f_equipped nil :f_balances nil :f_icons nil :f_bounds nil :f_title nil :f_counter false :f_autoEquip false :f_page 0 :f_offset 0 :f_amount 0 :f_last 0 :f_closed 0 :f_bought nil :f_failure nil} jproto))
    (put this :f_items (ArrayList/jnew_0))
    (put this :f_groups (ArrayList/jnew_0))
    (put this :f_byId (HashMap/jnew_0))
    (put this :f_equipped (HashMap/jnew_0))
    (put this :f_balances (HashMap/jnew_0))
    (put this :f_icons (HashMap/jnew_0))
    
    
    
    
    
    
    
    (put this :f_last (JR/i32 (- 1)))
    (put this :f_closed (JR/i32 (- 1)))
    (put this :f_bought "")
    (put this :f_failure "")
        (set (this :f_title) _title)
        (set (this :f_counter) _counter)
        (set (this :f_autoEquip) _autoEquip)
        (set (this :f_bounds) _bounds)
    this))
    
(set jm_icon (fn jm_icon [this _key _texture]
        (JR/invoke (this :f_icons) :jm_put _key _texture)))
    
(set jm_money_1 (fn jm_money_1 [this _currency]
        (JR/invoke (this :f_balances) :jm_getOrDefault _currency 0)))
    
(set jm_amount_0 (fn jm_amount_0 [this]
        (this :f_amount)))
    
(set jm_count (fn jm_count [this]
        (JR/invoke (this :f_items) :jm_size)))
    
(set jm_level (fn jm_level [this _id]
        (if (JR/invoke (this :f_byId) :jm_containsKey _id) ((JR/invoke (this :f_byId) :jm_get _id) :f_level) 0)))
    
(set jm_image (fn jm_image [this _id]
        (if (JR/invoke (this :f_byId) :jm_containsKey _id) ((JR/invoke (this :f_byId) :jm_get _id) :f_icon) "")))
    
(set jm_equipped (fn jm_equipped [this _group]
        (JR/invoke (this :f_equipped) :jm_getOrDefault _group "")))
    
(set jm_failure (fn jm_failure [this]
        (this :f_failure)))
    
(set jm_bought (fn jm_bought [this]
        (this :f_bought)))
    
(set jm_closed (fn jm_closed [this _frame]
        (= (this :f_closed) _frame)))
    
(set jm_known (fn jm_known [this _id]
        (JR/invoke (this :f_byId) :jm_containsKey _id)))
    
(set jm_item (fn jm_item [this _id]
        (JR/invoke (this :f_byId) :jm_get _id)))
    
(set jm_money_2 (fn jm_money_2 [this _currency _total]
        (JR/invoke (this :f_balances) :jm_put _currency (max 0 _total))))
    
(set jm_amount_1 (fn jm_amount_1 [this _total]
        (set (this :f_amount) (max 0 _total))))
    
(set jm_reset (fn jm_reset [this _layer]
        (JR/invoke (this :f_items) :jm_clear)
        (JR/invoke (this :f_groups) :jm_clear)
        (JR/invoke (this :f_byId) :jm_clear)
        (JR/invoke (this :f_equipped) :jm_clear)
        (JR/invoke (this :f_balances) :jm_clear)
        (set (this :f_amount) 0)
        (set (this :f_closed) (JR/i32 (- 1)))
        (set (this :f_last) (JR/i32 (- 1)))
        (set (this :f_bought) "")
        (set (this :f_failure) "")
        (JR/invoke _layer :jm_setVisible (this :f_counter))))
    
(set jm_add (fn jm_add [this _id _title _description _price _icon _category]
        (if (or (= _id "") (JR/invoke (this :f_byId) :jm_containsKey _id))
            (do
            (break)))
        (var _item (Item/jnew_6 _id _title _description _price _icon _category))
        (JR/invoke (this :f_items) :jm_add _item)
        (JR/invoke (this :f_byId) :jm_put _id _item)
        (if (not (JR/invoke (this :f_groups) :jm_contains _category))
            (do
            (JR/invoke (this :f_groups) :jm_add _category)))))
    
(set jm_equip (fn jm_equip [this _item]
        (if (and (_item :f_equip) (> (_item :f_level) 0))
            (do
            (JR/invoke (this :f_equipped) :jm_put (_item :f_category) (_item :f_id))))))
    
(set jm_save (fn jm_save [this]
        (var _data (JSONObject/jnew_0))
        (do (def jeach (JR/iterableValues (this :f_items))) (var jindex 0)
            (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                (while true
            (if (<= (_item :f_level) 0)
                (do
                (break)))
            (var _state (JSONObject/jnew_0))
            (JR/invoke _state :jm_put "level" (_item :f_level))
            (JR/invoke _state :jm_put "equipped" (= (_item :f_id) (JR/invoke this :jm_equipped (_item :f_category))))
            (JR/invoke _data :jm_put (_item :f_id) _state) (break))))
        (JR/invoke _data :jm_toString)))
    
(set jm_load (fn jm_load [this _saved]
    (label jreturn
        (if (= _saved "")
            (do
            (return jreturn)))
        (var _data (JSONObject/jnew_1 _saved))
        (do (def jeach (JR/iterableValues (this :f_items))) (var jindex 0)
            (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                (while true
            (if (not (JR/invoke _data :jm_has (_item :f_id)))
                (do
                (break)))
            (var _fields (JR/invoke _data :jm_getJSONObject (_item :f_id)))
            (set (_item :f_level) (max 0 (JR/invoke _fields :jm_getInt "level")))
            (if (JR/invoke _fields :jm_getBoolean "equipped")
                (do
                (JR/invoke this :jm_equip _item))) (break)))))))
    
(set jm_open (fn jm_open [this _layer _frame]
        (set (this :f_page) 0)
        (set (this :f_offset) 0)
        (set (this :f_bought) "")
        (set (this :f_failure) "")
        (set (this :f_last) _frame)
        (set (this :f_closed) (JR/i32 (- 1)))
        (JR/invoke _layer :jm_setVisible true)))
    
(set jm_spendTokens (fn jm_spendTokens [this _item]
        (if (_item :f_locked)
            (do
            (set (this :f_failure) "Locked")
            (break)))
        (if (JR/invoke _item :jm_maxed)
            (do
            (if (_item :f_equip)
                (do
                (JR/invoke this :jm_equip _item))
                (do
                (set (this :f_failure) "MaxLevel")))
            (break)))
        (var _funds (JR/invoke this :jm_money (_item :f_currency)))
        (var _price (JR/invoke _item :jm_price))
        (if (< _funds _price)
            (do
            (set (this :f_failure) "NotEnoughMoney")
            (break)))
        (JR/invoke this :jm_money (_item :f_currency) (JR/i32 (- _funds _price)))
        (set (_item :f_level) (JR/i32 (+ (_item :f_level) 1)))
        (if (this :f_autoEquip)
            (do
            (JR/invoke this :jm_equip _item)))
        (set (this :f_bought) (_item :f_id))))
    
(set jm_current (fn jm_current [this _item]
        (or (JR/invoke (this :f_groups) :jm_isEmpty) (= (JR/invoke (this :f_groups) :jm_get (this :f_page)) (_item :f_category)))))
    
(set jm_columns (fn jm_columns [this]
        (max 1 ((this :f_bounds) 2))))
    
(set jm_rowHeight (fn jm_rowHeight [this]
        (if (> (JR/invoke this :jm_columns) 1) (min ((this :f_bounds) 8) (JR/idiv (JR/i32 (- ((this :f_bounds) 20) ((this :f_bounds) 3))) 2)) ((this :f_bounds) 8))))
    
(set jm_capacity (fn jm_capacity [this]
        (JR/imul (JR/invoke this :jm_columns) (max 1 (JR/idiv (JR/i32 (+ ((this :f_bounds) 20) ((this :f_bounds) 3))) (JR/i32 (+ (JR/invoke this :jm_rowHeight) ((this :f_bounds) 3))))))))
    
(set jm_left (fn jm_left [this _index]
        (JR/i32 (+ ((this :f_bounds) 5) (JR/imul (JR/irem _index (JR/invoke this :jm_columns)) (JR/i32 (+ ((this :f_bounds) 7) ((this :f_bounds) 4))))))))
    
(set jm_top (fn jm_top [this _index]
        (JR/i32 (+ ((this :f_bounds) 6) (JR/imul (JR/idiv _index (JR/invoke this :jm_columns)) (JR/i32 (+ (JR/invoke this :jm_rowHeight) ((this :f_bounds) 3))))))))
    
(set jm_visibleCount (fn jm_visibleCount [this]
        (var _size 0)
        (do (def jeach (JR/iterableValues (this :f_items))) (var jindex 0)
            (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                (do
            (if (JR/invoke this :jm_current _item)
                (do
                (set _size (JR/i32 (+ _size 1))))))))
        _size))
    
(set jm_input (fn jm_input [this _state _layer]
    (label jreturn
        (if (or (this :f_counter) (= (this :f_last) (JR/invoke _state :jm_frameIndex)))
            (do
            (return jreturn)))
        (set (this :f_last) (JR/invoke _state :jm_frameIndex))
        (set (this :f_bought) "")
        (set (this :f_failure) "")
        (if (not (JR/invoke _layer :jm_isVisible))
            (do
            (return jreturn)))
        (var _x (JR/invoke _state :jm_dialogCoordinate _layer true))
        (var _y (JR/invoke _state :jm_dialogCoordinate _layer false))
        (if (or (JR/invoke _state :jm_justPressed "Escape") (and (and (and (>= _x ((this :f_bounds) 13)) (< _x (JR/i32 (+ ((this :f_bounds) 13) ((this :f_bounds) 15))))) (>= _y ((this :f_bounds) 14))) (< _y (JR/i32 (+ ((this :f_bounds) 14) ((this :f_bounds) 16))))))
            (do
            (set (this :f_closed) (this :f_last))
            (JR/invoke _layer :jm_setVisible false)
            (return jreturn)))
        (if (and (and (and (> (JR/invoke (this :f_groups) :jm_size) 1) (>= _x ((this :f_bounds) 9))) (>= _y ((this :f_bounds) 10))) (< _y (JR/i32 (+ ((this :f_bounds) 10) ((this :f_bounds) 12)))))
            (do
            (var _tab (JR/idiv (JR/i32 (- _x ((this :f_bounds) 9))) (JR/i32 (+ ((this :f_bounds) 11) ((this :f_bounds) 4)))))
            (if (< _tab (JR/invoke (this :f_groups) :jm_size))
                (do
                (set (this :f_page) _tab)
                (set (this :f_offset) 0)))
            (return jreturn)))
        (var _size (JR/invoke this :jm_visibleCount))
        (if (> _size (JR/invoke this :jm_capacity))
            (do
            (var _edge (and (and (>= _x (JR/i32 (- ((this :f_bounds) 0) 66))) (< _x ((this :f_bounds) 0))) (>= _y ((this :f_bounds) 6))))
            (if (or (JR/invoke _state :jm_justPressed "Up") (and _edge (< _y (JR/idiv ((this :f_bounds) 1) 2))))
                (do
                (set (this :f_offset) (max 0 (JR/i32 (- (this :f_offset) (JR/invoke this :jm_columns)))))
                (return jreturn)))
            (if (or (JR/invoke _state :jm_justPressed "Down") _edge)
                (do
                (if (< (JR/i32 (+ (this :f_offset) (JR/invoke this :jm_capacity))) _size)
                    (do
                    (set (this :f_offset) (JR/i32 (+ (this :f_offset) (JR/invoke this :jm_columns))))))
                (return jreturn)))))
        (if (or (< _x 0) (< _y 0))
            (do
            (return jreturn)))
        (var _available 0)
        (do (def jeach (JR/iterableValues (this :f_items))) (var jindex 0) (var jbreak false)
            (while (and (not jbreak) (< jindex (length jeach))) (var _item (jeach jindex)) (++ jindex)
                (while true
            (if (not (JR/invoke this :jm_current _item))
                (do
                (break)))
            (var _index (JR/i32 (- (do (def jold _available) (set _available (JR/i32 (+ _available 1))) jold) (this :f_offset))))
            (if (< _index 0)
                (do
                (break)))
            (if (>= _index (JR/invoke this :jm_capacity))
                (do
                (do (set jbreak true) (break))))
            (var _left (JR/invoke this :jm_left _index))
            (var _top (JR/invoke this :jm_top _index))
            (if (and (and (and (>= _x _left) (< _x (JR/i32 (+ _left ((this :f_bounds) 7))))) (>= _y _top)) (< _y (JR/i32 (+ _top (JR/invoke this :jm_rowHeight)))))
                (do
                (JR/invoke this :jm_spendTokens _item)
                (return jreturn))) (break)))))))
    
(set jm_glyph (fn jm_glyph [this _g _key _x _y _size]
        (if (JR/invoke (this :f_icons) :jm_containsKey _key)
            (do
            (JR/invoke ((JR/invoke (this :f_icons) :jm_get _key) 0) :jm_draw _g _x _y 0 _size _size)))))
    
(set jm_paintRow (fn jm_paintRow [this _g _item _left _top]
        (var _w ((this :f_bounds) 7))
        (var _h (JR/invoke this :jm_rowHeight))
        (GDSettingsDialog/jm_box _g _left _top _w _h (if (_item :f_locked) 0x503b54 0x283f5e))
        (var _state (if (_item :f_locked) (_item :f_lockReason) (if (JR/invoke _item :jm_maxed) (if (= (_item :f_id) (JR/invoke this :jm_equipped (_item :f_category))) "Equipped" (if (_item :f_equip) "Equip" "Owned")) (string (string (JR/str (JR/invoke _item :jm_price)) " ") (JR/str (_item :f_currency))))))
        (if (= (JR/invoke this :jm_columns) 1)
            (do
            (JR/invoke this :jm_glyph _g (_item :f_icon) (JR/i32 (+ _left 14)) (JR/i32 (+ _top (JR/idiv (JR/i32 (- _h 54)) 2))) 54)
            (GDSettingsDialog/jm_text _g (string (JR/str (_item :f_title)) (JR/str (if (> (_item :f_max) 1) (string (string (string "   " (JR/str (_item :f_level))) "/") (JR/str (_item :f_max))) ""))) (JR/i32 (+ _left 86)) (JR/i32 (+ _top (JR/idiv _h 3))) 0xffffff)
            (GDSettingsDialog/jm_text _g (_item :f_description) (JR/i32 (+ _left 86)) (JR/i32 (+ _top (JR/idiv (JR/i32 (* 2 _h)) 3))) 0x99c4ef)
            (GDSettingsDialog/jm_box _g (JR/i32 (- (JR/i32 (+ _left _w)) 177)) (JR/i32 (+ _top 16)) 158 (JR/i32 (- _h 32)) (if (_item :f_locked) 0x7e4863 0x1b7260))
            (GDSettingsDialog/jm_center _g _state (JR/i32 (- (JR/i32 (+ _left _w)) 98)) (JR/i32 (+ _top (JR/idiv _h 2)))))
            (do
            (var _center (JR/i32 (+ _left (JR/idiv _w 2))))
            (JR/invoke this :jm_glyph _g (_item :f_icon) (JR/i32 (- _center 40)) (JR/i32 (+ _top 22)) 80)
            (GDSettingsDialog/jm_center _g (_item :f_title) _center (JR/i32 (+ _top 122)))
            (GDSettingsDialog/jm_box _g (JR/i32 (+ _left 8)) (JR/i32 (- (JR/i32 (+ _top _h)) 63)) (JR/i32 (- _w 16)) 50 0x1b7260)
            (GDSettingsDialog/jm_center _g _state _center (JR/i32 (- (JR/i32 (+ _top _h)) 38)))))))
    
(set jm_paintNotice (fn jm_paintNotice [_g _x _y _message]
        (var _font (JR/invoke _g :jm_getFont))
        (var _color (JR/invoke _g :jm_getColor))
        (defer (do
            (JR/invoke _g :jm_setFont _font)
            (JR/invoke _g :jm_setColor _color))
            (try
            (do
            (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 26))
            (var _w (JR/i32 (+ (JR/invoke (JR/invoke _g :jm_getFont) :jm_stringWidth _message) 22)))
            (GDSettingsDialog/jm_box _g (JR/i32 (- _x (JR/idiv _w 2))) (JR/i32 (- _y 20)) _w 40 0x18354e)
            (GDSettingsDialog/jm_center _g _message _x _y))
            ([jerror jfiber] (propagate jerror jfiber))))))
    
(set jm_paint (fn jm_paint [this _g _x _y]
    (label jreturn
        (var _original (JR/invoke _g :jm_getFont))
        (var _color (JR/invoke _g :jm_getColor))
        (var _width ((this :f_bounds) 0))
        (var _height ((this :f_bounds) 1))
        (defer (do
            (JR/invoke _g :jm_setFont _original)
            (JR/invoke _g :jm_setColor _color))
            (try
            (do
            (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 22))
            (if (this :f_counter)
                (do
                (GDSettingsDialog/jm_box _g (JR/i32 (+ _x 5)) (JR/i32 (+ _y 5)) (JR/i32 (- _width 10)) (JR/i32 (- _height 10)) 0x162944)
                (JR/invoke this :jm_glyph _g (this :f_title) (JR/i32 (+ _x 13)) (JR/i32 (+ _y 7)) 32)
                (GDSettingsDialog/jm_text _g (JR/str (this :f_amount)) (JR/i32 (+ _x 51)) (JR/i32 (+ _y (JR/idiv _height 2))) 0xffffff)
                (return jreturn)))
            (GDSettingsDialog/jm_box _g (JR/i32 (+ _x 15)) (JR/i32 (+ _y 15)) (JR/i32 (- _width 30)) (JR/i32 (- _height 30)) 0x18263a)
            (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 30))
            (GDSettingsDialog/jm_text _g (this :f_title) (JR/i32 (+ _x ((this :f_bounds) 5))) (JR/i32 (+ _y 64)) 0xffffff)
            (JR/invoke _g :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) 22))
            (GDSettingsDialog/jm_text _g (string (string (string "Coins " (JR/str (JR/invoke this :jm_money "Coins"))) "     Gems ") (JR/str (JR/invoke this :jm_money "Gems"))) (JR/i32 (+ _x (JR/idiv _width 2))) (JR/i32 (+ _y 64)) 0xfadb77)
            (GDSettingsDialog/jm_box _g (JR/i32 (+ _x ((this :f_bounds) 13))) (JR/i32 (+ _y ((this :f_bounds) 14))) ((this :f_bounds) 15) ((this :f_bounds) 16) 0x9b4564)
            (GDSettingsDialog/jm_center _g "X" (JR/i32 (+ (JR/i32 (+ _x ((this :f_bounds) 13))) (JR/idiv ((this :f_bounds) 15) 2))) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) 14))) (JR/idiv ((this :f_bounds) 16) 2))))
            (if (> (JR/invoke (this :f_groups) :jm_size) 1)
                (do
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (JR/invoke (this :f_groups) :jm_size))
                        (do
                    (var _tab (JR/i32 (+ (JR/i32 (+ _x ((this :f_bounds) 9))) (JR/imul _i (JR/i32 (+ ((this :f_bounds) 11) ((this :f_bounds) 4)))))))
                    (GDSettingsDialog/jm_box _g _tab (JR/i32 (+ _y ((this :f_bounds) 10))) ((this :f_bounds) 11) ((this :f_bounds) 12) (if (= (this :f_page) _i) 0x3574aa 0x324763))
                    (GDSettingsDialog/jm_center _g (JR/invoke (this :f_groups) :jm_get _i) (JR/i32 (+ _tab (JR/idiv ((this :f_bounds) 11) 2))) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) 10))) (JR/idiv ((this :f_bounds) 12) 2)))))
                        (do (set _i (JR/i32 (+ _i 1))))))))
            (var _available 0)
            (do (def jeach (JR/iterableValues (this :f_items))) (var jindex 0) (var jbreak false)
                (while (and (not jbreak) (< jindex (length jeach))) (var _item (jeach jindex)) (++ jindex)
                    (while true
                (if (not (JR/invoke this :jm_current _item))
                    (do
                    (break)))
                (var _index (JR/i32 (- (do (def jold _available) (set _available (JR/i32 (+ _available 1))) jold) (this :f_offset))))
                (if (< _index 0)
                    (do
                    (break)))
                (if (>= _index (JR/invoke this :jm_capacity))
                    (do
                    (do (set jbreak true) (break))))
                (JR/invoke this :jm_paintRow _g _item (JR/i32 (+ _x (JR/invoke this :jm_left _index))) (JR/i32 (+ _y (JR/invoke this :jm_top _index)))) (break))))
            (var _count (JR/invoke this :jm_visibleCount))
            (if (> _count (JR/invoke this :jm_capacity))
                (do
                (var _edge (JR/i32 (- (JR/i32 (+ _x _width)) 61)))
                (GDSettingsDialog/jm_box _g _edge (JR/i32 (+ _y ((this :f_bounds) 6))) 39 50 0x316eaf)
                (GDSettingsDialog/jm_center _g "^" (JR/i32 (+ _edge 20)) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) 6))) 25)))
                (GDSettingsDialog/jm_box _g _edge (JR/i32 (- (JR/i32 (+ _y _height)) 89)) 39 50 0x316eaf)
                (GDSettingsDialog/jm_center _g "v" (JR/i32 (+ _edge 20)) (JR/i32 (- (JR/i32 (+ _y _height)) 64)))
                (GDSettingsDialog/jm_text _g (string (string (string (string (JR/str (JR/i32 (+ (this :f_offset) 1))) " - ") (JR/str (min _count (JR/i32 (+ (this :f_offset) (JR/invoke this :jm_capacity)))))) " / ") (JR/str _count)) (JR/i32 (+ _x ((this :f_bounds) 5))) (JR/i32 (+ _y 139)) 0xb5deff))))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto @{:java-type "GDShopDialog" :java-interfaces [] :jm_icon jm_icon :types_jm_icon_2 ["Any" "String" "[GDWorldImage" ]  :jm_icon_2 jm_icon :jm_money_1 jm_money_1 :types_jm_money_1 ["Any" "String" ]  :jm_amount_0 jm_amount_0 :jm_count jm_count :jm_count_0 jm_count :jm_level jm_level :types_jm_level_1 ["Any" "String" ]  :jm_level_1 jm_level :jm_image jm_image :types_jm_image_1 ["Any" "String" ]  :jm_image_1 jm_image :jm_equipped jm_equipped :types_jm_equipped_1 ["Any" "String" ]  :jm_equipped_1 jm_equipped :jm_failure jm_failure :jm_failure_0 jm_failure :jm_bought jm_bought :jm_bought_0 jm_bought :jm_closed jm_closed :jm_closed_1 jm_closed :jm_known jm_known :types_jm_known_1 ["Any" "String" ]  :jm_known_1 jm_known :jm_item jm_item :types_jm_item_1 ["Any" "String" ]  :jm_item_1 jm_item :jm_money_2 jm_money_2 :types_jm_money_2 ["Any" "String" "INT" ]  :jm_amount_1 jm_amount_1 :jm_reset jm_reset :types_jm_reset_1 ["Any" "GDGameLayer" ]  :jm_reset_1 jm_reset :jm_add jm_add :types_jm_add_6 ["Any" "String" "String" "String" "INT" "String" "String" ]  :jm_add_6 jm_add :jm_equip jm_equip :types_jm_equip_1 ["Any" "Item" ]  :jm_equip_1 jm_equip :jm_save jm_save :jm_save_0 jm_save :jm_load jm_load :types_jm_load_1 ["Any" "String" ]  :jm_load_1 jm_load :jm_open jm_open :types_jm_open_2 ["Any" "GDGameLayer" "LONG" ]  :jm_open_2 jm_open :jm_spendTokens jm_spendTokens :types_jm_spendTokens_1 ["Any" "Item" ]  :jm_spendTokens_1 jm_spendTokens :jm_current jm_current :types_jm_current_1 ["Any" "Item" ]  :jm_current_1 jm_current :jm_columns jm_columns :jm_columns_0 jm_columns :jm_rowHeight jm_rowHeight :jm_rowHeight_0 jm_rowHeight :jm_capacity jm_capacity :jm_capacity_0 jm_capacity :jm_left jm_left :jm_left_1 jm_left :jm_top jm_top :jm_top_1 jm_top :jm_visibleCount jm_visibleCount :jm_visibleCount_0 jm_visibleCount :jm_input jm_input :types_jm_input_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_input_2 jm_input :jm_glyph jm_glyph :types_jm_glyph_5 ["Any" "Graphics" "String" "INT" "INT" "INT" ]  :jm_glyph_5 jm_glyph :jm_paintRow jm_paintRow :types_jm_paintRow_4 ["Any" "Graphics" "Item" "INT" "INT" ]  :jm_paintRow_4 jm_paintRow :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


