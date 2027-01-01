# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
# Java class GDRelativePointer
(var jproto nil)
(var jcell_DEFAULT_TOUCH_SPEED :jnone)
(var jstatic_DEFAULT_TOUCH_SPEED nil)
(var jsetstatic_DEFAULT_TOUCH_SPEED nil)
(var jnew_0 nil)
(var jm_active nil)
(var jm_request nil)
(var jm_exit nil)
(var jm_reset nil)
(var jm_pressed nil)
(var jm_moved nil)
(var jm_hover nil)
(var jm_finishFrame nil)

(set jstatic_DEFAULT_TOUCH_SPEED (fn jstatic_DEFAULT_TOUCH_SPEED []
  (when (= jcell_DEFAULT_TOUCH_SPEED :jnone) (set jcell_DEFAULT_TOUCH_SPEED 2))
  jcell_DEFAULT_TOUCH_SPEED))
(set jsetstatic_DEFAULT_TOUCH_SPEED (fn jsetstatic_DEFAULT_TOUCH_SPEED [value] (set jcell_DEFAULT_TOUCH_SPEED value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRelativePointer" :jname "org.allbinary.game.canvas.GDRelativePointer" :f_active false :f_contact false :f_releaseWithContact false :f_contactId 0 :f_x 0 :f_y 0 :f_sampled false :f_dx 0.0 :f_dy 0.0 :f_touchSpeed 0.0} jproto))
    
    
    
    
    
    
    
    
    
    (put this :f_touchSpeed (jstatic_DEFAULT_TOUCH_SPEED))
    this))

    
(set jm_active (fn jm_active [this]
        (this :f_active)))
    
(set jm_request (fn jm_request [this _mouseX _mouseY]
        (if (this :f_active)
            (do
            (break)))
        (set (this :f_active) true)
        (set (this :f_releaseWithContact) (this :f_contact))
        (if (not (this :f_contact))
            (do
            (set (this :f_x) _mouseX)
            (set (this :f_y) _mouseY)))
        (set (this :f_sampled) true)
        (set (this :f_dx) 0)
        (set (this :f_dy) 0)))
    
(set jm_exit (fn jm_exit [this]
        (set (this :f_active) false)
        (set (this :f_releaseWithContact) false)
        (set (this :f_dx) 0)
        (set (this :f_dy) 0)))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke this :jm_exit)
        (set (this :f_contact) false)
        (set (this :f_sampled) false)
        (set (this :f_touchSpeed) (jstatic_DEFAULT_TOUCH_SPEED))))
    
(set jm_pressed (fn jm_pressed [this _id _point]
        (if (and (this :f_contact) (not= (this :f_contactId) _id))
            (do
            (break)))
        (set (this :f_contact) true)
        (set (this :f_contactId) _id)
        (set (this :f_x) (JR/invoke _point :jm_getX))
        (set (this :f_y) (JR/invoke _point :jm_getY))
        (set (this :f_sampled) true)))
    
(set jm_moved (fn jm_moved [this _id _point _ended]
        (if (or (not (this :f_contact)) (not= _id (this :f_contactId)))
            (do
            (break)))
        (if (this :f_active)
            (do
            (set (this :f_dx) (+ (this :f_dx) (* (JR/i32 (- (JR/invoke _point :jm_getX) (this :f_x))) (this :f_touchSpeed))))
            (set (this :f_dy) (+ (this :f_dy) (* (JR/i32 (- (JR/invoke _point :jm_getY) (this :f_y))) (this :f_touchSpeed))))))
        (set (this :f_x) (JR/invoke _point :jm_getX))
        (set (this :f_y) (JR/invoke _point :jm_getY))
        (set (this :f_sampled) true)
        (if _ended
            (do
            (set (this :f_contact) false)
            (if (this :f_releaseWithContact)
                (do
                (JR/invoke this :jm_exit)))))))
    
(set jm_hover (fn jm_hover [this _mouseX _mouseY]
        (if (or (or (not (this :f_active)) (this :f_contact)) (this :f_sampled))
            (do
            (break)))
        (set (this :f_dx) (+ (this :f_dx) (JR/i32 (- _mouseX (this :f_x)))))
        (set (this :f_dy) (+ (this :f_dy) (JR/i32 (- _mouseY (this :f_y)))))
        (set (this :f_x) _mouseX)
        (set (this :f_y) _mouseY)
        (set (this :f_sampled) true)))
    
(set jm_finishFrame (fn jm_finishFrame [this]
        (set (this :f_sampled) false)
        (set (this :f_dx) 0)
        (set (this :f_dy) 0)))

(set jproto @{:java-type "GDRelativePointer" :java-interfaces [] :jm_active jm_active :jm_active_0 jm_active :jm_request jm_request :jm_request_2 jm_request :jm_exit jm_exit :jm_exit_0 jm_exit :jm_reset jm_reset :jm_reset_0 jm_reset :jm_pressed jm_pressed :types_jm_pressed_2 ["Any" "INT" "GPoint" ]  :jm_pressed_2 jm_pressed :jm_moved jm_moved :types_jm_moved_3 ["Any" "INT" "GPoint" "BOOLEAN" ]  :jm_moved_3 jm_moved :jm_hover jm_hover :jm_hover_2 jm_hover :jm_finishFrame jm_finishFrame :jm_finishFrame_0 jm_finishFrame})


