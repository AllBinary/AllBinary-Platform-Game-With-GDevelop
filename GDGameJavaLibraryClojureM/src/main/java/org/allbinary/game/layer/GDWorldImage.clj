;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Unscaled single-frame scene images, projected around the sprite center. 
(ns GDWorldImage)

(JR/register 'GDWorldImage nil '[])

(def jsv_loader (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_loader [] (JR/ensure-init jclinit-state jclinit) @jsv_loader)
(defn jstatic_set_loader [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_loader v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_loader (GDWorldImage_Source/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :source nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :original nil)
  (JR/fdefault this :suppliedFrame false)
  (JR/fdefault this :rotated nil)
  (JR/fdefault this :lastWidth 0)
  (JR/fdefault this :lastHeight 0)
  (JR/fdefault this :lastAngle 0)
  (JR/fdefault this :panelPixels nil)
  (JR/fdefault this :panelWidth 0)
  (JR/fdefault this :panelHeight 0)
  (JR/fdefault this :panelBorders nil)
  (JR/fdefault this :tiledPanel false)
  (JR/fdefault this :lastAlpha 0)
  (JR/fdefault this :translucent nil)
  (JR/fdefault this :repeated nil)
  (JR/fdefault this :lastTint 0)
    (JR/fset this :original (JR/anew "INT" 1 0))
    (JR/fset this :rotated (JR/anew "INT" 1 0))
    (JR/fset this :lastAngle (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :panelPixels (JR/anew "INT" 1 0))
    (JR/fset this :panelBorders (JR/anew "INT" 1 0))
    (JR/fset this :lastAlpha 255)
    (JR/fset this :translucent (JR/anew "Object" 1 0))
    (JR/fset this :repeated (JR/anew "Object" 1 0))
    (JR/fset this :lastTint (unchecked-int 0xffffffff))
  this)

    
(defn jm_setFrame_1 [this p_pixels]
  (locking this (let [ l_pixels p_pixels]
        (if (not (== (JR/alen l_pixels) (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Incorrect frame dimensions"))))
        (if (not (== (JR/alen (JR/fget this :original)) (JR/alen l_pixels)))
            (do
            (JR/fset this :original (JR/anew "INT" 1 (JR/alen l_pixels)))))
        (JR/arraycopy l_pixels 0 (JR/fget this :original) 0 (JR/alen l_pixels))
        (JR/fset this :suppliedFrame true)
        (JR/fset this :lastAngle (unchecked-int (unchecked-negate (JR/c2i 1)))))))
(JR/signature 'GDWorldImage :jm_setFrame_1 "[I" 'jm_setFrame_1)

    
(defn jm_install_1 [p_loader]
  (let [this nil l_loader p_loader]
        (GDWorldImage/jstatic_set_loader l_loader)))

    
(defn jm_load_1 [p_resource]
  (let [this nil l_resource p_resource]
        (JR/invoke (GDWorldImage/jstatic_loader) :jm_load_1 l_resource)))

    
(defn jinit_1_oLjava_lang_String_ [this p_resource]
  (let [ l_resource p_resource]
    nil (jinitfields this)
        (JR/fset this :source (GDWorldImage/jm_load_1 l_resource))
        (JR/fset this :width (JR/invoke (JR/fget this :source) :jm_getWidth_0))
        (JR/fset this :height (JR/invoke (JR/fget this :source) :jm_getHeight_0)))
  this)

(declare jinit_1_oLjava_lang_String_ jinit_1_oLjavax_microedition_lcdui_Image_)
(defn jinit_1 [& jargs]
  (JR/overload "jinit_1" [["Ljava/lang/String;" jinit_1_oLjava_lang_String_]["Ljavax/microedition/lcdui/Image;" jinit_1_oLjavax_microedition_lcdui_Image_]] (rest jargs) jargs))

(defn jnew_1 [p_resource ]
  (let [o (JR/alloc 'GDWorldImage)] (jinit_1 o p_resource) o))

    
(defn jm_getSource_0 [this]
  (let []
        (JR/fget this :source)))

    
(defn jinit_1_oLjavax_microedition_lcdui_Image_ [this p_image]
  (let [ l_image p_image]
    nil (jinitfields this)
        (JR/fset this :source l_image)
        (JR/fset this :width (JR/invoke l_image :jm_getWidth_0))
        (JR/fset this :height (JR/invoke l_image :jm_getHeight_0)))
  this)

    
(defn jm_filter_3 [this p_type p_amount p_color]
  (let [ l_type p_type l_amount p_amount l_color p_color l_pixels (volatile! nil) l_result (volatile! nil) l_size (volatile! nil) l_pixelate (volatile! nil) l_index (volatile! nil) l_col (volatile! nil) l_row (volatile! nil) l_sx (volatile! nil) l_sy (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
        (vreset! l_result (JR/anew "INT" 1 (JR/alen @l_pixels)))
        (JR/invoke (JR/fget this :source) :jm_getRGB_7 @l_pixels 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height))
        (vreset! l_size (max 1 (min l_amount (max (JR/fget this :width) (JR/fget this :height)))))
        (vreset! l_pixelate (JR/sequals l_type "Pixelate"))
        (do (vreset! l_y 0)
            (JR/jfor false false (< @l_y (JR/fget this :height)) (do (JR/vinc l_y 1 :int false))
            (do (vreset! l_x 0)
                (JR/jfor false true (< @l_x (JR/fget this :width)) (do (JR/vinc l_x 1 :int false))
                (vreset! l_index (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y (JR/fget this :width))) @l_x)))
                (if @l_pixelate
                    (do
                    (vreset! l_sx (min (unchecked-int (unchecked-subtract (JR/fget this :width) 1)) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/idiv @l_x @l_size) @l_size)) (JR/idiv @l_size 2)))))
                    (vreset! l_sy (min (unchecked-int (unchecked-subtract (JR/fget this :height) 1)) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/idiv @l_y @l_size) @l_size)) (JR/idiv @l_size 2)))))
                    (JR/aset* @l_result @l_index (JR/aget* @l_pixels (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_sy (JR/fget this :width))) @l_sx)))))
                    (do
                    (JR/aset* @l_result @l_index (JR/aget* @l_pixels @l_index))
                    (if (> (JR/urshift (JR/aget* @l_pixels @l_index) 24) 0)
                        (do
                        (JR/jcontinue)))
                    (do (vreset! l_row (max 0 (unchecked-int (unchecked-subtract @l_y @l_size))))
                        (JR/jfor true false (<= @l_row (min (unchecked-int (unchecked-subtract (JR/fget this :height) 1)) (unchecked-int (unchecked-add @l_y @l_size)))) (do (JR/vinc l_row 1 :int false))
                        (do (vreset! l_col (max 0 (unchecked-int (unchecked-subtract @l_x @l_size))))
                            (JR/jfor true false (<= @l_col (min (unchecked-int (unchecked-subtract (JR/fget this :width) 1)) (unchecked-int (unchecked-add @l_x @l_size)))) (do (JR/vinc l_col 1 :int false))
                            (if (and (<= (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_col @l_x)) (unchecked-int (unchecked-subtract @l_col @l_x)))) (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_row @l_y)) (unchecked-int (unchecked-subtract @l_row @l_y)))))) (unchecked-int (unchecked-multiply @l_size @l_size))) (> (JR/urshift (JR/aget* @l_pixels (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :width))) @l_col))) 24) 0))
                                (do
                                (JR/aset* @l_result @l_index l_color)
                                (JR/jbreak)))))
                        (if (== (JR/aget* @l_result @l_index) l_color)
                            (do
                            (JR/jbreak)))))))))))
        (GDWorldImage/jnew_1 (JR/scall 'Image :jm_createRGBImage_4 @l_result (JR/fget this :width) (JR/fget this :height) true))))
(JR/signature 'GDWorldImage :jm_filter_3 "Ljava/lang/String;II" 'jm_filter_3)

    
(defn jm_panelCoordinate_6 [p_position p_span p_sourceSpan p_start p_end p_tiled]
  (let [this nil l_position p_position l_span p_span l_sourceSpan p_sourceSpan l_start p_start l_end p_end l_tiled p_tiled l_first (volatile! nil) l_last (volatile! nil) l_center (volatile! nil)](JR/method
        (vreset! l_first (max 0 (min l_start (min l_sourceSpan l_span))))
        (vreset! l_last (max 0 (min l_end (- (min l_sourceSpan l_span) @l_first))))
        (if (< l_position @l_first)
            (do
            (JR/jreturn l_position)))
        (if (>= l_position (unchecked-int (unchecked-subtract l_span @l_last)))
            (do
            (JR/jreturn (unchecked-int (unchecked-subtract l_sourceSpan (unchecked-int (unchecked-subtract l_span l_position)))))))
        (vreset! l_center (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract l_sourceSpan @l_first)) @l_last)))
        (if (<= @l_center 0)
            (do
            (JR/jreturn (min @l_first (unchecked-int (unchecked-subtract l_sourceSpan 1))))))
        (unchecked-int (unchecked-add @l_first (if l_tiled (rem (unchecked-int (unchecked-subtract l_position @l_first)) @l_center) (JR/idiv (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract l_position @l_first)) @l_center)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract l_span @l_first)) @l_last)))))))))

    
