# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Graphics/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_LEFT" args))
(defn- Graphics/jstatic_TOP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_TOP" args))
(import ../../../../java/lang/Math :as Math)
(defn- GDRichText/jnew_0 [& args] (JR/call jfile "./GDRichText" "jnew_0" args))
(defn- GDRichText/jm_rgb [& args] (JR/call jfile "./GDRichText" "jm_rgb" args))

# Screen-space speech bubble with a multiline label and optional name tag. 
# Java class GDChatBubble
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jnew_2 nil)
(var jm_update nil)
(var jm_nameLayer nil)
(var jm_paint nil)
(var jm_fallback nil)

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (jnew_2 "255;255;255" "")))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

    
(set jnew_2 (fn jnew_2 [_background _tag]
    (var this (JR/constructorTable @{:jclass "GDChatBubble" :jname "org.allbinary.game.layer.GDChatBubble" :f_background 0 :f_tag 0 :f_message nil :f_title nil :f_lines nil :f_x 0 :f_y 0 :f_width 0 :f_height 0 :f_style nil :f_nameStyle nil :f_nameLayers nil :f_pixels nil :f_heading nil} jproto))
    
    
    (put this :f_message "")
    (put this :f_title "")
    (put this :f_lines (array/new-filled 0 nil))
    
    
    
    
    (put this :f_style (GDRichText/jnew_0))
    (put this :f_nameStyle (GDRichText/jnew_0))
    (put this :f_nameLayers (array/new-filled 0 nil))
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_heading (JR/tagArray "I" (array/new-filled 0 0)))
        (set (this :f_background) (GDRichText/jm_rgb _background))
        (set (this :f_tag) (if (= _tag "") (this :f_background) (GDRichText/jm_rgb _tag)))
    this))
    
(set jm_update (fn jm_update [this _x _y _message _title]
        (set (this :f_x) _x)
        (set (this :f_y) _y)
        (set (this :f_title) _title)
        (if (not (= (this :f_message) _message))
            (do
            (set (this :f_message) _message)
            (set (this :f_lines) (JR/split _message "\n" (JR/i32 (- 1))))))))
    
(set jm_nameLayer (fn jm_nameLayer [this _layer]
        (if (or (= (length (this :f_nameLayers)) 0) (not= ((this :f_nameLayers) 0) _layer))
            (do
            (set (this :f_nameLayers) @[_layer])))))
    
(set jm_paint (fn jm_paint [this _graphics _layer]
        (set ((this :f_style) :f_size) (if (> (length (this :f_lines)) 4) 16 20))
        (set ((this :f_style) :f_color) 0)
        (var _w (max 100 (JR/i32 (+ ((_layer :f_gdObject) :f_width) 48))))
        (var _h (max 60 (JR/i32 (+ ((_layer :f_gdObject) :f_height) 36))))
        (var _px (JR/i32 (- (this :f_x) 32)))
        (var _py (JR/i32 (- (JR/i32 (- (this :f_y) 24)) _h)))
        (if (or (not= _w (this :f_width)) (not= _h (this :f_height)))
            (do
            (set (this :f_width) _w)
            (set (this :f_height) _h)
            (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul _w (JR/i32 (+ _h 24))) 0)))
            (do
                (var _row 0)
                (while (< (let [jv _row] jv) (JR/i32 (+ _h 24)))
                    (do
                (var _radius (max 0 (JR/i32 (- 10 (min _row (JR/i32 (- (JR/i32 (- _h 1)) _row)))))))
                (var _inset (if (< _row _h) (JR/i32 (- 10 (JR/d2i (math/sqrt (JR/i32 (- 100 (JR/imul _radius _radius))))))) 0))
                (var _start (if (< _row _h) _inset 32))
                (var _end (if (< _row _h) (JR/i32 (- _w _inset)) (JR/i32 (- (JR/i32 (+ (JR/i32 (+ 32 _h)) 24)) _row))))
                (do
                    (var _col _start)
                    (while (< (let [jv _col] jv) _end)
                        (do
                    (set ((this :f_pixels) (JR/i32 (+ (JR/imul _row _w) _col))) (JR/bitOr (JR/i32 0xff000000) (this :f_background))))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1))))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 _w _px _py _w (JR/i32 (+ _h 24)) true)
        (if (not (= (this :f_title) ""))
            (do
            (var _labelWidth (JR/i32 (+ 15 (JR/i32 (* (length (this :f_title)) 10)))))
            (if (not= (length (this :f_heading)) (JR/i32 (* _labelWidth 24)))
                (do
                (set (this :f_heading) (JR/tagArray "I" (array/new-filled (JR/i32 (* _labelWidth 24)) 0)))
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (length (this :f_heading)))
                        (do
                    (set ((this :f_heading) _i) (JR/bitOr (JR/i32 0xff000000) (this :f_tag))))
                        (do (set _i (JR/i32 (+ _i 1))))))))
            (JR/invoke _graphics :jm_drawRGB (this :f_heading) 0 _labelWidth (JR/i32 (- _px 3)) (JR/i32 (- _py 15)) _labelWidth 24 true)
            (if (not= (length (this :f_nameLayers)) 0)
                (do
                (set ((this :f_nameStyle) :f_size) 15)
                (set ((this :f_nameStyle) :f_color) 0xffffff)
                (JR/invoke (this :f_nameStyle) :jm_paint _graphics ((this :f_nameLayers) 0) (JR/i32 (+ _px 4)) (JR/i32 (- _py 12)))))))
        (if (not (JR/invoke (this :f_style) :jm_paint _graphics _layer (JR/i32 (+ _px 24)) (JR/i32 (+ _py 18))))
            (do
            (JR/invoke this :jm_fallback _graphics)))))
    
