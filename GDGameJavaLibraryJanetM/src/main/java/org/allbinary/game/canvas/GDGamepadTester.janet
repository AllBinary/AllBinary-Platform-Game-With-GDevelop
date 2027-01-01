# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_PLAIN" args))
(defn- Graphics/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_LEFT" args))
(defn- Graphics/jstatic_HCENTER [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_HCENTER" args))
(defn- Graphics/jstatic_TOP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_TOP" args))
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Passive GamepadTester row. Only the local input adapter updates controller state. 
# Java class GDGamepadTester
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jcell_CELL :jnone)
(var jstatic_CELL nil)
(var jsetstatic_CELL nil)
(var jcell_MARKER :jnone)
(var jstatic_MARKER nil)
(var jsetstatic_MARKER nil)
(var jcell_TRAVEL :jnone)
(var jstatic_TRAVEL nil)
(var jsetstatic_TRAVEL nil)
(var jcell_WHITE :jnone)
(var jstatic_WHITE nil)
(var jsetstatic_WHITE nil)
(var jnew_7 nil)
(var jm_connected nil)
(var jm_direction nil)
(var jm_offset nil)
(var jm_draw nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDGamepadTester/")
(var Control/jproto nil)
(var Control/jnew_2 nil)

# Java member class Control
(def- jenv_Control (make-env (curenv)))
(each jform '[
# Java class Control
(var jproto nil)
(var jnew_2 nil)

        
(set jnew_2 (fn jnew_2 [_state _spec]
    (var this (JR/constructorTable @{:jclass "Control" :jname "org.allbinary.game.canvas.Control" :f_name nil :f_frame nil :f_button nil :f_x 0 :f_y 0 :f_image nil} jproto))
        
        
        
        
        
        
            (set (this :f_name) (_spec 0))
            (set (this :f_frame) (_spec 1))
            (set (this :f_image) ((JR/invoke _state :jm_worldImage (_spec 2)) 0))
            (set (this :f_x) (JR/d2i (Double/jm_parseDouble (_spec 3))))
            (set (this :f_y) (JR/d2i (Double/jm_parseDouble (_spec 4))))
            (if (JR/endsWith (this :f_name) "_Button")
                (do
                (set (this :f_button) (JR/substring (this :f_name) 0 (JR/i32 (- (length (this :f_name)) 7)))))
                (if (= "LeftTrigger" (this :f_name))
                (do
                (set (this :f_button) "LT"))
                (if (= "RightTrigger" (this :f_name))
                (do
                (set (this :f_button) "RT"))
                (do
                (set (this :f_button) (this :f_name))))))
    this))

(set jproto @{:java-type "Control" :java-interfaces [] })

] (eval jform jenv_Control))
(JR/mergeClass (curenv) jenv_Control "Control/")

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (array/new-filled 0 nil)))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

(set jstatic_CELL (fn jstatic_CELL []
  (when (= jcell_CELL :jnone) (set jcell_CELL 100))
  jcell_CELL))
(set jsetstatic_CELL (fn jsetstatic_CELL [value] (set jcell_CELL value)))

(set jstatic_MARKER (fn jstatic_MARKER []
  (when (= jcell_MARKER :jnone) (set jcell_MARKER 16))
  jcell_MARKER))
(set jsetstatic_MARKER (fn jsetstatic_MARKER [value] (set jcell_MARKER value)))

(set jstatic_TRAVEL (fn jstatic_TRAVEL []
  (when (= jcell_TRAVEL :jnone) (set jcell_TRAVEL 34))
  jcell_TRAVEL))
(set jsetstatic_TRAVEL (fn jsetstatic_TRAVEL [value] (set jcell_TRAVEL value)))

(set jstatic_WHITE (fn jstatic_WHITE []
  (when (= jcell_WHITE :jnone) (set jcell_WHITE 0xffffff))
  jcell_WHITE))
(set jsetstatic_WHITE (fn jsetstatic_WHITE [value] (set jcell_WHITE value)))

    
(set jnew_7 (fn jnew_7 [_state _player _specs _width _height _sceneWidth _sceneHeight]
    (var this (JR/constructorTable @{:jclass "GDGamepadTester" :jname "org.allbinary.game.canvas.GDGamepadTester" :f_state nil :f_controls nil :f_sceneWidth 0 :f_sceneHeight 0 :f_width 0 :f_height 0 :f_player 0} jproto))
    
    (put this :f_controls (ArrayList/jnew_0))
    
    
    
    
    
        (set (this :f_state) _state)
        (set (this :f_player) _player)
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_sceneWidth) _sceneWidth)
        (set (this :f_sceneHeight) _sceneHeight)
        (do (def jeach (JR/iterableValues _specs)) (var jindex 0)
            (while (< jindex (length jeach)) (var _spec (jeach jindex)) (++ jindex)
                (do
            (if (and (= (length _spec) 5) (not (JR/invoke (_spec 2) :jm_isEmpty)))
                (do
                (JR/invoke (this :f_controls) :jm_add (Control/jnew_2 _state _spec)))))))
    this))
    