(defn jm_panel_7 [this p_graphics p_x p_y p_w p_h p_borders p_tiled]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_w p_w l_h p_h l_borders p_borders l_tiled p_tiled l_sy (volatile! nil) l_sx (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)](JR/method
        (if (or (or (<= l_w 0) (<= l_h 0)) (> (unchecked-multiply l_w l_h) 4194304))
            (do
            (JR/jreturn)))
        (if (or (or (or (not (== (JR/fget this :panelWidth) l_w)) (not (== (JR/fget this :panelHeight) l_h))) (not (JR/eq (JR/fget this :panelBorders) l_borders))) (not= (JR/fget this :tiledPanel) l_tiled))
            (do
            (if (== (JR/alen (JR/fget this :original)) 0)
                (do
                (JR/fset this :original (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
                (JR/invoke (JR/fget this :source) :jm_getRGB_7 (JR/fget this :original) 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height))))
            (if (not (== (JR/alen (JR/fget this :panelPixels)) (unchecked-int (unchecked-multiply l_w l_h))))
                (do
                (JR/fset this :panelPixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply l_w l_h))))))
            (do (vreset! l_row 0)
                (JR/jfor false false (< @l_row l_h) (do (JR/vinc l_row 1 :int false))
                (vreset! l_sy (GDWorldImage/jm_panelCoordinate_6 @l_row l_h (JR/fget this :height) (JR/aget* l_borders 1) (JR/aget* l_borders 3) l_tiled))
                (do (vreset! l_col 0)
                    (JR/jfor false false (< @l_col l_w) (do (JR/vinc l_col 1 :int false))
                    (vreset! l_sx (GDWorldImage/jm_panelCoordinate_6 @l_col l_w (JR/fget this :width) (JR/aget* l_borders 0) (JR/aget* l_borders 2) l_tiled))
                    (JR/aset* (JR/fget this :panelPixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row l_w)) @l_col)) (JR/aget* (JR/fget this :original) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_sy (JR/fget this :width))) @l_sx))))))))
            (JR/fset this :panelWidth l_w)
            (JR/fset this :panelHeight l_h)
            (JR/fset this :panelBorders l_borders)
            (JR/fset this :tiledPanel l_tiled)))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :panelPixels) 0 l_w l_x l_y l_w l_h true))))
