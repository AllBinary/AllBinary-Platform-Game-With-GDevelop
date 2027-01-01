;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
(ns GDRelativePointer)

(JR/register 'GDRelativePointer nil '[])

(def jsv_DEFAULT_TOUCH_SPEED (atom 0.0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_DEFAULT_TOUCH_SPEED [] (JR/ensure-init jclinit-state jclinit) @jsv_DEFAULT_TOUCH_SPEED)
(defn jstatic_set_DEFAULT_TOUCH_SPEED [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_DEFAULT_TOUCH_SPEED v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_DEFAULT_TOUCH_SPEED 2.0)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :active false)
  (JR/fdefault this :contact false)
  (JR/fdefault this :releaseWithContact false)
  (JR/fdefault this :contactId 0)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
  (JR/fdefault this :sampled false)
  (JR/fdefault this :dx 0.0)
  (JR/fdefault this :dy 0.0)
  (JR/fdefault this :touchSpeed 0.0)
    (JR/fset this :touchSpeed (GDRelativePointer/jstatic_DEFAULT_TOUCH_SPEED))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRelativePointer)] (jinit_0 o) o))

    
(defn jm_active_0 [this]
  (let []
        (JR/fget this :active)))

    
(defn jm_request_2 [this p_mouseX p_mouseY]
  (let [ l_mouseX p_mouseX l_mouseY p_mouseY](JR/method
        (if (JR/fget this :active)
            (do
            (JR/jreturn)))
        (JR/fset this :active true)
        (JR/fset this :releaseWithContact (JR/fget this :contact))
        (if (not (JR/fget this :contact))
            (do
            (JR/fset this :x l_mouseX)
            (JR/fset this :y l_mouseY)))
        (JR/fset this :sampled true)
        (JR/fset this :dx 0.0)
        (JR/fset this :dy 0.0))))
(JR/signature 'GDRelativePointer :jm_request_2 "II" 'jm_request_2)

    
(defn jm_exit_0 [this]
  (let []
        (JR/fset this :active false)
        (JR/fset this :releaseWithContact false)
        (JR/fset this :dx 0.0)
        (JR/fset this :dy 0.0)))

    
(defn jm_reset_0 [this]
  (let []
        (GDRelativePointer/jm_exit_0 this)
        (JR/fset this :contact false)
        (JR/fset this :sampled false)
        (JR/fset this :touchSpeed (GDRelativePointer/jstatic_DEFAULT_TOUCH_SPEED))))

    
(defn jm_pressed_2 [this p_id p_point]
  (let [ l_id p_id l_point p_point](JR/method
        (if (and (JR/fget this :contact) (not (== (JR/fget this :contactId) l_id)))
            (do
            (JR/jreturn)))
        (JR/fset this :contact true)
        (JR/fset this :contactId l_id)
        (JR/fset this :x (JR/invoke l_point :jm_getX_0))
        (JR/fset this :y (JR/invoke l_point :jm_getY_0))
        (JR/fset this :sampled true))))
(JR/signature 'GDRelativePointer :jm_pressed_2 "ILorg/allbinary/graphics/GPoint;" 'jm_pressed_2)

    
(defn jm_moved_3 [this p_id p_point p_ended]
  (let [ l_id p_id l_point p_point l_ended p_ended](JR/method
        (if (or (not (JR/fget this :contact)) (not (== l_id (JR/fget this :contactId))))
            (do
            (JR/jreturn)))
        (if (JR/fget this :active)
            (do
            (JR/fset this :dx (JR/add (JR/fget this :dx) (* (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getX_0) (JR/fget this :x))))) (JR/fget this :touchSpeed))))
            (JR/fset this :dy (JR/add (JR/fget this :dy) (* (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_getY_0) (JR/fget this :y))))) (JR/fget this :touchSpeed))))))
        (JR/fset this :x (JR/invoke l_point :jm_getX_0))
        (JR/fset this :y (JR/invoke l_point :jm_getY_0))
        (JR/fset this :sampled true)
        (if l_ended
            (do
            (JR/fset this :contact false)
            (if (JR/fget this :releaseWithContact)
                (do
                (GDRelativePointer/jm_exit_0 this))))))))
(JR/signature 'GDRelativePointer :jm_moved_3 "ILorg/allbinary/graphics/GPoint;Z" 'jm_moved_3)

    
(defn jm_hover_2 [this p_mouseX p_mouseY]
  (let [ l_mouseX p_mouseX l_mouseY p_mouseY](JR/method
        (if (or (or (not (JR/fget this :active)) (JR/fget this :contact)) (JR/fget this :sampled))
            (do
            (JR/jreturn)))
        (JR/fset this :dx (JR/add (JR/fget this :dx) (double (JR/c2i (unchecked-int (unchecked-subtract l_mouseX (JR/fget this :x)))))))
        (JR/fset this :dy (JR/add (JR/fget this :dy) (double (JR/c2i (unchecked-int (unchecked-subtract l_mouseY (JR/fget this :y)))))))
        (JR/fset this :x l_mouseX)
        (JR/fset this :y l_mouseY)
        (JR/fset this :sampled true))))
(JR/signature 'GDRelativePointer :jm_hover_2 "II" 'jm_hover_2)

    
(defn jm_finishFrame_0 [this]
  (let []
        (JR/fset this :sampled false)
        (JR/fset this :dx 0.0)
        (JR/fset this :dy 0.0)))