(set jm_connected (fn jm_connected [this]
        (not (JR/invoke (JR/invoke (this :f_state) :jm_gamepadType (this :f_player)) :jm_isEmpty))))
    
(set jm_direction (fn jm_direction [this]
        (if (JR/invoke (this :f_state) :jm_buttonHeld (this :f_player) "Right")
            (do
            (break "Right")))
        (if (JR/invoke (this :f_state) :jm_buttonHeld (this :f_player) "Left")
            (do
            (break "Left")))
        (if (JR/invoke (this :f_state) :jm_buttonHeld (this :f_player) "Down")
            (do
            (break "Down")))
        (if (JR/invoke (this :f_state) :jm_buttonHeld (this :f_player) "Up")
            (do
            (break "Up")))
        (break "Default")))
    
(set jm_offset (fn jm_offset [this _right _vertical]
        (JR/javaRound (* (jstatic_TRAVEL) (JR/invoke (this :f_state) :jm_axisValue (this :f_player) (if _right "Right" "Left") (if _vertical "Vertical" "Horizontal"))) true)))
    
(set jm_draw (fn jm_draw [this _graphics _control _left _top _scale _alpha _direction]
        (if (and (= "Dpad" (_control :f_name)) (not (= _direction (_control :f_frame))))
            (do
            (break)))
        (var _down (JR/invoke (this :f_state) :jm_buttonHeld (this :f_player) (_control :f_button)))
        (var _x (_control :f_x))
        (var _y (_control :f_y))
        (var _w (jstatic_CELL))
        (var _h (jstatic_CELL))
        (if (= "Cursor" (_control :f_frame))
            (do
            (var _right (= "RightStick" (_control :f_name)))
            (set _w (jstatic_MARKER))
            (set _h (jstatic_MARKER))
            (set _x (JR/i32 (+ _x (JR/i32 (+ (JR/idiv (JR/i32 (- (jstatic_CELL) _w)) 2) (JR/invoke this :jm_offset _right false))))))
            (set _y (JR/i32 (+ _y (JR/i32 (+ (JR/idiv (JR/i32 (- (jstatic_CELL) _h)) 2) (JR/invoke this :jm_offset _right true)))))))
            (if (= "Bar" (_control :f_frame))
            (do
            (if (not _down)
                (do
                (break)))
            (set _x (JR/i32 (+ _x 14)))
            (set _y (JR/i32 (+ _y 90)))
            (set _w 72)
            (set _h 6))))
        (var _screenX (JR/i32 (+ _left (JR/l2i (JR/javaRound (* _x _scale) false)))))
        (var _screenY (JR/i32 (+ _top (JR/l2i (JR/javaRound (* _y _scale) false)))))
        (var _screenW (JR/l2i (JR/javaRound (* _w _scale) false)))
        (var _screenH (JR/l2i (JR/javaRound (* _h _scale) false)))
        (if (and _down (not (= "Bar" (_control :f_frame))))
            (do
            (JR/invoke _graphics :jm_setColor (JR/i32 0xfff7bd53))
            (JR/invoke _graphics :jm_fillRect _screenX _screenY _screenW _screenH)))
        (if (and (and (= _alpha 255) (= _screenW (JR/invoke (JR/invoke (_control :f_image) :jm_getSource) :jm_getWidth))) (= _screenH (JR/invoke (JR/invoke (_control :f_image) :jm_getSource) :jm_getHeight)))
            (do
            (JR/invoke _graphics :jm_drawImage (JR/invoke (_control :f_image) :jm_getSource) _screenX _screenY (JR/bitOr (Graphics/jstatic_LEFT) (Graphics/jstatic_TOP))))
            (do
            (JR/invoke (_control :f_image) :jm_draw _graphics _screenX _screenY 0 _screenW _screenH (JR/bitOr (JR/i32 (blshift _alpha 24)) (jstatic_WHITE)))))))
    
