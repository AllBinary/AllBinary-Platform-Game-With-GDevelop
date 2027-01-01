# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Graphics/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_LEFT" args))
(defn- Graphics/jstatic_TOP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_TOP" args))
(defn- Image/jm_createImage [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Image" "jm_createImage" args))
(defn- Image/jm_createRGBImage [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Image" "jm_createRGBImage" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Math :as Math)

# Unscaled single-frame scene images, projected around the sprite center. 
# Java class GDWorldImage
(var jproto nil)
(var jcell_loader :jnone)
(var jstatic_loader nil)
(var jsetstatic_loader nil)
(var jnew_1 nil)
(var jnew_1 nil)
(var jm_setFrame nil)
(var jm_install nil)
(var jm_load_1 nil)
(var jm_getSource nil)
(var jm_filter nil)
(var jm_panelCoordinate nil)
(var jm_panel nil)
(var jm_tileImage nil)
(var jm_repeatedTile nil)
(var jm_tile nil)
(var jm_region nil)
(var jm_tint nil)
(var jm_draw_6 nil)
(var jm_draw_7 nil)
(JR/aliasClass (curenv) "GDWorldImage/")
(var Source/jproto nil)
(var Source/jnew_0 nil)
(var Source/jm_load_1 nil)

# Java member class Source
(def- jenv_Source (make-env (curenv)))
(each jform '[
# Java class Source
(var jproto nil)
(var jnew_0 nil)
(var jm_load_1 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Source" :jname "org.allbinary.game.layer.Source"} jproto))
    this))

        
(set jm_load_1 (fn jm_load_1 [this _resource]
            (Image/jm_createImage (string "/" (JR/str _resource)))))

(set jproto @{:java-type "Source" :java-interfaces [] :jm_load_1 jm_load_1 :types_jm_load_1 ["Any" "String" ] })

] (eval jform jenv_Source))
(JR/mergeClass (curenv) jenv_Source "Source/")

(set jstatic_loader (fn jstatic_loader []
  (when (= jcell_loader :jnone) (set jcell_loader (Source/jnew_0)))
  jcell_loader))
(set jsetstatic_loader (fn jsetstatic_loader [value] (set jcell_loader value)))

    
(set jm_setFrame (fn jm_setFrame [this _pixels]
        (if (not= (length _pixels) (JR/imul (this :f_width) (this :f_height)))
            (do
            (error (JR/newException "IllegalArgumentException" "Incorrect frame dimensions"))))
        (if (not= (length (this :f_original)) (length _pixels))
            (do
            (set (this :f_original) (JR/tagArray "I" (array/new-filled (length _pixels) 0)))))
        (JR/arraycopy _pixels 0 (this :f_original) 0 (length _pixels))
        (set (this :f_suppliedFrame) true)
        (set (this :f_lastAngle) (JR/i32 (- 1)))))
    
(set jm_install (fn jm_install [_loader]
        (set jcell_loader _loader)))
    
(set jm_load_1 (fn jm_load_1 [_resource]
        (JR/invoke (jstatic_loader) :jm_load _resource)))
    
(set jnew_1 (JR/overload jnew_1 ["String" ] (fn  [_resource]
    (var this (JR/constructorTable @{:jclass "GDWorldImage" :jname "org.allbinary.game.layer.GDWorldImage" :f_source nil :f_width 0 :f_height 0 :f_original nil :f_suppliedFrame false :f_rotated nil :f_lastWidth 0 :f_lastHeight 0 :f_lastAngle 0 :f_panelPixels nil :f_panelWidth 0 :f_panelHeight 0 :f_panelBorders nil :f_tiledPanel false :f_lastAlpha 0 :f_translucent nil :f_repeated nil :f_lastTint 0} jproto))
    
    
    
    (put this :f_original (JR/tagArray "I" (array/new-filled 0 0)))
    
    (put this :f_rotated (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    (put this :f_lastAngle (JR/i32 (- 1)))
    (put this :f_panelPixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    (put this :f_panelBorders (JR/tagArray "I" (array/new-filled 0 0)))
    
    (put this :f_lastAlpha 255)
    (put this :f_translucent (array/new-filled 0 nil))
    (put this :f_repeated (array/new-filled 0 nil))
    (put this :f_lastTint (JR/i32 0xffffffff))
        (set (this :f_source) (jm_load_1 _resource))
        (set (this :f_width) (JR/invoke (this :f_source) :jm_getWidth))
        (set (this :f_height) (JR/invoke (this :f_source) :jm_getHeight))
    this)))
    
(set jm_getSource (fn jm_getSource [this]
        (this :f_source)))
    
(set jnew_1 (JR/overload jnew_1 ["Image" ] (fn  [_image]
    (var this (JR/constructorTable @{:jclass "GDWorldImage" :jname "org.allbinary.game.layer.GDWorldImage" :f_source nil :f_width 0 :f_height 0 :f_original nil :f_suppliedFrame false :f_rotated nil :f_lastWidth 0 :f_lastHeight 0 :f_lastAngle 0 :f_panelPixels nil :f_panelWidth 0 :f_panelHeight 0 :f_panelBorders nil :f_tiledPanel false :f_lastAlpha 0 :f_translucent nil :f_repeated nil :f_lastTint 0} jproto))
    
    
    
    (put this :f_original (JR/tagArray "I" (array/new-filled 0 0)))
    
    (put this :f_rotated (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    (put this :f_lastAngle (JR/i32 (- 1)))
    (put this :f_panelPixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    (put this :f_panelBorders (JR/tagArray "I" (array/new-filled 0 0)))
    
    (put this :f_lastAlpha 255)
    (put this :f_translucent (array/new-filled 0 nil))
    (put this :f_repeated (array/new-filled 0 nil))
    (put this :f_lastTint (JR/i32 0xffffffff))
        (set (this :f_source) _image)
        (set (this :f_width) (JR/invoke _image :jm_getWidth))
        (set (this :f_height) (JR/invoke _image :jm_getHeight))
    this)))
    
(set jm_filter (fn jm_filter [this _type _amount _color]
        (var _pixels (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
        (var _result (JR/tagArray "I" (array/new-filled (length _pixels) 0)))
        (JR/invoke (this :f_source) :jm_getRGB _pixels 0 (this :f_width) 0 0 (this :f_width) (this :f_height))
        (var _size (max 1 (min _amount (max (this :f_width) (this :f_height)))))
        (var _pixelate (= _type "Pixelate"))
        (do
            (var _y 0)
            (while (< (let [jv _y] jv) (this :f_height))
                (do
            (do
                (var _x 0)
                (while (< (let [jv _x] jv) (this :f_width))
                    (while true
                (var _index (JR/i32 (+ (JR/imul _y (this :f_width)) _x)))
                (if _pixelate
                    (do
                    (var _sx (min (JR/i32 (- (this :f_width) 1)) (JR/i32 (+ (JR/imul (JR/idiv _x _size) _size) (JR/idiv _size 2)))))
                    (var _sy (min (JR/i32 (- (this :f_height) 1)) (JR/i32 (+ (JR/imul (JR/idiv _y _size) _size) (JR/idiv _size 2)))))
                    (set (_result _index) (_pixels (JR/i32 (+ (JR/imul _sy (this :f_width)) _sx)))))
                    (do
                    (set (_result _index) (_pixels _index))
                    (if (> (JR/urshift (_pixels _index) 24) 0)
                        (do
                        (break)))
                    (do
                        (var _row (max 0 (JR/i32 (- _y _size))))
                        (var jbreak false)
                        (while (and (not jbreak) (<= (let [jv _row] jv) (min (JR/i32 (- (this :f_height) 1)) (JR/i32 (+ _y _size)))))
                            (while true
                        (do
                            (var _col (max 0 (JR/i32 (- _x _size))))
                            (var jbreak false)
                            (while (and (not jbreak) (<= (let [jv _col] jv) (min (JR/i32 (- (this :f_width) 1)) (JR/i32 (+ _x _size)))))
                                (while true
                            (if (and (<= (JR/i32 (+ (JR/imul (JR/i32 (- _col _x)) (JR/i32 (- _col _x))) (JR/imul (JR/i32 (- _row _y)) (JR/i32 (- _row _y))))) (JR/imul _size _size)) (> (JR/urshift (_pixels (JR/i32 (+ (JR/imul _row (this :f_width)) _col))) 24) 0))
                                (do
                                (set (_result _index) _color)
                                (do (set jbreak true) (break)))) (break))
                                (unless jbreak (set _col (JR/i32 (+ _col 1))))))
                        (if (= (_result _index) _color)
                            (do
                            (do (set jbreak true) (break)))) (break))
                            (unless jbreak (set _row (JR/i32 (+ _row 1)))))))) (break))
                    (do (set _x (JR/i32 (+ _x 1)))))))
                (do (set _y (JR/i32 (+ _y 1))))))
        (jnew_1 (Image/jm_createRGBImage _result (this :f_width) (this :f_height) true))))
    
(set jm_panelCoordinate (fn jm_panelCoordinate [_position _span _sourceSpan _start _end _tiled]
        (var _first (max 0 (min _start (min _sourceSpan _span))))
        (var _last (max 0 (min _end (JR/i32 (- (min _sourceSpan _span) _first)))))
        (if (< _position _first)
            (do
            (break _position)))
        (if (>= _position (JR/i32 (- _span _last)))
            (do
            (break (JR/i32 (- _sourceSpan (JR/i32 (- _span _position)))))))
        (var _center (JR/i32 (- (JR/i32 (- _sourceSpan _first)) _last)))
        (if (<= _center 0)
            (do
            (break (min _first (JR/i32 (- _sourceSpan 1))))))
        (break (JR/i32 (+ _first (if _tiled (JR/irem (JR/i32 (- _position _first)) _center) (JR/idiv (JR/imul (JR/i32 (- _position _first)) _center) (JR/i32 (- (JR/i32 (- _span _first)) _last)))))))))
    
(set jm_panel (fn jm_panel [this _graphics _x _y _w _h _borders _tiled]
    (label jreturn
        (if (or (or (<= _w 0) (<= _h 0)) (JR/lgt (JR/lmul _w _h) 4194304))
            (do
            (return jreturn)))
        (if (or (or (or (not= (this :f_panelWidth) _w) (not= (this :f_panelHeight) _h)) (not= (this :f_panelBorders) _borders)) (not= (this :f_tiledPanel) _tiled))
            (do
            (if (= (length (this :f_original)) 0)
                (do
                (set (this :f_original) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
                (JR/invoke (this :f_source) :jm_getRGB (this :f_original) 0 (this :f_width) 0 0 (this :f_width) (this :f_height))))
            (if (not= (length (this :f_panelPixels)) (JR/imul _w _h))
                (do
                (set (this :f_panelPixels) (JR/tagArray "I" (array/new-filled (JR/imul _w _h) 0)))))
            (do
                (var _row 0)
                (while (< (let [jv _row] jv) _h)
                    (do
                (var _sy (jm_panelCoordinate _row _h (this :f_height) (_borders 1) (_borders 3) _tiled))
                (do
                    (var _col 0)
                    (while (< (let [jv _col] jv) _w)
                        (do
                    (var _sx (jm_panelCoordinate _col _w (this :f_width) (_borders 0) (_borders 2) _tiled))
                    (set ((this :f_panelPixels) (JR/i32 (+ (JR/imul _row _w) _col))) ((this :f_original) (JR/i32 (+ (JR/imul _sy (this :f_width)) _sx)))))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1))))))
            (set (this :f_panelWidth) _w)
            (set (this :f_panelHeight) _h)
            (set (this :f_panelBorders) _borders)
            (set (this :f_tiledPanel) _tiled)))
        (JR/invoke _graphics :jm_drawRGB (this :f_panelPixels) 0 _w _x _y _w _h true))))
    
(set jm_tileImage (fn jm_tileImage [this _opacity]
    (label jreturn
        (if (>= _opacity 255)
            (do
            (return jreturn (this :f_source))))
        (if (not= (this :f_lastAlpha) _opacity)
            (do
            (var _tinted (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
            (JR/invoke (this :f_source) :jm_getRGB _tinted 0 (this :f_width) 0 0 (this :f_width) (this :f_height))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length _tinted))
                    (do
                (var _alpha (JR/idiv (JR/imul (JR/urshift (_tinted _i) 24) _opacity) 255))
                (set (_tinted _i) (JR/bitOr (JR/bitAnd (_tinted _i) 0xffffff) (JR/i32 (blshift _alpha 24)))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (set (this :f_translucent) @[(Image/jm_createRGBImage _tinted (this :f_width) (this :f_height) true)])
            (set (this :f_lastAlpha) _opacity)))
        (return jreturn ((this :f_translucent) 0)))))
    
(set jm_repeatedTile (fn jm_repeatedTile [this]
        (if (= (length (this :f_repeated)) 0)
            (do
            (var _width (JR/imul (JR/idiv 256 (this :f_width)) (this :f_width)))
            (var _height (JR/imul (JR/idiv 256 (this :f_height)) (this :f_height)))
            (var _sourcePixels (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
            (JR/invoke (this :f_source) :jm_getRGB _sourcePixels 0 (this :f_width) 0 0 (this :f_width) (this :f_height))
            (var _pixels (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))
            (do
                (var _y 0)
                (while (< (let [jv _y] jv) _height)
                    (do
                (do
                    (var _x 0)
                    (while (< (let [jv _x] jv) _width)
                        (do
                    (JR/arraycopy _sourcePixels (JR/imul (JR/irem _y (this :f_height)) (this :f_width)) _pixels (JR/i32 (+ (JR/imul _y _width) _x)) (this :f_width)))
                        (do (set _x (JR/i32 (+ _x (this :f_width))))))))
                    (do (set _y (JR/i32 (+ _y 1))))))
            (set (this :f_repeated) @[(Image/jm_createRGBImage _pixels _width _height true)])))
        ((this :f_repeated) 0)))
    
(set jm_tile (fn jm_tile [this _graphics _x _y _w _h _offsetX _offsetY _opacity]
    (label jreturn
        (if (<= _opacity 0)
            (do
            (return jreturn)))
        (var _repeat (and (and (and (and (and (and (not (this :f_suppliedFrame)) (>= _opacity 255)) (> (this :f_width) 0)) (> (this :f_height) 0)) (<= (this :f_width) 128)) (<= (this :f_height) 128)) (JR/lgt (JR/lmul _w _h) (JR/lmul 256 256))))
        (var _tile (if (this :f_suppliedFrame) (this :f_source) (if _repeat (JR/invoke this :jm_repeatedTile) (JR/invoke this :jm_tileImage _opacity))))
        (var _tileWidth (JR/invoke _tile :jm_getWidth))
        (var _tileHeight (JR/invoke _tile :jm_getHeight))
        (var _left (max _x (JR/invoke _graphics :jm_getClipX)))
        (var _top (max _y (JR/invoke _graphics :jm_getClipY)))
        (var _right (min (JR/i32 (+ _x _w)) (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth)))))
        (var _bottom (min (JR/i32 (+ _y _h)) (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight)))))
        (do
            (var _row _top)
            (while (< _row _bottom)
                (do
            (var _sy (JR/math_floorMod (JR/i32 (+ (JR/i32 (- _row _y)) _offsetY)) _tileHeight))
            (var _rows (min (JR/i32 (- _tileHeight _sy)) (JR/i32 (- _bottom _row))))
            (do
                (var _col _left)
                (while (< _col _right)
                    (do
                (var _sx (JR/math_floorMod (JR/i32 (+ (JR/i32 (- _col _x)) _offsetX)) _tileWidth))
                (var _columns (min (JR/i32 (- _tileWidth _sx)) (JR/i32 (- _right _col))))
                (if (this :f_suppliedFrame)
                    (do
                    (JR/invoke _graphics :jm_drawRGB (this :f_original) (JR/i32 (+ (JR/imul _sy _tileWidth) _sx)) _tileWidth _col _row _columns _rows true))
                    (do
                    (JR/invoke _graphics :jm_drawRegion _tile _sx _sy _columns _rows 0 _col _row (JR/bitOr (Graphics/jstatic_LEFT) (Graphics/jstatic_TOP)))))
                (set _col (JR/i32 (+ _col _columns))))))
            (set _row (JR/i32 (+ _row _rows)))))))))
    
(set jm_region (fn jm_region [this _graphics _x _y _maskX _maskY _maskWidth _maskHeight]
        (var _left (max _x _maskX))
        (var _top (max _y _maskY))
        (var _right (min (JR/i32 (+ _x (this :f_width))) (JR/i32 (+ _maskX _maskWidth))))
        (var _bottom (min (JR/i32 (+ _y (this :f_height))) (JR/i32 (+ _maskY _maskHeight))))
        (if (and (< _left _right) (< _top _bottom))
            (do
            (JR/invoke _graphics :jm_drawRegion (this :f_source) (JR/i32 (- _left _x)) (JR/i32 (- _top _y)) (JR/i32 (- _right _left)) (JR/i32 (- _bottom _top)) 0 _left _top (JR/bitOr (Graphics/jstatic_LEFT) (Graphics/jstatic_TOP)))))))
    
(set jm_tint (fn jm_tint [_pixel _tint]
        (if (= _tint (JR/i32 0xffffffff))
            (do
            (break _pixel)))
        (var _alpha (JR/idiv (JR/imul (JR/urshift _pixel 24) (JR/urshift _tint 24)) 255))
        (var _red (JR/idiv (JR/imul (JR/bitAnd (brshift _pixel 16) 255) (JR/bitAnd (brshift _tint 16) 255)) 255))
        (var _green (JR/idiv (JR/imul (JR/bitAnd (brshift _pixel 8) 255) (JR/bitAnd (brshift _tint 8) 255)) 255))
        (var _blue (JR/idiv (JR/imul (JR/bitAnd _pixel 255) (JR/bitAnd _tint 255)) 255))
        (break (JR/bitOr (JR/bitOr (JR/bitOr (JR/i32 (blshift _alpha 24)) (JR/i32 (blshift _red 16))) (JR/i32 (blshift _green 8))) _blue))))
    
(set jm_draw_6 (fn jm_draw_6 [this _graphics _x _y _angle _w _h]
        (JR/invoke this :jm_draw _graphics _x _y _angle _w _h (JR/i32 0xffffffff))))
    
(set jm_draw_7 (fn jm_draw_7 [this _graphics _x _y _angle _w _h _tint]
    (label jreturn
        (if (or (<= _w 0) (<= _h 0))
            (do
            (return jreturn)))
        (var _heading (JR/math_floorMod _angle 360))
        (if (and (and (and (and (this :f_suppliedFrame) (= _heading 0)) (= _w (this :f_width))) (= _h (this :f_height))) (= _tint (JR/i32 0xffffffff)))
            (do
            (JR/invoke _graphics :jm_drawRGB (this :f_original) 0 _w _x _y _w _h true)
            (return jreturn)))
        (if (and (not (this :f_suppliedFrame)) (or (and (and (and (= _tint (JR/i32 0xffffffff)) (= _heading 0)) (= _w (this :f_width))) (= _h (this :f_height))) (JR/lgt (JR/lmul _w _h) 1048576)))
            (do
            (var _left (max _x (JR/invoke _graphics :jm_getClipX)))
            (var _top (max _y (JR/invoke _graphics :jm_getClipY)))
            (var _right (min (JR/i32 (+ _x (this :f_width))) (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth)))))
            (var _bottom (min (JR/i32 (+ _y (this :f_height))) (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight)))))
            (if (and (< _left _right) (< _top _bottom))
                (do
                (JR/invoke _graphics :jm_drawRegion (this :f_source) (JR/i32 (- _left _x)) (JR/i32 (- _top _y)) (JR/i32 (- _right _left)) (JR/i32 (- _bottom _top)) 0 _left _top (JR/bitOr (Graphics/jstatic_LEFT) (Graphics/jstatic_TOP)))))
            (return jreturn)))
        (var _columns (if (= _heading 0) _w (JR/d2i (math/ceil (JR/math_hypot _w _h)))))
        (var _rows (if (= _heading 0) _h _columns))
        (var _drawX (JR/i32 (+ _x (JR/idiv (JR/i32 (- _w _columns)) 2))))
        (var _drawY (JR/i32 (+ _y (JR/idiv (JR/i32 (- _h _rows)) 2))))
        (if (or (or (or (<= (JR/i32 (+ _drawX _columns)) (JR/invoke _graphics :jm_getClipX)) (<= (JR/i32 (+ _drawY _rows)) (JR/invoke _graphics :jm_getClipY))) (>= _drawX (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth))))) (>= _drawY (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight)))))
            (do
            (return jreturn)))
        (if (= (length (this :f_original)) 0)
            (do
            (set (this :f_original) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
            (JR/invoke (this :f_source) :jm_getRGB (this :f_original) 0 (this :f_width) 0 0 (this :f_width) (this :f_height))))
        (if (not= (length (this :f_rotated)) (JR/imul _columns _rows))
            (do
            (set (this :f_rotated) (JR/tagArray "I" (array/new-filled (JR/imul _columns _rows) 0)))))
        (if (or (or (or (not= (this :f_lastAngle) _heading) (not= (this :f_lastWidth) _w)) (not= (this :f_lastHeight) _h)) (not= (this :f_lastTint) _tint))
            (do
            (var _cos (math/cos (* _heading (/ math/pi 180))))
            (var _sin (math/sin (* _heading (/ math/pi 180))))
            (do
                (var _row 0)
                (while (< (let [jv _row] jv) _rows)
                    (do
                (var _dy (- (+ _row 0.5) (* _rows 0.5)))
                (do
                    (var _col 0)
                    (while (< (let [jv _col] jv) _columns)
                        (do
                    (var _dx (- (+ _col 0.5) (* _columns 0.5)))
                    (var _sx (JR/d2i (math/floor (+ (* (this :f_width) 0.5) (/ (* (+ (* _cos _dx) (* _sin _dy)) (this :f_width)) _w)))))
                    (var _sy (JR/d2i (math/floor (+ (* (this :f_height) 0.5) (/ (* (+ (* (- _sin) _dx) (* _cos _dy)) (this :f_height)) _h)))))
                    (set ((this :f_rotated) (JR/i32 (+ (JR/imul _row _columns) _col))) (if (or (or (or (< _sx 0) (< _sy 0)) (>= _sx (this :f_width))) (>= _sy (this :f_height))) 0 (jm_tint ((this :f_original) (JR/i32 (+ (JR/imul _sy (this :f_width)) _sx))) _tint))))
                        (do (set _col (JR/i32 (+ _col 1)))))))
                    (do (set _row (JR/i32 (+ _row 1))))))
            (set (this :f_lastWidth) _w)
            (set (this :f_lastHeight) _h)
            (set (this :f_lastAngle) _heading)
            (set (this :f_lastTint) _tint)))
        (JR/invoke _graphics :jm_drawRGB (this :f_rotated) 0 _columns _drawX _drawY _columns _rows true))))

(set jproto @{:java-type "GDWorldImage" :java-interfaces [] :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_getSource jm_getSource :jm_getSource_0 jm_getSource :jm_filter jm_filter :types_jm_filter_3 ["Any" "String" "INT" "INT" ]  :jm_filter_3 jm_filter :jm_panel jm_panel :types_jm_panel_7 ["Any" "Graphics" "INT" "INT" "INT" "INT" "[I" "BOOLEAN" ]  :jm_panel_7 jm_panel :jm_tileImage jm_tileImage :jm_tileImage_1 jm_tileImage :jm_repeatedTile jm_repeatedTile :jm_repeatedTile_0 jm_repeatedTile :jm_tile jm_tile :types_jm_tile_8 ["Any" "Graphics" "INT" "INT" "INT" "INT" "INT" "INT" "INT" ]  :jm_tile_8 jm_tile :jm_region jm_region :types_jm_region_7 ["Any" "Graphics" "INT" "INT" "INT" "INT" "INT" "INT" ]  :jm_region_7 jm_region :jm_draw_6 jm_draw_6 :types_jm_draw_6 ["Any" "Graphics" "INT" "INT" "INT" "INT" "INT" ]  :jm_draw_7 jm_draw_7 :types_jm_draw_7 ["Any" "Graphics" "INT" "INT" "INT" "INT" "INT" "INT" ] })


