# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectEditor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDProjectEditor" "jm_getInstance" args))
(defn- AllBinaryGameLayerManager/jm_getNullInstance [& args] (JR/call jfile "./AllBinaryGameLayerManager" "jm_getNullInstance" args))
(defn- GDCameraProjection/jm_getInstance [& args] (JR/call jfile "./GDCameraProjection" "jm_getInstance" args))

# Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
# Java class GDRenderView
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jm_showProject nil)
(var jm_capture nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRenderView" :jname "org.allbinary.game.layer.GDRenderView" :f_layers nil :f_left 0 :f_top 0 :f_width 0 :f_height 0 :f_excluded nil :f_projectPart nil} jproto))
    (put this :f_layers (AllBinaryGameLayerManager/jm_getNullInstance))
    
    
    
    
    (put this :f_excluded "")
    (put this :f_projectPart "")
    this))

    
(set jm_showProject (fn jm_showProject [this _part _width _height]
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_projectPart) _part)))
    
(set jm_capture (fn jm_capture [this _layers _left _top _width _height _excluded]
        (set (this :f_layers) _layers)
        (set (this :f_left) _left)
        (set (this :f_top) _top)
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_excluded) _excluded)))
    
(set jm_paint (fn jm_paint [this _graphics _x _y _width _height]
    (label jreturn
        (if (> (length (this :f_projectPart)) 0)
            (do
            (var _color (JR/invoke _graphics :jm_getColor))
            (JR/invoke (GDProjectEditor/jm_getInstance) :jm_paintPart _graphics (this :f_projectPart) _x _y (this :f_width) (this :f_height))
            (JR/invoke _graphics :jm_setColor _color)
            (return jreturn true)))
        (if (or (or (or (<= (this :f_width) 0) (<= (this :f_height) 0)) (<= _width 0)) (<= _height 0))
            (do
            (return jreturn false)))
        (var _clipX (JR/invoke _graphics :jm_getClipX))
        (var _clipY (JR/invoke _graphics :jm_getClipY))
        (var _clipW (JR/invoke _graphics :jm_getClipWidth))
        (var _clipH (JR/invoke _graphics :jm_getClipHeight))
        (if (or (or (or (>= _x (JR/i32 (+ _clipX _clipW))) (>= _y (JR/i32 (+ _clipY _clipH)))) (<= (JR/i32 (+ _x _width)) _clipX)) (<= (JR/i32 (+ _y _height)) _clipY))
            (do
            (return jreturn true)))
        (var _projection (GDCameraProjection/jm_getInstance))
        (var _saved (JR/invoke _projection :jm_clipViewport _graphics _x _y _width _height))
        (var _mapped false)
        (defer (do
            (if _mapped
                (do
                (JR/invoke _projection :jm_transform _graphics 1.0)))
            (JR/invoke _projection :jm_restoreViewport _graphics _saved _clipX _clipY _clipW _clipH))
            (try
            (do
            (set _mapped (JR/invoke _projection :jm_viewport _graphics _x _y (/ _width (this :f_width)) (/ _height (this :f_height))))
            (if (not _mapped)
                (do
                (return jreturn false)))
            (do
                (var _i (JR/i32 (- (JR/invoke (this :f_layers) :jm_getSize) 1)))
                (while (>= (let [jv _i] jv) 0)
                    (while true
                (if (not (JR/instanceOf (JR/invoke (this :f_layers) :jm_getLayerAt _i) "GDGameLayer"))
                    (do
                    (break)))
                (var _item (JR/invoke (this :f_layers) :jm_getLayerAt _i))
                (if (or (or (or (not (JR/invoke _item :jm_isVisible)) (JR/invoke _item :jm_isDestroyed)) (not= (_item :f_renderView) (jstatic_EMPTY))) (= (this :f_excluded) ((_item :f_gdObject) :f_name)))
                    (do
                    (break)))
                (JR/invoke _item :jm_paintView _graphics (this :f_left) (this :f_top) true) (break))
                    (do (set _i (JR/i32 (- _i 1)))))))
            ([jerror jfiber] (propagate jerror jfiber))))
        (return jreturn true))))

(set jproto @{:java-type "GDRenderView" :java-interfaces [] :jm_showProject jm_showProject :types_jm_showProject_3 ["Any" "String" "INT" "INT" ]  :jm_showProject_3 jm_showProject :jm_capture jm_capture :types_jm_capture_6 ["Any" "AllBinaryGameLayerManager" "INT" "INT" "INT" "INT" "String" ]  :jm_capture_6 jm_capture :jm_paint jm_paint :types_jm_paint_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_paint_5 jm_paint})