(set jm_paint (fn jm_paint [this _graphics _layer _x _y]
    (label jreturn
        (var _alpha (JR/d2i ((_layer :f_gdObject) :f_opacity)))
        (if (<= _alpha 0)
            (do
            (return jreturn)))
        (var _availableWidth (JR/invoke _graphics :jm_getClipWidth))
        (var _availableHeight (JR/invoke _graphics :jm_getClipHeight))
        (var _scale (if (and (and (and (> (this :f_sceneWidth) 0) (> (this :f_sceneHeight) 0)) (> _availableWidth 0)) (> _availableHeight 0)) (min 1.0 (min (/ _availableWidth (this :f_sceneWidth)) (/ _availableHeight (this :f_sceneHeight)))) 1))
        (var _left (JR/l2i (JR/javaRound (* _x _scale) false)))
        (var _top (JR/l2i (JR/javaRound (* _y _scale) false)))
        (var _oldColor (JR/invoke _graphics :jm_getColor))
        (var _oldFont (JR/invoke _graphics :jm_getFont))
        (defer (do
            (JR/invoke _graphics :jm_setFont _oldFont)
            (JR/invoke _graphics :jm_setColor _oldColor))
            (try
            (do
            (var _online (JR/invoke this :jm_connected))
            (JR/invoke _graphics :jm_setColor (if _online (JR/i32 0xff404040) (JR/i32 0xff292929)))
            (JR/invoke _graphics :jm_fillRect _left _top (JR/l2i (JR/javaRound (* (this :f_width) _scale) false)) (JR/l2i (JR/javaRound (* (this :f_height) _scale) false)))
            (var _direction (JR/invoke this :jm_direction))
            (do (def jeach (JR/iterableValues (this :f_controls))) (var jindex 0)
                (while (< jindex (length jeach)) (var _control (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke this :jm_draw _graphics _control _left _top _scale _alpha _direction))))
            (var _center (JR/i32 (+ _left (JR/l2i (JR/javaRound (* 65 _scale) false)))))
            (JR/invoke _graphics :jm_setColor (if _online (JR/i32 0xffe4e4e4) (JR/i32 0xff989898)))
            (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) (max 12 (JR/d2i (* 46 _scale)))))
            (JR/invoke _graphics :jm_drawString (string "P" (JR/str (this :f_player))) _center (JR/i32 (+ _top (JR/d2i (* 53 _scale)))) (JR/bitOr (Graphics/jstatic_HCENTER) (Graphics/jstatic_TOP)))
            (JR/invoke _graphics :jm_setFont (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_PLAIN) (max 9 (JR/d2i (* 16 _scale)))))
            (JR/invoke _graphics :jm_drawString (if _online "Connected" "Disconnected") _center (JR/i32 (+ _top (JR/d2i (* 123 _scale)))) (JR/bitOr (Graphics/jstatic_HCENTER) (Graphics/jstatic_TOP))))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto @{:java-type "GDGamepadTester" :java-interfaces [] :jm_connected jm_connected :jm_connected_0 jm_connected :jm_direction jm_direction :jm_direction_0 jm_direction :jm_offset jm_offset :jm_offset_2 jm_offset :jm_draw jm_draw :types_jm_draw_7 ["Any" "Graphics" "Control" "INT" "INT" "DOUBLE" "INT" "String" ]  :jm_draw_7 jm_draw :jm_paint jm_paint :types_jm_paint_4 ["Any" "Graphics" "GDGameLayer" "INT" "INT" ]  :jm_paint_4 jm_paint})


