;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Passive GamepadTester row. Only the local input adapter updates controller state. 
(ns GDGamepadTester)

(JR/register 'GDGamepadTester nil '[])

(def jsv_NONE (atom nil))
(def jsv_CELL (atom 0))
(def jsv_MARKER (atom 0))
(def jsv_TRAVEL (atom 0))
(def jsv_WHITE (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_NONE)
(defn jstatic_set_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NONE v))
(defn jstatic_CELL [] (JR/ensure-init jclinit-state jclinit) @jsv_CELL)
(defn jstatic_set_CELL [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_CELL v))
(defn jstatic_MARKER [] (JR/ensure-init jclinit-state jclinit) @jsv_MARKER)
(defn jstatic_set_MARKER [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_MARKER v))
(defn jstatic_TRAVEL [] (JR/ensure-init jclinit-state jclinit) @jsv_TRAVEL)
(defn jstatic_set_TRAVEL [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_TRAVEL v))
(defn jstatic_WHITE [] (JR/ensure-init jclinit-state jclinit) @jsv_WHITE)
(defn jstatic_set_WHITE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_WHITE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NONE (JR/anew "Object" 1 0))
    (reset! jsv_CELL 100)
    (reset! jsv_MARKER 16)
    (reset! jsv_TRAVEL 34)
    (reset! jsv_WHITE (unchecked-int 0xffffff))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :state nil)
  (JR/fdefault this :controls nil)
  (JR/fdefault this :sceneWidth 0)
  (JR/fdefault this :sceneHeight 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :player 0)
    (JR/fset this :controls (JR/jvm-new java.util.ArrayList))
  this)

    
(defn jinit_7 [this p_state p_player p_specs p_width p_height p_sceneWidth p_sceneHeight]
  (let [ l_state p_state l_player p_player l_specs p_specs l_width p_width l_height p_height l_sceneWidth p_sceneWidth l_sceneHeight p_sceneHeight l_ (volatile! nil) l_spec (volatile! nil)]
    nil (jinitfields this)
        (JR/fset this :state l_state)
        (JR/fset this :player l_player)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :sceneWidth l_sceneWidth)
        (JR/fset this :sceneHeight l_sceneHeight)
        (let [jfe_N98629 l_specs jfi_N98629 (volatile! 0)]
            (JR/jfor false false (< @jfi_N98629 (JR/alen jfe_N98629)) (vswap! jfi_N98629 inc) (vreset! l_spec (JR/aget* jfe_N98629 @jfi_N98629))
            (if (and (== (JR/alen @l_spec) 5) (not (JR/invoke (JR/aget* @l_spec 2) :jm_isEmpty_0)))
                (do
                (JR/invoke (JR/fget this :controls) :jm_add_1 (GDGamepadTester_Control/jnew_2 l_state @l_spec)))))))
  this)