(set jm_fallback (fn jm_fallback [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (var _row (JR/invoke _font :jm_getHeight))
        (var _longest (JR/invoke _font :jm_stringWidth (this :f_title)))
        (do (def jeach (JR/iterableValues (this :f_lines))) (var jindex 0)
            (while (< jindex (length jeach)) (var _line (jeach jindex)) (++ jindex)
                (do
            (set _longest (max _longest (JR/invoke _font :jm_stringWidth _line))))))
        (var _left (JR/i32 (- (this :f_x) 32)))
        (var _top (JR/i32 (- (JR/i32 (- (this :f_y) 24)) (this :f_height))))
        (var _previous (JR/invoke _graphics :jm_getColor))
        (JR/invoke _graphics :jm_setColor (this :f_background))
        (JR/invoke _graphics :jm_fillRoundRect _left _top (JR/i32 (+ _longest 48)) (JR/i32 (+ (JR/imul _row (length (this :f_lines))) 36)) 20 20)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) 25)
                (do
            (JR/invoke _graphics :jm_drawLine (this :f_x) (JR/i32 (- (this :f_y) _index)) (JR/i32 (+ (this :f_x) _index)) (JR/i32 (- (this :f_y) _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _graphics :jm_setColor 0)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (length (this :f_lines)))
                (do
            (JR/invoke _graphics :jm_drawString ((this :f_lines) _index) (JR/i32 (+ _left 24)) (JR/i32 (+ (JR/i32 (+ _top 18)) (JR/imul _index _row))) (JR/bitOr (Graphics/jstatic_LEFT) (Graphics/jstatic_TOP))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (if (not (= (this :f_title) ""))
            (do
            (JR/invoke _graphics :jm_setColor (this :f_tag))
            (JR/invoke _graphics :jm_fillRoundRect (JR/i32 (- _left 3)) (JR/i32 (- _top (JR/idiv _row 2))) (JR/i32 (+ (JR/invoke _font :jm_stringWidth (this :f_title)) 16)) (JR/i32 (+ _row 6)) 10 10)
            (JR/invoke _graphics :jm_setColor 0xffffff)
            (JR/invoke _graphics :jm_drawString (this :f_title) (JR/i32 (+ _left 4)) (JR/i32 (+ (JR/i32 (- _top (JR/idiv _row 2))) 3)) (JR/bitOr (Graphics/jstatic_LEFT) (Graphics/jstatic_TOP)))))
        (JR/invoke _graphics :jm_setColor _previous)))

(set jproto @{:java-type "GDChatBubble" :java-interfaces [] :jm_update jm_update :types_jm_update_4 ["Any" "INT" "INT" "String" "String" ]  :jm_update_4 jm_update :jm_nameLayer jm_nameLayer :types_jm_nameLayer_1 ["Any" "GDGameLayer" ]  :jm_nameLayer_1 jm_nameLayer :jm_paint jm_paint :types_jm_paint_2 ["Any" "Graphics" "GDGameLayer" ]  :jm_paint_2 jm_paint :jm_fallback jm_fallback :types_jm_fallback_1 ["Any" "Graphics" ]  :jm_fallback_1 jm_fallback})


