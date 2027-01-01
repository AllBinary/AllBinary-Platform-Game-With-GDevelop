# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_STYLE_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_PLAIN" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(import ../../../../java/lang/Math :as Math)
(defn- GDSettingsDialog/jm_text [& args] (JR/call jfile "./GDSettingsDialog" "jm_text" args))
(defn- GDSettingsDialog/jm_box [& args] (JR/call jfile "./GDSettingsDialog" "jm_box" args))
(defn- GDSettingsDialog/jm_center [& args] (JR/call jfile "./GDSettingsDialog" "jm_center" args))

# Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
# Java class GDUpgradePicker
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_8 nil)
(var jm_reset nil)
(var jm_clear nil)
(var jm_add nil)
(var jm_count nil)
(var jm_isOpen nil)
(var jm_rerolled nil)
(var jm_wasPicked nil)
(var jm_picked nil)
(var jm_open nil)
(var jm_close nil)
(var jm_layout nil)
(var jm_input nil)
(var jm_description nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDUpgradePicker/")
(var Card/jproto nil)
(var Card/jnew_7 nil)
(var Card/jm_color nil)

# Java member class Card
(def- jenv_Card (make-env (curenv)))
(each jform '[
# Java class Card
(var jproto nil)
(var jnew_7 nil)
(var jm_color nil)

        
(set jnew_7 (fn jnew_7 [_id _title _description _icon _rarity _badge _stat]
    (var this (JR/constructorTable @{:jclass "Card" :jname "org.allbinary.game.canvas.Card" :f_id nil :f_title nil :f_description nil :f_icon nil :f_rarity nil :f_badge nil :f_stat nil} jproto))
        
        
        
        
        
        
        
            (set (this :f_id) _id)
            (set (this :f_title) _title)
            (set (this :f_description) _description)
            (set (this :f_icon) _icon)
            (set (this :f_rarity) _rarity)
            (set (this :f_badge) _badge)
            (set (this :f_stat) _stat)
    this))
        
(set jm_color (fn jm_color [this]
            (if (JR/equalsIgnoreCase "Legendary" (this :f_rarity))
                (do
                (break 0xffbd42)))
            (if (JR/equalsIgnoreCase "Epic" (this :f_rarity))
                (do
                (break 0xc48aff)))
            (if (JR/equalsIgnoreCase "Rare" (this :f_rarity))
                (do
                (break 0x61c9ff)))
            (break 0x7be3b2)))

(set jproto @{:java-type "Card" :java-interfaces [] :jm_color jm_color :jm_color_0 jm_color})

] (eval jform jenv_Card))
(JR/mergeClass (curenv) jenv_Card "Card/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_8 "" "" "" 0 0 false false false)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_8 (fn jnew_8 [_title _subtitle _rerollText _rerolls _spacing _pause _darken _escape]
    (var this (JR/constructorTable @{:jclass "GDUpgradePicker" :jname "org.allbinary.game.canvas.GDUpgradePicker" :f_cards nil :f_originalTitle nil :f_originalSubtitle nil :f_originalRerollText nil :f_originalCount 0 :f_spacing 0 :f_pause false :f_darken false :f_escape false :f_lastFrame 0 :f_pickedFrame 0 :f_rerollFrame 0 :f_picked nil :f_focused 0 :f_bounds nil :f_opened false :f_previousScale 0.0 :f_title nil :f_subtitle nil :f_rerollText nil :f_rerolls 0} jproto))
    (put this :f_cards (ArrayList/jnew_0))
    
    
    
    
    
    
    
    
    (put this :f_lastFrame (JR/i32 (- 1)))
    (put this :f_pickedFrame (JR/i32 (- 1)))
    (put this :f_rerollFrame (JR/i32 (- 1)))
    (put this :f_picked "")
    
    (put this :f_bounds (JR/tagArray "I" (array/new-filled 0 0)))
    
    (put this :f_previousScale 1)
    
    
    
    
        (set (this :f_originalTitle) _title)
        (set (this :f_originalSubtitle) _subtitle)
        (set (this :f_originalRerollText) _rerollText)
        (set (this :f_originalCount) (max 0 _rerolls))
        (set (this :f_spacing) (max 0 _spacing))
        (set (this :f_pause) _pause)
        (set (this :f_darken) _darken)
        (set (this :f_escape) _escape)
        (JR/invoke this :jm_reset)
    this))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke this :jm_clear)
        (set (this :f_title) (this :f_originalTitle))
        (set (this :f_subtitle) (this :f_originalSubtitle))
        (set (this :f_rerollText) (this :f_originalRerollText))
        (set (this :f_rerolls) (this :f_originalCount))
        (set (this :f_opened) false)
        (set (this :f_lastFrame) (JR/i32 (- 1)))
        (set (this :f_pickedFrame) (JR/i32 (- 1)))
        (set (this :f_rerollFrame) (JR/i32 (- 1)))
        (set (this :f_picked) "")))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_cards) :jm_clear)
        (set (this :f_focused) 0)
        (set (this :f_bounds) (JR/tagArray "I" (array/new-filled 0 0)))))
    
