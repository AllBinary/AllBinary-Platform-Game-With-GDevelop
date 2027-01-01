;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; A single optional animation binding per live layer. 
(ns GDSkeletalSprite)

(JR/register 'GDSkeletalSprite nil '[])

(def jsv_EMPTY (atom nil))
(def jsv_FACTORIES (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))
(defn jstatic_FACTORIES [] (JR/ensure-init jclinit-state jclinit) @jsv_FACTORIES)
(defn jstatic_set_FACTORIES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_FACTORIES v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDSkeletalSprite/jnew_0))
    (reset! jsv_FACTORIES (JR/jvm-new java.util.HashMap))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :fractionalMillis 0.0)
  (JR/fdefault this :horizontalAnchor 0.0)
  (JR/fdefault this :verticalAnchor 0.0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSkeletalSprite)] (jinit_0 o) o))

    
(defn jm_offsetX_1 [this p_width]
  (let [ l_width p_width]
        (java.lang.Math/round (double (* (JR/f32 l_width) (JR/fget this :horizontalAnchor))))))
(JR/signature 'GDSkeletalSprite :jm_offsetX_1 "I" 'jm_offsetX_1)

    
(defn jm_offsetY_1 [this p_height]
  (let [ l_height p_height]
        (java.lang.Math/round (double (* (JR/f32 l_height) (JR/fget this :verticalAnchor))))))
(JR/signature 'GDSkeletalSprite :jm_offsetY_1 "I" 'jm_offsetY_1)

    
(defn jm_scaledMillis_2 [this p_elapsed p_speed]
  (let [ l_elapsed p_elapsed l_speed p_speed l_scaled (volatile! nil) l_whole (volatile! nil)](JR/method
        (if (or (<= l_elapsed 0) (== l_speed 0.0))
            (do
            (JR/jreturn 0)))
        (vreset! l_scaled (JR/add (JR/fget this :fractionalMillis) (unchecked-multiply l_elapsed (abs (double (JR/c2i l_speed))))))
        (vreset! l_whole (JR/d2l @l_scaled))
        (JR/fset this :fractionalMillis (- @l_scaled (double (JR/c2i @l_whole))))
        @l_whole)))
(JR/signature 'GDSkeletalSprite :jm_scaledMillis_2 "JF" 'jm_scaledMillis_2)

    
(defn jm_register_2 [p_key p_factory]
  (let [this nil l_key p_key l_factory p_factory]
        (JR/invoke (GDSkeletalSprite/jstatic_FACTORIES) :jm_put_2 l_key l_factory)))

    
(defn jm_update_3 [p_layer p_key p_millis]
  (let [this nil l_layer p_layer l_key p_key l_millis p_millis l_factory (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_clip (volatile! nil) l_pixels (volatile! nil) l_first (volatile! nil)](JR/method
        (if (JR/eq (JR/fget l_layer :skeleton) (GDSkeletalSprite/jstatic_EMPTY))
            (do
            (vreset! l_factory (JR/invoke (GDSkeletalSprite/jstatic_FACTORIES) :jm_get_1 l_key))
            (if (nil? @l_factory)
                (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalStateException (str (JR/s "Missing skeletal sprite factory ") (JR/s l_key))))))
            (vreset! l_width (JR/fget (JR/fget l_layer :gdObject) :width))
            (vreset! l_height (JR/fget (JR/fget l_layer :gdObject) :height))
            (if (or (<= @l_width 0) (<= @l_height 0))
                (do
                (JR/jreturn)))
            (JR/fset l_layer :skeleton (JR/invoke @l_factory :jm_create_2 @l_width @l_height))))
        (vreset! l_clip (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimationFromIndex_1 (JR/fget (JR/fget l_layer :gdObject) :animation)))
        (JR/invoke (JR/fget l_layer :skeleton) :jm_setMixDuration_1 (JR/fget (JR/fget l_layer :gdObject) :animationMixingDuration))
        (vreset! l_pixels (JR/invoke (JR/fget l_layer :skeleton) :jm_advance_2 @l_clip (if (JR/fget l_layer :animationPaused) 0 (JR/invoke (JR/fget l_layer :skeleton) :jm_scaledMillis_2 l_millis (JR/fget (JR/fget l_layer :gdObject) :timeScale)))))
        (if (not (== (JR/alen @l_pixels) 0))
            (do
            (if (== (JR/alen (JR/fget l_layer :worldImage)) 0)
                (do
                (vreset! l_first (JR/scall 'Image :jm_createRGBImage_4 @l_pixels (JR/fget (JR/fget l_layer :gdObject) :width) (JR/fget (JR/fget l_layer :gdObject) :height) true))
                (JR/fset l_layer :worldImage (JR/afrom "Object" 1 [(GDWorldImage/jnew_1 @l_first)]))))
            (JR/invoke (JR/aget* (JR/fget l_layer :worldImage) 0) :jm_setFrame_1 @l_pixels))))))

    
(defn jm_setMixDuration_1 [this p_seconds]
  (let [ l_seconds p_seconds]
        nil))
(JR/signature 'GDSkeletalSprite :jm_setMixDuration_1 "F" 'jm_setMixDuration_1)

    
(defn jm_advance_2 [this p_clip p_millis]
  (let [ l_clip p_clip l_millis p_millis]
        (JR/anew "INT" 1 0)))
(JR/signature 'GDSkeletalSprite :jm_advance_2 "Ljava/lang/String;J" 'jm_advance_2)


(ns GDSkeletalSprite_Factory)

(JR/register 'GDSkeletalSprite_Factory nil '[])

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
  (let [o (JR/alloc 'GDSkeletalSprite_Factory)] (jinit_0 o) o))

        
(defn jm_create_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
            (GDSkeletalSprite/jstatic_EMPTY)))
(JR/signature 'GDSkeletalSprite_Factory :jm_create_2 "II" 'jm_create_2)


(ns GDSkeletalSprite_Texture)

(JR/register 'GDSkeletalSprite_Texture nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :pixels nil)
  this)

        
(defn jinit_1 [this p_asset]
  (let [ l_asset p_asset l_source (volatile! nil)]
    nil (jinitfields this)
            (vreset! l_source (JR/scall 'GDWorldImage :jm_load_1 l_asset))
            (JR/fset this :width (JR/invoke @l_source :jm_getWidth_0))
            (JR/fset this :height (JR/invoke @l_source :jm_getHeight_0))
            (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
            (JR/invoke @l_source :jm_getRGB_7 (JR/fget this :pixels) 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height)))
  this)

(defn jnew_1 [p_asset ]
  (let [o (JR/alloc 'GDSkeletalSprite_Texture)] (jinit_1 o p_asset) o))