(JR/signature 'GDWorldImage :jm_panel_7 "Ljavax/microedition/lcdui/Graphics;IIII[IZ" 'jm_panel_7)

    
(defn jm_tileImage_1 [this p_opacity]
  (let [ l_opacity p_opacity l_tinted (volatile! nil) l_alpha (volatile! nil) l_i (volatile! nil)](JR/method
        (if (>= l_opacity 255)
            (do
            (JR/jreturn (JR/fget this :source))))
        (if (not (== (JR/fget this :lastAlpha) l_opacity))
            (do
            (vreset! l_tinted (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
            (JR/invoke (JR/fget this :source) :jm_getRGB_7 @l_tinted 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen @l_tinted)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_alpha (JR/idiv (unchecked-int (unchecked-multiply (JR/urshift (JR/aget* @l_tinted @l_i) 24) l_opacity)) 255))
                (JR/aset* @l_tinted @l_i (bit-or (bit-and (JR/aget* @l_tinted @l_i) (unchecked-int 0xffffff)) (JR/ishl @l_alpha 24)))))
            (JR/fset this :translucent (JR/afrom "Object" 1 [(JR/scall 'Image :jm_createRGBImage_4 @l_tinted (JR/fget this :width) (JR/fget this :height) true)]))
            (JR/fset this :lastAlpha l_opacity)))
        (JR/aget* (JR/fget this :translucent) 0))))
(JR/signature 'GDWorldImage :jm_tileImage_1 "I" 'jm_tileImage_1)

    
(defn jm_repeatedTile_0 [this]
  (let [ l_width (volatile! nil) l_height (volatile! nil) l_sourcePixels (volatile! nil) l_pixels (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (if (== (JR/alen (JR/fget this :repeated)) 0)
            (do
            (vreset! l_width (unchecked-int (unchecked-multiply (JR/idiv 256 (JR/fget this :width)) (JR/fget this :width))))
            (vreset! l_height (unchecked-int (unchecked-multiply (JR/idiv 256 (JR/fget this :height)) (JR/fget this :height))))
            (vreset! l_sourcePixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
            (JR/invoke (JR/fget this :source) :jm_getRGB_7 @l_sourcePixels 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height))
            (vreset! l_pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_width @l_height))))
            (do (vreset! l_y 0)
                (JR/jfor false false (< @l_y @l_height) (do (JR/vinc l_y 1 :int false))
                (do (vreset! l_x 0)
                    (JR/jfor false false (< @l_x @l_width) (do (vreset! l_x (unchecked-int (unchecked-add @l_x (JR/fget this :width)))))
                    (JR/arraycopy @l_sourcePixels (unchecked-int (unchecked-multiply (rem @l_y (JR/fget this :height)) (JR/fget this :width))) @l_pixels (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y @l_width)) @l_x)) (JR/fget this :width))))))
            (JR/fset this :repeated (JR/afrom "Object" 1 [(JR/scall 'Image :jm_createRGBImage_4 @l_pixels @l_width @l_height true)]))))
        (JR/aget* (JR/fget this :repeated) 0)))

    
(defn jm_tile_8 [this p_graphics p_x p_y p_w p_h p_offsetX p_offsetY p_opacity]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_w p_w l_h p_h l_offsetX p_offsetX l_offsetY p_offsetY l_opacity p_opacity l_repeat (volatile! nil) l_tile (volatile! nil) l_tileWidth (volatile! nil) l_tileHeight (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_sy (volatile! nil) l_rows (volatile! nil) l_sx (volatile! nil) l_columns (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)](JR/method
        (if (<= l_opacity 0)
            (do
            (JR/jreturn)))
        (vreset! l_repeat (and (and (and (and (and (and (not (JR/fget this :suppliedFrame)) (>= l_opacity 255)) (> (JR/fget this :width) 0)) (> (JR/fget this :height) 0)) (<= (JR/fget this :width) 128)) (<= (JR/fget this :height) 128)) (> (unchecked-multiply l_w l_h) (unchecked-multiply 256 256))))
        (vreset! l_tile (if (JR/fget this :suppliedFrame) (JR/fget this :source) (if @l_repeat (GDWorldImage/jm_repeatedTile_0 this) (GDWorldImage/jm_tileImage_1 this l_opacity))))
        (vreset! l_tileWidth (JR/invoke @l_tile :jm_getWidth_0))
        (vreset! l_tileHeight (JR/invoke @l_tile :jm_getHeight_0))
        (vreset! l_left (max l_x (JR/invoke l_graphics :jm_getClipX_0)))
        (vreset! l_top (max l_y (JR/invoke l_graphics :jm_getClipY_0)))
        (vreset! l_right (min (unchecked-int (unchecked-add l_x l_w)) (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0)))))
        (vreset! l_bottom (min (unchecked-int (unchecked-add l_y l_h)) (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0)))))
        (do (vreset! l_row @l_top)
            (JR/jfor false false (< @l_row @l_bottom) (do )
            (vreset! l_sy (java.lang.Math/floorMod (double (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_row l_y)) l_offsetY))) (double @l_tileHeight)))
            (vreset! l_rows (min (unchecked-int (unchecked-subtract @l_tileHeight @l_sy)) (unchecked-int (unchecked-subtract @l_bottom @l_row))))
            (do (vreset! l_col @l_left)
                (JR/jfor false false (< @l_col @l_right) (do )
                (vreset! l_sx (java.lang.Math/floorMod (double (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_col l_x)) l_offsetX))) (double @l_tileWidth)))
                (vreset! l_columns (min (unchecked-int (unchecked-subtract @l_tileWidth @l_sx)) (unchecked-int (unchecked-subtract @l_right @l_col))))
                (if (JR/fget this :suppliedFrame)
                    (do
                    (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :original) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_sy @l_tileWidth)) @l_sx)) @l_tileWidth @l_col @l_row @l_columns @l_rows true))
                    (do
                    (JR/invoke l_graphics :jm_drawRegion_9 @l_tile @l_sx @l_sy @l_columns @l_rows 0 @l_col @l_row (bit-or (JR/sget 'Graphics "LEFT") (JR/sget 'Graphics "TOP")))))
                (vreset! l_col (unchecked-int (unchecked-add @l_col @l_columns)))))
            (vreset! l_row (unchecked-int (unchecked-add @l_row @l_rows))))))))
