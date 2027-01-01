# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/HashMap :as HashMap)
(defn- Image/jm_createRGBImage [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Image" "jm_createRGBImage" args))
(import ../../../../java/lang/Math :as Math)
(defn- GDWorldImage/jnew_1 [& args] (JR/call jfile "./GDWorldImage" "jnew_1" args))
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# A single optional animation binding per live layer. 
# Java class GDSkeletalSprite
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jcell_FACTORIES :jnone)
(var jstatic_FACTORIES nil)
(var jsetstatic_FACTORIES nil)
(var jnew_0 nil)
(var jm_offsetX nil)
(var jm_offsetY nil)
(var jm_scaledMillis nil)
(var jm_register nil)
(var jm_update nil)
(var jm_setMixDuration nil)
(var jm_advance nil)
(JR/aliasClass (curenv) "GDSkeletalSprite/")
(var Factory/jproto nil)
(var Factory/jnew_0 nil)
(var Factory/jm_create nil)
(var Texture/jproto nil)
(var Texture/jnew_1 nil)

# Java member class Factory
(def- jenv_Factory (make-env (curenv)))
(each jform '[
# Java class Factory
(var jproto nil)
(var jnew_0 nil)
(var jm_create nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Factory" :jname "org.allbinary.game.layer.Factory"} jproto))
    this))

        
(set jm_create (fn jm_create [this _width _height]
            (GDSkeletalSprite/jstatic_EMPTY)))

(set jproto @{:java-type "Factory" :java-interfaces [] :jm_create jm_create :jm_create_2 jm_create})

] (eval jform jenv_Factory))
(JR/mergeClass (curenv) jenv_Factory "Factory/")

# Java member class Texture
(def- jenv_Texture (make-env (curenv)))
(each jform '[
# Java class Texture
(var jproto nil)
(var jnew_1 nil)

        
(set jnew_1 (fn jnew_1 [_asset]
    (var this (JR/constructorTable @{:jclass "Texture" :jname "org.allbinary.game.layer.Texture" :f_width 0 :f_height 0 :f_pixels nil} jproto))
        
        
        
            (var _source (GDWorldImage/jm_load _asset))
            (set (this :f_width) (JR/invoke _source :jm_getWidth))
            (set (this :f_height) (JR/invoke _source :jm_getHeight))
            (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
            (JR/invoke _source :jm_getRGB (this :f_pixels) 0 (this :f_width) 0 0 (this :f_width) (this :f_height))
    this))

(set jproto @{:java-type "Texture" :java-interfaces [] })

] (eval jform jenv_Texture))
(JR/mergeClass (curenv) jenv_Texture "Texture/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jstatic_FACTORIES (fn jstatic_FACTORIES []
  (when (= jcell_FACTORIES :jnone) (set jcell_FACTORIES (HashMap/jnew_0)))
  jcell_FACTORIES))
(set jsetstatic_FACTORIES (fn jsetstatic_FACTORIES [value] (set jcell_FACTORIES value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSkeletalSprite" :jname "org.allbinary.game.layer.GDSkeletalSprite" :f_fractionalMillis 0.0 :f_horizontalAnchor 0.0 :f_verticalAnchor 0.0} jproto))
    
    
    
    this))

    
(set jm_offsetX (fn jm_offsetX [this _width]
        (JR/javaRound (* _width (this :f_horizontalAnchor)) true)))
    
(set jm_offsetY (fn jm_offsetY [this _height]
        (JR/javaRound (* _height (this :f_verticalAnchor)) true)))
    
(set jm_scaledMillis (fn jm_scaledMillis [this _elapsed _speed]
        (if (or (JR/lle _elapsed 0) (= _speed 0))
            (do
            (break 0)))
        (var _scaled (+ (this :f_fractionalMillis) (* (JR/l2d _elapsed) (math/abs _speed))))
        (var _whole (JR/d2l _scaled))
        (set (this :f_fractionalMillis) (- _scaled (JR/l2d _whole)))
        (break _whole)))
    
(set jm_register (fn jm_register [_key _factory]
        (JR/invoke (jstatic_FACTORIES) :jm_put _key _factory)))
    
(set jm_update (fn jm_update [_layer _key _millis]
        (if (= (_layer :f_skeleton) (jstatic_EMPTY))
            (do
            (var _factory (JR/invoke (jstatic_FACTORIES) :jm_get _key))
            (if (nil? _factory)
                (do
                (error (JR/newException "IllegalStateException" (string "Missing skeletal sprite factory " (JR/str _key))))))
            (var _width ((_layer :f_gdObject) :f_width))
            (var _height ((_layer :f_gdObject) :f_height))
            (if (or (<= _width 0) (<= _height 0))
                (do
                (break)))
            (set (_layer :f_skeleton) (JR/invoke _factory :jm_create _width _height))))
        (var _clip (JR/invoke (_layer :f_gdObject) :jm_getAnimationFromIndex ((_layer :f_gdObject) :f_animation)))
        (JR/invoke (_layer :f_skeleton) :jm_setMixDuration ((_layer :f_gdObject) :f_animationMixingDuration))
        (var _pixels (JR/invoke (_layer :f_skeleton) :jm_advance _clip (if (_layer :f_animationPaused) 0 (JR/invoke (_layer :f_skeleton) :jm_scaledMillis _millis ((_layer :f_gdObject) :f_timeScale)))))
        (if (not= (length _pixels) 0)
            (do
            (if (= (length (_layer :f_worldImage)) 0)
                (do
                (var _first (Image/jm_createRGBImage _pixels ((_layer :f_gdObject) :f_width) ((_layer :f_gdObject) :f_height) true))
                (set (_layer :f_worldImage) @[(GDWorldImage/jnew_1 _first)])))
            (JR/invoke ((_layer :f_worldImage) 0) :jm_setFrame _pixels)))))
    
(set jm_setMixDuration (fn jm_setMixDuration [this _seconds]
    nil))
    
(set jm_advance (fn jm_advance [this _clip _millis]
        (JR/tagArray "I" (array/new-filled 0 0))))

(set jproto @{:java-type "GDSkeletalSprite" :java-interfaces [] :jm_offsetX jm_offsetX :jm_offsetX_1 jm_offsetX :jm_offsetY jm_offsetY :jm_offsetY_1 jm_offsetY :jm_scaledMillis jm_scaledMillis :jm_scaledMillis_2 jm_scaledMillis :jm_setMixDuration jm_setMixDuration :jm_setMixDuration_1 jm_setMixDuration :jm_advance jm_advance :types_jm_advance_2 ["Any" "String" "LONG" ]  :jm_advance_2 jm_advance})