(defn jnew_7 [p_state p_player p_specs p_width p_height p_sceneWidth p_sceneHeight ]
  (let [o (JR/alloc 'GDGamepadTester)] (jinit_7 o p_state p_player p_specs p_width p_height p_sceneWidth p_sceneHeight) o))

    
(defn jm_connected_0 [this]
  (let []
        (not (JR/invoke (JR/invoke (JR/fget this :state) :jm_gamepadType_1 (JR/fget this :player)) :jm_isEmpty_0))))

    
(defn jm_direction_0 [this]
  (let [](JR/method
        (if (JR/invoke (JR/fget this :state) :jm_buttonHeld_2 (JR/fget this :player) "Right")
            (do
            (JR/jreturn "Right")))
        (if (JR/invoke (JR/fget this :state) :jm_buttonHeld_2 (JR/fget this :player) "Left")
            (do
            (JR/jreturn "Left")))
        (if (JR/invoke (JR/fget this :state) :jm_buttonHeld_2 (JR/fget this :player) "Down")
            (do
            (JR/jreturn "Down")))
        (if (JR/invoke (JR/fget this :state) :jm_buttonHeld_2 (JR/fget this :player) "Up")
            (do
            (JR/jreturn "Up")))
        "Default")))

    
(defn jm_offset_2 [this p_right p_vertical]
  (let [ l_right p_right l_vertical p_vertical]
        (java.lang.Math/round (double (* (JR/f32 (GDGamepadTester/jstatic_TRAVEL)) (JR/invoke (JR/fget this :state) :jm_axisValue_3 (JR/fget this :player) (if l_right "Right" "Left") (if l_vertical "Vertical" "Horizontal")))))))
(JR/signature 'GDGamepadTester :jm_offset_2 "ZZ" 'jm_offset_2)

    
(defn jm_draw_7 [this p_graphics p_control p_left p_top p_scale p_alpha p_direction]
  (let [ l_graphics p_graphics l_control p_control l_left p_left l_top p_top l_scale p_scale l_alpha p_alpha l_direction p_direction l_down (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_right (volatile! nil) l_screenX (volatile! nil) l_screenY (volatile! nil) l_screenW (volatile! nil) l_screenH (volatile! nil)](JR/method
        (if (and (JR/sequals "Dpad" (JR/fget l_control :name)) (not (JR/sequals l_direction (JR/fget l_control :frame))))
            (do
            (JR/jreturn)))
        (vreset! l_down (JR/invoke (JR/fget this :state) :jm_buttonHeld_2 (JR/fget this :player) (JR/fget l_control :button)))
        (vreset! l_x (JR/fget l_control :x))
        (vreset! l_y (JR/fget l_control :y))
        (vreset! l_w (GDGamepadTester/jstatic_CELL))
        (vreset! l_h (GDGamepadTester/jstatic_CELL))
        (if (JR/sequals "Cursor" (JR/fget l_control :frame))
            (do
            (vreset! l_right (JR/sequals "RightStick" (JR/fget l_control :name)))
            (vreset! l_w (GDGamepadTester/jstatic_MARKER))
            (vreset! l_h (GDGamepadTester/jstatic_MARKER))
            (vreset! l_x (unchecked-int (unchecked-add @l_x (unchecked-int (unchecked-add (JR/idiv (unchecked-int (unchecked-subtract (GDGamepadTester/jstatic_CELL) @l_w)) 2) (GDGamepadTester/jm_offset_2 this @l_right false))))))
            (vreset! l_y (unchecked-int (unchecked-add @l_y (unchecked-int (unchecked-add (JR/idiv (unchecked-int (unchecked-subtract (GDGamepadTester/jstatic_CELL) @l_h)) 2) (GDGamepadTester/jm_offset_2 this @l_right true)))))))
            (if (JR/sequals "Bar" (JR/fget l_control :frame))
            (do
            (if (not @l_down)
                (do
                (JR/jreturn)))
            (vreset! l_x (unchecked-int (unchecked-add @l_x 14)))
            (vreset! l_y (unchecked-int (unchecked-add @l_y 90)))
            (vreset! l_w 72)
            (vreset! l_h 6))))
        (vreset! l_screenX (unchecked-int (unchecked-add l_left (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_x)) l_scale)))))))
        (vreset! l_screenY (unchecked-int (unchecked-add l_top (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_y)) l_scale)))))))
        (vreset! l_screenW (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_w)) l_scale)))))
        (vreset! l_screenH (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_h)) l_scale)))))
        (if (and @l_down (not (JR/sequals "Bar" (JR/fget l_control :frame))))
            (do
            (JR/invoke l_graphics :jm_setColor_1 (unchecked-int 0xfff7bd53))
            (JR/invoke l_graphics :jm_fillRect_4 @l_screenX @l_screenY @l_screenW @l_screenH)))
        (if (and (and (== l_alpha 255) (== @l_screenW (JR/invoke (JR/invoke (JR/fget l_control :image) :jm_getSource_0) :jm_getWidth_0))) (== @l_screenH (JR/invoke (JR/invoke (JR/fget l_control :image) :jm_getSource_0) :jm_getHeight_0)))
            (do
            (JR/invoke l_graphics :jm_drawImage_4 (JR/invoke (JR/fget l_control :image) :jm_getSource_0) @l_screenX @l_screenY (bit-or (JR/sget 'Graphics "LEFT") (JR/sget 'Graphics "TOP"))))
            (do
            (JR/invoke (JR/fget l_control :image) :jm_draw_7 l_graphics @l_screenX @l_screenY 0 @l_screenW @l_screenH (bit-or (JR/ishl l_alpha 24) (GDGamepadTester/jstatic_WHITE))))))))