(JR/signature 'GDWorldImage :jm_tile_8 "Ljavax/microedition/lcdui/Graphics;IIIIIII" 'jm_tile_8)

    
(defn jm_region_7 [this p_graphics p_x p_y p_maskX p_maskY p_maskWidth p_maskHeight]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_maskX p_maskX l_maskY p_maskY l_maskWidth p_maskWidth l_maskHeight p_maskHeight l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil)]
        (vreset! l_left (max l_x l_maskX))
        (vreset! l_top (max l_y l_maskY))
        (vreset! l_right (min (unchecked-int (unchecked-add l_x (JR/fget this :width))) (unchecked-int (unchecked-add l_maskX l_maskWidth))))
        (vreset! l_bottom (min (unchecked-int (unchecked-add l_y (JR/fget this :height))) (unchecked-int (unchecked-add l_maskY l_maskHeight))))
        (if (and (< @l_left @l_right) (< @l_top @l_bottom))
            (do
            (JR/invoke l_graphics :jm_drawRegion_9 (JR/fget this :source) (unchecked-int (unchecked-subtract @l_left l_x)) (unchecked-int (unchecked-subtract @l_top l_y)) (unchecked-int (unchecked-subtract @l_right @l_left)) (unchecked-int (unchecked-subtract @l_bottom @l_top)) 0 @l_left @l_top (bit-or (JR/sget 'Graphics "LEFT") (JR/sget 'Graphics "TOP")))))))