(set jm_add (fn jm_add [this _id _title _description _icon _rarity _badge _stat]
        (JR/invoke (this :f_cards) :jm_add (Card/jnew_7 _id _title _description _icon _rarity _badge _stat))))
    
(set jm_count (fn jm_count [this]
        (JR/invoke (this :f_cards) :jm_size)))
    
(set jm_isOpen (fn jm_isOpen [this]
        (this :f_opened)))
    
(set jm_rerolled (fn jm_rerolled [this _frame]
        (= (this :f_rerollFrame) _frame)))
    
(set jm_wasPicked (fn jm_wasPicked [this _frame]
        (= (this :f_pickedFrame) _frame)))
    
(set jm_picked (fn jm_picked [this _frame _id]
        (and (JR/invoke this :jm_wasPicked _frame) (= (this :f_picked) _id))))
    
(set jm_open (fn jm_open [this _state]
        (if (and (not (this :f_opened)) (this :f_pause))
            (do
            (set (this :f_previousScale) (_state :f_timeScale))
            (set (_state :f_timeScale) 0)))
        (set (this :f_opened) true)
        (set (this :f_lastFrame) (JR/invoke _state :jm_frameIndex))
        (set (this :f_focused) 0)))
    
(set jm_close (fn jm_close [this _state]
        (if (and (this :f_opened) (this :f_pause))
            (do
            (set (_state :f_timeScale) (this :f_previousScale))))
        (set (this :f_opened) false)))
    
(set jm_layout (fn jm_layout [this _width _height]
    (label jreturn
        (var _count (JR/invoke (this :f_cards) :jm_size))
        (var _length (JR/i32 (+ 2 (JR/i32 (* 4 (JR/i32 (+ _count 1)))))))
        (if (and (and (= (length (this :f_bounds)) _length) (= ((this :f_bounds) 0) _width)) (= ((this :f_bounds) 1) _height))
            (do
            (return jreturn)))
        (set (this :f_bounds) (JR/tagArray "I" (array/new-filled _length 0)))
        (set ((this :f_bounds) 0) _width)
        (set ((this :f_bounds) 1) _height)
        (var _gap (min (this :f_spacing) (JR/idiv _width (JR/i32 (* 3 (JR/i32 (+ _count 1)))))))
        (var _cardWidth (JR/idiv (JR/i32 (- _width (JR/imul (JR/i32 (+ _count 1)) _gap))) (max 1 _count)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _count)
                (do
            (var _start (JR/i32 (+ 2 (JR/i32 (* 4 _i)))))
            (set ((this :f_bounds) _start) (JR/i32 (+ _gap (JR/imul _i (JR/i32 (+ _cardWidth _gap))))))
            (set ((this :f_bounds) (JR/i32 (+ _start 1))) (JR/idiv _height 5))
            (set ((this :f_bounds) (JR/i32 (+ _start 2))) _cardWidth)
            (set ((this :f_bounds) (JR/i32 (+ _start 3))) (JR/idiv (JR/i32 (* _height 3)) 5)))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set ((this :f_bounds) (JR/i32 (- _length 4))) (JR/idiv _width 3))
        (set ((this :f_bounds) (JR/i32 (- _length 3))) (JR/idiv (JR/i32 (* _height 5)) 6))
        (set ((this :f_bounds) (JR/i32 (- _length 2))) (JR/idiv _width 3))
        (set ((this :f_bounds) (JR/i32 (- _length 1))) (JR/idiv _height 8)))))
    