(JR/signature 'GDGamepadTester :jm_draw_7 "Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/canvas/GDGamepadTester$Control;IIDILjava/lang/String;" 'jm_draw_7)

    
(defn jm_paint_4 [this p_graphics p_layer p_x p_y]
  (let [ l_graphics p_graphics l_layer p_layer l_x p_x l_y p_y l_alpha (volatile! nil) l_availableWidth (volatile! nil) l_availableHeight (volatile! nil) l_scale (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_oldColor (volatile! nil) l_oldFont (volatile! nil) l_online (volatile! nil) l_direction (volatile! nil) l_ (volatile! nil) l_control (volatile! nil) l_center (volatile! nil)](JR/method
        (vreset! l_alpha (JR/i32 (JR/fget (JR/fget l_layer :gdObject) :opacity)))
        (if (<= @l_alpha 0)
            (do
            (JR/jreturn)))
        (vreset! l_availableWidth (JR/invoke l_graphics :jm_getClipWidth_0))
        (vreset! l_availableHeight (JR/invoke l_graphics :jm_getClipHeight_0))
        (vreset! l_scale (if (and (and (and (> (JR/fget this :sceneWidth) 0) (> (JR/fget this :sceneHeight) 0)) (> @l_availableWidth 0)) (> @l_availableHeight 0)) (min 1.0 (min (/ (double (double (JR/c2i @l_availableWidth))) (double (JR/c2i (JR/fget this :sceneWidth)))) (/ (double (double (JR/c2i @l_availableHeight))) (double (JR/c2i (JR/fget this :sceneHeight)))))) 1))
        (vreset! l_left (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i l_x)) @l_scale)))))
        (vreset! l_top (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i l_y)) @l_scale)))))
        (vreset! l_oldColor (JR/invoke l_graphics :jm_getColor_0))
        (vreset! l_oldFont (JR/invoke l_graphics :jm_getFont_0))
        (try (do
            (vreset! l_online (GDGamepadTester/jm_connected_0 this))
            (JR/invoke l_graphics :jm_setColor_1 (if @l_online (unchecked-int 0xff404040) (unchecked-int 0xff292929)))
            (JR/invoke l_graphics :jm_fillRect_4 @l_left @l_top (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :width))) @l_scale)))) (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :height))) @l_scale)))))
            (vreset! l_direction (GDGamepadTester/jm_direction_0 this))
            (let [jfe_N102360 (JR/invoke (JR/fget this :controls) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N102360 :jm_hasNext_0) (vreset! l_control (JR/invoke jfe_N102360 :jm_next_0))
                (GDGamepadTester/jm_draw_7 this l_graphics @l_control @l_left @l_top @l_scale @l_alpha @l_direction)))
            (vreset! l_center (unchecked-int (unchecked-add @l_left (JR/i32 (java.lang.Math/round (double (* 65.0 @l_scale)))))))
            (JR/invoke l_graphics :jm_setColor_1 (if @l_online (unchecked-int 0xffe4e4e4) (unchecked-int 0xff989898)))
            (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") (max 12 (JR/d2i (* 46.0 @l_scale)))))
            (JR/invoke l_graphics :jm_drawString_4 (str (JR/s "P") (JR/s (JR/fget this :player))) @l_center (unchecked-int (unchecked-add @l_top (JR/d2i (* 53.0 @l_scale)))) (bit-or (JR/sget 'Graphics "HCENTER") (JR/sget 'Graphics "TOP")))
            (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_PLAIN") (max 9 (JR/d2i (* 16.0 @l_scale)))))
            (JR/invoke l_graphics :jm_drawString_4 (if @l_online "Connected" "Disconnected") @l_center (unchecked-int (unchecked-add @l_top (JR/d2i (* 123.0 @l_scale)))) (bit-or (JR/sget 'Graphics "HCENTER") (JR/sget 'Graphics "TOP"))))
            (finally
            (JR/invoke l_graphics :jm_setFont_1 @l_oldFont)
            (JR/invoke l_graphics :jm_setColor_1 @l_oldColor))))))
(JR/signature 'GDGamepadTester :jm_paint_4 "Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_paint_4)


(ns GDGamepadTester_Control)

(JR/register 'GDGamepadTester_Control nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :frame nil)
  (JR/fdefault this :button nil)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
  (JR/fdefault this :image nil)
  this)

        
(defn jinit_2 [this p_state p_spec]
  (let [ l_state p_state l_spec p_spec]
    nil (jinitfields this)
            (JR/fset this :name (JR/aget* l_spec 0))
            (JR/fset this :frame (JR/aget* l_spec 1))
            (JR/fset this :image (JR/aget* (JR/invoke l_state :jm_worldImage_1 (JR/aget* l_spec 2)) 0))
            (JR/fset this :x (JR/d2i (java.lang.Double/parseDouble (JR/aget* l_spec 3))))
            (JR/fset this :y (JR/d2i (java.lang.Double/parseDouble (JR/aget* l_spec 4))))
            (if (JR/invoke (JR/fget this :name) :jm_endsWith_1 "_Button")
                (do
                (JR/fset this :button (JR/invoke (JR/fget this :name) :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength (JR/fget this :name)) 7)))))
                (if (JR/sequals "LeftTrigger" (JR/fget this :name))
                (do
                (JR/fset this :button "LT"))
                (if (JR/sequals "RightTrigger" (JR/fget this :name))
                (do
                (JR/fset this :button "RT"))
                (do
                (JR/fset this :button (JR/fget this :name)))))))
  this)

(defn jnew_2 [p_state p_spec ]
  (let [o (JR/alloc 'GDGamepadTester_Control)] (jinit_2 o p_state p_spec) o))