(JR/signature 'GDWorldImage :jm_region_7 "Ljavax/microedition/lcdui/Graphics;IIIIII" 'jm_region_7)

    
(defn jm_tint_2 [p_pixel p_tint]
  (let [this nil l_pixel p_pixel l_tint p_tint l_alpha (volatile! nil) l_red (volatile! nil) l_green (volatile! nil) l_blue (volatile! nil)](JR/method
        (if (== l_tint (unchecked-int 0xffffffff))
            (do
            (JR/jreturn l_pixel)))
        (vreset! l_alpha (JR/idiv (unchecked-int (unchecked-multiply (JR/urshift l_pixel 24) (JR/urshift l_tint 24))) 255))
        (vreset! l_red (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/ishr l_pixel 16) 255) (bit-and (JR/ishr l_tint 16) 255))) 255))
        (vreset! l_green (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/ishr l_pixel 8) 255) (bit-and (JR/ishr l_tint 8) 255))) 255))
        (vreset! l_blue (JR/idiv (unchecked-int (unchecked-multiply (bit-and l_pixel 255) (bit-and l_tint 255))) 255))
        (bit-or (bit-or (bit-or (JR/ishl @l_alpha 24) (JR/ishl @l_red 16)) (JR/ishl @l_green 8)) @l_blue))))

    