(set jm_input (fn jm_input [this _state _layer]
    (label jreturn
        (var _frame (JR/invoke _state :jm_frameIndex))
        (if (or (or (or (not (this :f_opened)) (= (this :f_lastFrame) _frame)) (JR/invoke (this :f_cards) :jm_isEmpty)) (not (JR/invoke _layer :jm_isVisible)))
            (do
            (return jreturn)))
        (set (this :f_lastFrame) _frame)
        (JR/invoke this :jm_layout ((_layer :f_gdObject) :f_width) ((_layer :f_gdObject) :f_height))
        (var _hit (JR/invoke _state :jm_titleHit _layer (this :f_bounds)))
        (var _count (JR/invoke (this :f_cards) :jm_size))
        (if (and (this :f_escape) (JR/invoke _state :jm_justPressed "Escape"))
            (do
            (JR/invoke this :jm_close _state)
            (return jreturn)))
        (var _selection _hit)
        (if (< _selection 0)
            (do
            (do
                (var _i 0)
                (var jbreak false)
                (while (and (not jbreak) (< (let [jv _i] jv) (min 4 _count)))
                    (while true
                (if (JR/invoke _state :jm_justPressed (string "Num" (JR/str (JR/i32 (+ _i 1)))))
                    (do
                    (set _selection _i)
                    (do (set jbreak true) (break)))) (break))
                    (unless jbreak (set _i (JR/i32 (+ _i 1))))))))
        (if (and (> (this :f_rerolls) 0) (or (= _hit _count) (and (< _selection 0) (JR/invoke _state :jm_justPressed "r"))))
            (do
            (set (this :f_rerolls) (JR/i32 (- (this :f_rerolls) 1)))
            (set (this :f_rerollFrame) _frame)
            (return jreturn)))
        (if (< _selection 0)
            (do
            (if (or (JR/invoke _state :jm_justPressed "Right") (JR/invoke _state :jm_justPressed "d"))
                (do
                (set (this :f_focused) (JR/irem (JR/i32 (+ (this :f_focused) 1)) _count)))
                (if (or (JR/invoke _state :jm_justPressed "Left") (JR/invoke _state :jm_justPressed "a"))
                (do
                (set (this :f_focused) (JR/irem (JR/i32 (- (JR/i32 (+ (this :f_focused) _count)) 1)) _count)))))
            (if (or (JR/invoke _state :jm_justPressed "Space") (JR/invoke _state :jm_justPressed "Return"))
                (do
                (set _selection (this :f_focused))))))
        (if (and (>= _selection 0) (< _selection _count))
            (do
            (set (this :f_picked) ((JR/invoke (this :f_cards) :jm_get _selection) :f_id))
            (set (this :f_pickedFrame) _frame)
            (JR/invoke this :jm_close _state))))))
    
