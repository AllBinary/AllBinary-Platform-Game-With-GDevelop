# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Math :as Math)
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# A vertical ScrollableText surface with a fixed track and a draggable thumb. 
# Java class GDScrollView
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_5 nil)
(var jm_position nil)
(var jm_range nil)
(var jm_thumbY nil)
(var jm_drag nil)
(var jm_end nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDScrollView" :jname "org.allbinary.game.layer.GDScrollView" :f_width 0 :f_height 0 :f_track 0 :f_thumb 0 :f_stride 0 :f_limit 0 :f_pixels nil :f_view nil :f_pointer 0 :f_start 0 :f_initial 0 :f_thumbDrag false :f_page false :f_offset 0} jproto))
    
    
    
    
    
    
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_view (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_pointer (JR/i32 (- 1)))
    
    
    
    
    
    this))
    
(set jnew_5 (fn jnew_5 [_asset _width _height _track _thumb]
    (var this (JR/constructorTable @{:jclass "GDScrollView" :jname "org.allbinary.game.layer.GDScrollView" :f_width 0 :f_height 0 :f_track 0 :f_thumb 0 :f_stride 0 :f_limit 0 :f_pixels nil :f_view nil :f_pointer 0 :f_start 0 :f_initial 0 :f_thumbDrag false :f_page false :f_offset 0} jproto))
    
    
    
    
    
    
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_view (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_pointer (JR/i32 (- 1)))
    
    
    
    
    
        (var _atlas (GDWorldImage/jm_load _asset))
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_track) _track)
        (set (this :f_thumb) _thumb)
        (set (this :f_stride) (JR/invoke _atlas :jm_getWidth))
        (set (this :f_limit) (JR/i32 (- (JR/invoke _atlas :jm_getHeight) _height)))
        (if (or (or (< (this :f_limit) 0) (< (this :f_stride) (JR/i32 (+ _width _track)))) (> _thumb _height))
            (do
            (error (JR/newException "IllegalArgumentException" _asset))))
        (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_stride) (JR/invoke _atlas :jm_getHeight)) 0)))
        (set (this :f_view) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))
        (JR/invoke _atlas :jm_getRGB (this :f_pixels) 0 (this :f_stride) 0 0 (this :f_stride) (JR/invoke _atlas :jm_getHeight))
    this))
    
(set jm_position (fn jm_position [this]
        (this :f_offset)))
    
(set jm_range (fn jm_range [this]
        (this :f_limit)))
    
(set jm_thumbY (fn jm_thumbY [this _position]
        (if (= (this :f_limit) 0) 0 (JR/javaRound (/ (* _position (JR/i32 (- (this :f_height) (this :f_thumb)))) (this :f_limit)) true))))
    
(set jm_drag (fn jm_drag [this _id _x _y _currentY _released]
        (if (or (or (or (or (= (this :f_limit) 0) (< _x 0)) (< _y 0)) (>= _x (this :f_width))) (>= _y (this :f_height)))
            (do
            (break)))
        (if (= (this :f_pointer) (JR/i32 (- 1)))
            (do
            (set (this :f_pointer) _id)
            (set (this :f_initial) (this :f_offset))
            (set (this :f_start) _y)
            (set (this :f_thumbDrag) (and (> (this :f_track) 0) (>= _x (JR/i32 (- (this :f_width) (this :f_track))))))
            (var _top (JR/invoke this :jm_thumbY (this :f_offset)))
            (set (this :f_page) (and (this :f_thumbDrag) (or (< _y _top) (>= _y (JR/i32 (+ _top (this :f_thumb)))))))))
        (if (not= (this :f_pointer) _id)
            (do
            (break)))
        (if (this :f_page)
            (do
            (if _released
                (do
                (set (this :f_offset) (if (< _currentY (JR/invoke this :jm_thumbY (this :f_initial))) 0 (this :f_limit))))))
            (do
            (var _delta (JR/i32 (- _currentY (this :f_start))))
            (var _change (if (this :f_thumbDrag) (JR/javaRound (/ (* _delta (this :f_limit)) (max 1 (JR/i32 (- (this :f_height) (this :f_thumb))))) true) (JR/i32 (- _delta))))
            (set (this :f_offset) (max 0 (min (this :f_limit) (JR/i32 (+ (this :f_initial) _change)))))))
        (if _released
            (do
            (set (this :f_pointer) (JR/i32 (- 1)))))))
    
(set jm_end (fn jm_end [this]
        (set (this :f_pointer) (JR/i32 (- 1)))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (var _position (this :f_offset))
        (var _top (JR/invoke this :jm_thumbY _position))
        (var _textWidth (JR/i32 (- (this :f_width) (this :f_track))))
        (do
            (var _row 0)
            (while (< (let [jv _row] jv) (this :f_height))
                (while true
            (var _dest (JR/imul _row (this :f_width)))
            (JR/arraycopy (this :f_pixels) (JR/imul (JR/i32 (+ _position _row)) (this :f_stride)) (this :f_view) _dest _textWidth)
            (if (= (this :f_track) 0)
                (do
                (break)))
            (JR/arraycopy (this :f_pixels) (JR/i32 (+ (JR/imul _row (this :f_stride)) _textWidth)) (this :f_view) (JR/i32 (+ _dest _textWidth)) (this :f_track))
            (if (and (>= _row _top) (< _row (JR/i32 (+ _top (this :f_thumb)))))
                (do
                (var _start (JR/i32 (+ (JR/imul (JR/i32 (- _row _top)) (this :f_stride)) (this :f_width))))
                (do
                    (var _col 0)
                    (while (< (let [jv _col] jv) (this :f_track))
                        (do
                    (var _color ((this :f_pixels) (JR/i32 (+ _start _col))))
                    (if (> (JR/urshift _color 24) 127)
                        (do
                        (set ((this :f_view) (JR/i32 (+ (JR/i32 (+ _dest _textWidth)) _col))) _color))))
                        (do (set _col (JR/i32 (+ _col 1)))))))) (break))
                (do (set _row (JR/i32 (+ _row 1))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_view) 0 (this :f_width) _x _y (this :f_width) (this :f_height) true)))

(set jproto @{:java-type "GDScrollView" :java-interfaces [] :jm_position jm_position :jm_position_0 jm_position :jm_range jm_range :jm_range_0 jm_range :jm_thumbY jm_thumbY :jm_thumbY_1 jm_thumbY :jm_drag jm_drag :jm_drag_5 jm_drag :jm_end jm_end :jm_end_0 jm_end :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


