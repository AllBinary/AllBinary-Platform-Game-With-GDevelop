# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_PLAIN" args))
(import ../../../../java/lang/Math :as Math)
(defn- GDSettingsDialog/jm_box [& args] (JR/call jfile "./GDSettingsDialog" "jm_box" args))
(defn- GDSettingsDialog/jm_center [& args] (JR/call jfile "./GDSettingsDialog" "jm_center" args))

# Score and retry controls for the GameOverDialog extension. 
# Java class GDGameOverDialog
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_5 nil)
(var jm_reset nil)
(var jm_setScore nil)
(var jm_retryClicked nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_5 "" "" "" 0 (JR/tagArray "I" (array/new-filled 0 0)))))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_5 (fn jnew_5 [_header _highScore _retry _maximum _bounds]
    (var this (JR/constructorTable @{:jclass "GDGameOverDialog" :jname "org.allbinary.game.canvas.GDGameOverDialog" :f_header nil :f_highScore nil :f_retry nil :f_maximum 0 :f_bounds nil :f_ready false :f_scoreLabel nil :f_challenge nil} jproto))
    
    
    
    
    
    
    (put this :f_scoreLabel "")
    (put this :f_challenge "")
        (set (this :f_header) _header)
        (set (this :f_highScore) _highScore)
        (set (this :f_retry) _retry)
        (set (this :f_maximum) _maximum)
        (set (this :f_bounds) _bounds)
    this))
    
(set jm_reset (fn jm_reset [this]
        (set (this :f_ready) false)))
    
(set jm_setScore (fn jm_setScore [this _score]
        (set (this :f_scoreLabel) (string (string "You got " (JR/str _score)) " points!"))
        (set (this :f_challenge) (if (< _score (this :f_maximum)) (string (string "Can you get " (JR/str (this :f_maximum))) " points?") (this :f_highScore)))
        (set (this :f_ready) true)))
    
(set jm_retryClicked (fn jm_retryClicked [this _state _layer]
        (and (and (this :f_ready) (JR/invoke _layer :jm_isVisible)) (= (JR/invoke _state :jm_titleHit _layer (this :f_bounds)) 0))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y _width _height]
    (label jreturn
        (if (or (or (or (or (not (this :f_ready)) (<= _width 0)) (<= _height 0)) (<= ((this :f_bounds) 0) 0)) (<= ((this :f_bounds) 1) 0))
            (do
            (return jreturn)))
        (var _font (JR/invoke _graphics :jm_getFont))
        (var _color (JR/invoke _graphics :jm_getColor))
        (defer (do
            (JR/invoke _graphics :jm_setFont _font)
            (JR/invoke _graphics :jm_setColor _color))
            (try
            (do
            (var _center (JR/i32 (+ _x (JR/idiv _width 2))))
            (GDSettingsDialog/jm_box _graphics _x _y _width _height 0x20213b)
            (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) (max 12 (JR/idiv _height 11))))
            (GDSettingsDialog/jm_center _graphics (this :f_header) _center (JR/i32 (+ _y (JR/idiv _height 4))))
            (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_PLAIN) (max 10 (JR/idiv _height 16))))
            (GDSettingsDialog/jm_center _graphics (this :f_scoreLabel) _center (JR/i32 (+ _y (JR/idiv (JR/i32 (* _height 2)) 5))))
            (GDSettingsDialog/jm_center _graphics (this :f_challenge) _center (JR/i32 (+ _y (JR/idiv (JR/i32 (* _height 3)) 5))))
            (var _left (JR/i32 (+ _x (JR/idiv (JR/imul ((this :f_bounds) 2) _width) ((this :f_bounds) 0)))))
            (var _top (JR/i32 (+ _y (JR/idiv (JR/imul ((this :f_bounds) 3) _height) ((this :f_bounds) 1)))))
            (var _w (JR/idiv (JR/imul ((this :f_bounds) 4) _width) ((this :f_bounds) 0)))
            (var _h (JR/idiv (JR/imul ((this :f_bounds) 5) _height) ((this :f_bounds) 1)))
            (GDSettingsDialog/jm_box _graphics _left _top _w _h 0x783ac2)
            (GDSettingsDialog/jm_center _graphics (this :f_retry) (JR/i32 (+ _left (JR/idiv _w 2))) (JR/i32 (+ _top (JR/idiv _h 2)))))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto @{:java-type "GDGameOverDialog" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_setScore jm_setScore :jm_setScore_1 jm_setScore :jm_retryClicked jm_retryClicked :types_jm_retryClicked_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_retryClicked_2 jm_retryClicked :jm_paint jm_paint :types_jm_paint_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_paint_5 jm_paint})