(set jm_description (fn jm_description [_graphics _text _center _y _width]
        (var _font (JR/invoke _graphics :jm_getFont))
        (var _start 0)
        (do
            (var _row 0)
            (while (and (< (let [jv _row] jv) 3) (< _start (length _text)))
                (do
            (var _end (length _text))
            (do
                (while (and (> _end (JR/i32 (+ _start 1))) (> (JR/invoke _font :jm_stringWidth (JR/substring _text _start _end)) _width))
                    (do
                (set _end (JR/i32 (- _end 1))))))
            (if (< _end (length _text))
                (do
                (var _space (JR/lastIndexOf _text (get " " 0) _end))
                (if (> _space _start)
                    (do
                    (set _end _space)))))
            (GDSettingsDialog/jm_center _graphics (JR/substring _text _start _end) _center (JR/i32 (+ _y (JR/imul _row (JR/invoke _font :jm_getHeight)))))
            (set _start _end)
            (do
                (while (and (< _start (length _text)) (= (get _text _start) (get " " 0)))
                    (do
                (set _start (JR/i32 (+ _start 1)))))))
                (do (set _row (JR/i32 (+ _row 1))))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y _width _height]
    (label jreturn
        (if (or (or (not (this :f_opened)) (<= _width 0)) (<= _height 0))
            (do
            (return jreturn)))
        (JR/invoke this :jm_layout _width _height)
        (var _font (JR/invoke _graphics :jm_getFont))
        (var _color (JR/invoke _graphics :jm_getColor))
        (defer (do
            (JR/invoke _graphics :jm_setFont _font)
            (JR/invoke _graphics :jm_setColor _color))
            (try
            (do
            (if (this :f_darken)
                (do
                (GDSettingsDialog/jm_box _graphics _x _y _width _height 0x141a30)))
            (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) (max 12 (JR/idiv _height 16))))
            (GDSettingsDialog/jm_center _graphics (this :f_title) (JR/i32 (+ _x (JR/idiv _width 2))) (JR/i32 (+ _y (JR/idiv _height 15))))
            (var _regular (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_PLAIN) (max 10 (JR/idiv _height 30))))
            (JR/invoke _graphics :jm_setFont _regular)
            (GDSettingsDialog/jm_center _graphics (this :f_subtitle) (JR/i32 (+ _x (JR/idiv _width 2))) (JR/i32 (+ _y (JR/idiv _height 7))))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/invoke (this :f_cards) :jm_size))
                    (do
                (var _card (JR/invoke (this :f_cards) :jm_get _i))
                (var _offset (JR/i32 (+ 2 (JR/i32 (* 4 _i)))))
                (var _left (JR/i32 (+ _x ((this :f_bounds) _offset))))
                (var _top (JR/i32 (+ _y ((this :f_bounds) (JR/i32 (+ _offset 1))))))
                (var _w ((this :f_bounds) (JR/i32 (+ _offset 2))))
                (var _h ((this :f_bounds) (JR/i32 (+ _offset 3))))
                (var _center (JR/i32 (+ _left (JR/idiv _w 2))))
                (GDSettingsDialog/jm_box _graphics _left _top _w _h (if (= _i (this :f_focused)) 0xffffff (JR/invoke _card :jm_color)))
                (GDSettingsDialog/jm_box _graphics (JR/i32 (+ _left 4)) (JR/i32 (+ _top 4)) (JR/i32 (- _w 8)) (JR/i32 (- _h 8)) (if (= _i (this :f_focused)) 0x394575 0x283253))
                (GDSettingsDialog/jm_text _graphics (string (string (JR/str (JR/i32 (+ _i 1))) "  ") (JR/str (_card :f_rarity))) (JR/i32 (+ _left 14)) (JR/i32 (+ _top (JR/idiv _h 10))) (JR/invoke _card :jm_color))
                (GDSettingsDialog/jm_center _graphics (_card :f_badge) _center (JR/i32 (+ _top (JR/idiv _h 4))))
                (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) (max 11 (min (JR/idiv _w 10) (JR/idiv _h 13)))))
                (GDSettingsDialog/jm_center _graphics (_card :f_title) _center (JR/i32 (+ _top (JR/idiv (JR/i32 (* _h 2)) 5))))
                (JR/invoke _graphics :jm_setFont _regular)
                (jm_description _graphics (_card :f_description) _center (JR/i32 (+ _top (JR/idiv (JR/i32 (* _h 11)) 20))) (JR/i32 (- _w 26)))
                (GDSettingsDialog/jm_center _graphics (_card :f_stat) _center (JR/i32 (+ _top (JR/idiv (JR/i32 (* _h 7)) 8)))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (var _button (JR/i32 (- (length (this :f_bounds)) 4)))
            (GDSettingsDialog/jm_box _graphics (JR/i32 (+ _x ((this :f_bounds) _button))) (JR/i32 (+ _y ((this :f_bounds) (JR/i32 (+ _button 1))))) ((this :f_bounds) (JR/i32 (+ _button 2))) ((this :f_bounds) (JR/i32 (+ _button 3))) (if (> (this :f_rerolls) 0) 0x395d90 0x3e4353))
            (GDSettingsDialog/jm_center _graphics (string (string (string (JR/str (this :f_rerollText)) " (") (JR/str (this :f_rerolls))) ")") (JR/i32 (+ _x (JR/idiv _width 2))) (JR/i32 (+ (JR/i32 (+ _y ((this :f_bounds) (JR/i32 (+ _button 1))))) (JR/idiv ((this :f_bounds) (JR/i32 (+ _button 3))) 2)))))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto @{:java-type "GDUpgradePicker" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_clear jm_clear :jm_clear_0 jm_clear :jm_add jm_add :types_jm_add_7 ["Any" "String" "String" "String" "String" "String" "String" "String" ]  :jm_add_7 jm_add :jm_count jm_count :jm_count_0 jm_count :jm_isOpen jm_isOpen :jm_isOpen_0 jm_isOpen :jm_rerolled jm_rerolled :jm_rerolled_1 jm_rerolled :jm_wasPicked jm_wasPicked :jm_wasPicked_1 jm_wasPicked :jm_picked jm_picked :types_jm_picked_2 ["Any" "LONG" "String" ]  :jm_picked_2 jm_picked :jm_open jm_open :types_jm_open_1 ["Any" "GDInstructionState" ]  :jm_open_1 jm_open :jm_close jm_close :types_jm_close_1 ["Any" "GDInstructionState" ]  :jm_close_1 jm_close :jm_layout jm_layout :jm_layout_2 jm_layout :jm_input jm_input :types_jm_input_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_input_2 jm_input :jm_paint jm_paint :types_jm_paint_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_paint_5 jm_paint})


