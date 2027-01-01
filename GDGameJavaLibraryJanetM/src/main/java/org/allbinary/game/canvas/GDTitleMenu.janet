# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Selection and hit areas for a sprite-backed GDevelop title menu. 
# Java class GDTitleMenu
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_4 nil)
(var jm_clicked nil)
(var jm_move nil)
(var jm_enable nil)
(var jm_show nil)
(var jm_reset nil)
(var jm_input nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_4 false false (array/new-filled 0 nil) (JR/tagArray "I" (array/new-filled 0 0)))))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_4 (fn jnew_4 [_horizontal _keyboard _names _bounds]
    (var this (JR/constructorTable @{:jclass "GDTitleMenu" :jname "org.allbinary.game.canvas.GDTitleMenu" :f_horizontal false :f_keyboard false :f_names nil :f_disabled nil :f_bounds nil :f_selected 0 :f_clicked nil :f_lastFrame 0 :f_focused false :f_initialized false :f_initialVisibility false} jproto))
    
    
    
    
    
    
    (put this :f_clicked "")
    (put this :f_lastFrame (JR/i32 (- 1)))
    
    
    
        (set (this :f_horizontal) _horizontal)
        (set (this :f_keyboard) _keyboard)
        (set (this :f_names) _names)
        (set (this :f_disabled) (JR/tagArray "Z" (array/new-filled (length _names) false)))
        (set (this :f_bounds) _bounds)
    this))
    
(set jm_clicked (fn jm_clicked [this]
        (this :f_clicked)))
    
(set jm_move (fn jm_move [this _step]
        (do
            (var _i 0)
            (var jbreak false)
            (while (and (not jbreak) (< (let [jv _i] jv) (length (this :f_names))))
                (while true
            (set (this :f_selected) (JR/irem (JR/i32 (+ (JR/i32 (+ (this :f_selected) _step)) (length (this :f_names)))) (length (this :f_names))))
            (if (not ((this :f_disabled) (this :f_selected)))
                (do
                (do (set jbreak true) (break)))) (break))
                (unless jbreak (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_enable (fn jm_enable [this _name _enabled]
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (this :f_names)))
                (do
            (if (= ((this :f_names) _i) _name)
                (do
                (set ((this :f_disabled) _i) (not _enabled))
                (if (and (not _enabled) (= (this :f_selected) _i))
                    (do
                    (JR/invoke this :jm_move 1))))))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_show (fn jm_show [this _layer _visible]
        (if (not (this :f_initialized))
            (do
            (set (this :f_initialVisibility) _visible)
            (set (this :f_initialized) true)))
        (JR/invoke _layer :jm_setVisible _visible)
        (set (this :f_clicked) "")
        (set (this :f_focused) false)
        (set (this :f_selected) 0)
        (if (and (> (length (this :f_disabled)) 0) ((this :f_disabled) 0))
            (do
            (JR/invoke this :jm_move 1)))))
    
(set jm_reset (fn jm_reset [this _layer]
        (set (this :f_lastFrame) (JR/i32 (- 1)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (this :f_disabled)))
                (do
            (set ((this :f_disabled) _i) false))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke this :jm_show _layer (this :f_initialVisibility))))
    
(set jm_input (fn jm_input [this _state _layer]
        (if (or (not (JR/invoke _layer :jm_isVisible)) (= (length (this :f_names)) 0))
            (do
            (break false)))
        (if (= (this :f_lastFrame) (JR/invoke _state :jm_frameIndex))
            (do
            (break (not (= (this :f_clicked) "")))))
        (set (this :f_lastFrame) (JR/invoke _state :jm_frameIndex))
        (set (this :f_clicked) "")
        (var _hit (JR/invoke _state :jm_titleHit _layer (this :f_bounds)))
        (if (and (>= _hit 0) (not ((this :f_disabled) _hit)))
            (do
            (set (this :f_selected) _hit)
            (set (this :f_focused) true)
            (set (this :f_clicked) ((this :f_names) _hit)))
            (if (this :f_keyboard)
            (do
            (var _next (or (JR/invoke _state :jm_justPressed (if (this :f_horizontal) "Right" "Down")) (JR/invoke _state :jm_justPressed (if (this :f_horizontal) "d" "s"))))
            (var _previous (or (JR/invoke _state :jm_justPressed (if (this :f_horizontal) "Left" "Up")) (JR/invoke _state :jm_justPressed (if (this :f_horizontal) "a" "w"))))
            (if (or _next _previous)
                (do
                (JR/invoke this :jm_move (if _next 1 (JR/i32 (- 1))))
                (set (this :f_focused) true)))
            (if (and (not ((this :f_disabled) (this :f_selected))) (or (JR/invoke _state :jm_justPressed "Return") (JR/invoke _state :jm_justPressed "Space")))
                (do
                (set (this :f_clicked) ((this :f_names) (this :f_selected))))))))
        (break (not (= (this :f_clicked) "")))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (this :f_names)))
                (do
            (var _index (JR/i32 (+ 2 (JR/i32 (* 4 _i)))))
            (var _left (JR/i32 (+ _x ((this :f_bounds) _index))))
            (var _top (JR/i32 (+ _y ((this :f_bounds) (JR/i32 (+ _index 1))))))
            (var _width ((this :f_bounds) (JR/i32 (+ _index 2))))
            (var _height ((this :f_bounds) (JR/i32 (+ _index 3))))
            (if ((this :f_disabled) _i)
                (do
                (JR/invoke _graphics :jm_setColor 0x393939)
                (do
                    (var _row 0)
                    (while (< (let [jv _row] jv) _height)
                        (do
                    (JR/invoke _graphics :jm_fillRect _left (JR/i32 (+ _top _row)) _width 1))
                        (do (set _row (JR/i32 (+ _row 3)))))))
                (if (and (this :f_focused) (= _i (this :f_selected)))
                (do
                (JR/invoke _graphics :jm_setColor 0xffffff)
                (JR/invoke _graphics :jm_drawRect (JR/i32 (- _left 2)) (JR/i32 (- _top 2)) (JR/i32 (+ _width 3)) (JR/i32 (+ _height 3)))))))
                (do (set _i (JR/i32 (+ _i 1))))))))

(set jproto @{:java-type "GDTitleMenu" :java-interfaces [] :jm_clicked jm_clicked :jm_clicked_0 jm_clicked :jm_move jm_move :jm_move_1 jm_move :jm_enable jm_enable :types_jm_enable_2 ["Any" "String" "BOOLEAN" ]  :jm_enable_2 jm_enable :jm_show jm_show :types_jm_show_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_show_2 jm_show :jm_reset jm_reset :types_jm_reset_1 ["Any" "GDGameLayer" ]  :jm_reset_1 jm_reset :jm_input jm_input :types_jm_input_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_input_2 jm_input :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