(defn jm_draw_6 [this p_graphics p_x p_y p_angle p_w p_h]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_angle p_angle l_w p_w l_h p_h]
        (GDWorldImage/jm_draw_7 this l_graphics l_x l_y l_angle l_w l_h (unchecked-int 0xffffffff))))
(JR/signature 'GDWorldImage :jm_draw_6 "Ljavax/microedition/lcdui/Graphics;IIIII" 'jm_draw_6)

    
(defn jm_draw_7 [this p_graphics p_x p_y p_angle p_w p_h p_tint]
  (locking this (let [ l_graphics p_graphics l_x p_x l_y p_y l_angle p_angle l_w p_w l_h p_h l_tint p_tint l_heading (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_columns (volatile! nil) l_rows (volatile! nil) l_drawX (volatile! nil) l_drawY (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_dy (volatile! nil) l_dx (volatile! nil) l_sx (volatile! nil) l_sy (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)](JR/method
        (if (or (<= l_w 0) (<= l_h 0))
            (do
            (JR/jreturn)))
        (vreset! l_heading (java.lang.Math/floorMod (double l_angle) (double 360)))
        (if (and (and (and (and (JR/fget this :suppliedFrame) (== @l_heading 0)) (== l_w (JR/fget this :width))) (== l_h (JR/fget this :height))) (== l_tint (unchecked-int 0xffffffff)))
            (do
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :original) 0 l_w l_x l_y l_w l_h true)
            (JR/jreturn)))
        (if (and (not (JR/fget this :suppliedFrame)) (or (and (and (and (== l_tint (unchecked-int 0xffffffff)) (== @l_heading 0)) (== l_w (JR/fget this :width))) (== l_h (JR/fget this :height))) (> (unchecked-multiply l_w l_h) 1048576)))
            (do
            (vreset! l_left (max l_x (JR/invoke l_graphics :jm_getClipX_0)))
            (vreset! l_top (max l_y (JR/invoke l_graphics :jm_getClipY_0)))
            (vreset! l_right (min (unchecked-int (unchecked-add l_x (JR/fget this :width))) (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0)))))
            (vreset! l_bottom (min (unchecked-int (unchecked-add l_y (JR/fget this :height))) (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0)))))
            (if (and (< @l_left @l_right) (< @l_top @l_bottom))
                (do
                (JR/invoke l_graphics :jm_drawRegion_9 (JR/fget this :source) (unchecked-int (unchecked-subtract @l_left l_x)) (unchecked-int (unchecked-subtract @l_top l_y)) (unchecked-int (unchecked-subtract @l_right @l_left)) (unchecked-int (unchecked-subtract @l_bottom @l_top)) 0 @l_left @l_top (bit-or (JR/sget 'Graphics "LEFT") (JR/sget 'Graphics "TOP")))))
            (JR/jreturn)))
        (vreset! l_columns (if (== @l_heading 0) l_w (JR/d2i (java.lang.Math/ceil (double (java.lang.Math/hypot (double l_w) (double l_h)))))))
        (vreset! l_rows (if (== @l_heading 0) l_h @l_columns))
        (vreset! l_drawX (unchecked-int (unchecked-add l_x (JR/idiv (unchecked-int (unchecked-subtract l_w @l_columns)) 2))))
        (vreset! l_drawY (unchecked-int (unchecked-add l_y (JR/idiv (unchecked-int (unchecked-subtract l_h @l_rows)) 2))))
        (if (or (or (or (<= (unchecked-int (unchecked-add @l_drawX @l_columns)) (JR/invoke l_graphics :jm_getClipX_0)) (<= (unchecked-int (unchecked-add @l_drawY @l_rows)) (JR/invoke l_graphics :jm_getClipY_0))) (>= @l_drawX (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0))))) (>= @l_drawY (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0)))))
            (do
            (JR/jreturn)))
        (if (== (JR/alen (JR/fget this :original)) 0)
            (do
            (JR/fset this :original (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
            (JR/invoke (JR/fget this :source) :jm_getRGB_7 (JR/fget this :original) 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height))))
        (if (not (== (JR/alen (JR/fget this :rotated)) (unchecked-int (unchecked-multiply @l_columns @l_rows))))
            (do
            (JR/fset this :rotated (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_columns @l_rows))))))
        (if (or (or (or (not (== (JR/fget this :lastAngle) @l_heading)) (not (== (JR/fget this :lastWidth) l_w))) (not (== (JR/fget this :lastHeight) l_h))) (not (== (JR/fget this :lastTint) l_tint)))
            (do
            (vreset! l_cos (java.lang.Math/cos (double (java.lang.Math/toRadians (double @l_heading)))))
            (vreset! l_sin (java.lang.Math/sin (double (java.lang.Math/toRadians (double @l_heading)))))
            (do (vreset! l_row 0)
                (JR/jfor false false (< @l_row @l_rows) (do (JR/vinc l_row 1 :int false))
                (vreset! l_dy (- (JR/add (double (JR/c2i @l_row)) 0.5) (* (double (JR/c2i @l_rows)) 0.5)))
                (do (vreset! l_col 0)
                    (JR/jfor false false (< @l_col @l_columns) (do (JR/vinc l_col 1 :int false))
                    (vreset! l_dx (- (JR/add (double (JR/c2i @l_col)) 0.5) (* (double (JR/c2i @l_columns)) 0.5)))
                    (vreset! l_sx (JR/d2i (java.lang.Math/floor (double (JR/add (* (double (JR/c2i (JR/fget this :width))) 0.5) (/ (double (* (JR/add (* @l_cos @l_dx) (* @l_sin @l_dy)) (double (JR/c2i (JR/fget this :width))))) (double (JR/c2i l_w))))))))
                    (vreset! l_sy (JR/d2i (java.lang.Math/floor (double (JR/add (* (double (JR/c2i (JR/fget this :height))) 0.5) (/ (double (* (JR/add (* (- @l_sin) @l_dx) (* @l_cos @l_dy)) (double (JR/c2i (JR/fget this :height))))) (double (JR/c2i l_h))))))))
                    (JR/aset* (JR/fget this :rotated) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row @l_columns)) @l_col)) (if (or (or (or (< @l_sx 0) (< @l_sy 0)) (>= @l_sx (JR/fget this :width))) (>= @l_sy (JR/fget this :height))) 0 (GDWorldImage/jm_tint_2 (JR/aget* (JR/fget this :original) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_sy (JR/fget this :width))) @l_sx))) l_tint)))))))
            (JR/fset this :lastWidth l_w)
            (JR/fset this :lastHeight l_h)
            (JR/fset this :lastAngle @l_heading)
            (JR/fset this :lastTint l_tint)))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :rotated) 0 @l_columns @l_drawX @l_drawY @l_columns @l_rows true)))))
(JR/signature 'GDWorldImage :jm_draw_7 "Ljavax/microedition/lcdui/Graphics;IIIIII" 'jm_draw_7)


(ns GDWorldImage_Source)

(JR/register 'GDWorldImage_Source nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDWorldImage_Source)] (jinit_0 o) o))

        
(defn jm_load_1 [this p_resource]
  (let [ l_resource p_resource]
            (JR/scall 'Image :jm_createImage_1 (str (JR/s "/") (JR/s l_resource)))))
(JR/signature 'GDWorldImage_Source :jm_load_1 "Ljava/lang/String;" 'jm_load_1)



