# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/Math :as Math)
(defn- GDInstruction/jnew_6 [& args] (JR/call jfile "./GDInstruction" "jnew_6" args))
(defn- GDInstruction/jm_link [& args] (JR/call jfile "./GDInstruction" "jm_link" args))
(defn- GDPhysicsJoints/jm_enabled [& args] (JR/call jfile "./GDPhysicsJoints" "jm_enabled" args))

# Converts the JointConnector extension's marker sprites into Physics2 constraints. 
# Java class GDJointConnector
(var jproto nil)
(var jcell_ID :jnone)
(var jstatic_ID nil)
(var jsetstatic_ID nil)
(var jcell_WELD_FREQUENCY :jnone)
(var jstatic_WELD_FREQUENCY nil)
(var jsetstatic_WELD_FREQUENCY nil)
(var jcell_WELD_DAMPING :jnone)
(var jstatic_WELD_DAMPING nil)
(var jsetstatic_WELD_DAMPING nil)
(var jnew_0 nil)
(var jm_configure nil)
(var jm_contains nil)
(var jm_number nil)
(var jm_create nil)
(var jm_connect nil)
(var jm_update nil)
(var jm_execute nil)

(set jstatic_ID (fn jstatic_ID []
  (when (= jcell_ID :jnone) (set jcell_ID "JointID"))
  jcell_ID))
(set jsetstatic_ID (fn jsetstatic_ID [value] (set jcell_ID value)))

(set jstatic_WELD_FREQUENCY (fn jstatic_WELD_FREQUENCY []
  (when (= jcell_WELD_FREQUENCY :jnone) (set jcell_WELD_FREQUENCY 30))
  jcell_WELD_FREQUENCY))
(set jsetstatic_WELD_FREQUENCY (fn jsetstatic_WELD_FREQUENCY [value] (set jcell_WELD_FREQUENCY value)))

(set jstatic_WELD_DAMPING (fn jstatic_WELD_DAMPING []
  (when (= jcell_WELD_DAMPING :jnone) (set jcell_WELD_DAMPING 1))
  jcell_WELD_DAMPING))
(set jsetstatic_WELD_DAMPING (fn jsetstatic_WELD_DAMPING [value] (set jcell_WELD_DAMPING value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDJointConnector" :jname "org.allbinary.game.canvas.GDJointConnector" :f_joint 0 :f_distance 0.0 :f_frequency 0.0 :f_damping 0.0 :f_breakingForce 0.0 :f_motor false :f_speed 0.0 :f_torque 0.0 :f_limits false :f_lower 0.0 :f_upper 0.0} jproto))
    
    
    
    
    
    
    
    
    
    
    
    this))

    
(set jm_configure (fn jm_configure [this _distance _frequency _damping _breakingForce _motor _speed _torque _limits _lower _upper]
        (set (this :f_distance) _distance)
        (set (this :f_frequency) _frequency)
        (set (this :f_damping) _damping)
        (set (this :f_breakingForce) _breakingForce)
        (set (this :f_motor) _motor)
        (set (this :f_speed) _speed)
        (set (this :f_torque) _torque)
        (set (this :f_limits) _limits)
        (set (this :f_lower) _lower)
        (set (this :f_upper) _upper)))
    
(set jm_contains (fn jm_contains [_area _point]
        (var _angle (* (JR/invoke _area :jm_Angle) (/ math/pi 180)))
        (var _cos (math/cos _angle))
        (var _sin (math/sin _angle))
        (var _dx (JR/i32 (- (JR/invoke _point :jm_CenterX) (JR/invoke _area :jm_CenterX))))
        (var _dy (JR/i32 (- (JR/invoke _point :jm_CenterY) (JR/invoke _area :jm_CenterY))))
        (and (<= (math/abs (+ (* _dx _cos) (* _dy _sin))) (* (_area :f_width) 0.5)) (<= (math/abs (- (* _dy _cos) (* _dx _sin))) (* (_area :f_height) 0.5)))))
    
(set jm_number (fn jm_number [_value]
        (JR/float _value)))
    
(set jm_create (fn jm_create [this _data _operation _marker _first _second _commonAnchor]
    (label jreturn
        (var _a (if _commonAnchor (_marker :f_gdObject) (_first :f_gdObject)))
        (var _b (if _commonAnchor (_marker :f_gdObject) (_second :f_gdObject)))
        (var _x1 (JR/str (JR/invoke _a :jm_CenterX)))
        (var _y1 (JR/str (JR/invoke _a :jm_CenterY)))
        (var _x2 (JR/str (JR/invoke _b :jm_CenterX)))
        (var _y2 (JR/str (JR/invoke _b :jm_CenterY)))
        (var _angle (JR/str (JR/i32 (- (JR/invoke (_second :f_gdObject) :jm_Angle) (JR/invoke (_first :f_gdObject) :jm_Angle)))))
        (var _args nil)
        (var _type nil)
        (do (def jswitch _operation)
            (cond
                (or (= jswitch "CreateRevoluteJoints")) (do
                (set _type "Physics2::AddRevoluteJointBetweenTwoBodies")
                (set _args @["" "" _x1 _y1 "" _x2 _y2 (JR/str (this :f_limits)) _angle (jm_number (this :f_lower)) (jm_number (this :f_upper)) (JR/str (this :f_motor)) (jm_number (this :f_speed)) (jm_number (this :f_torque)) "no" ""])
                nil)
                (or (= jswitch "CreateWeldJoints")) (do
                (set _type "Physics2::AddWeldJoint")
                (set _args @["" "" _x1 _y1 "" _x2 _y2 _angle (jm_number (jstatic_WELD_FREQUENCY)) (jm_number (jstatic_WELD_DAMPING)) "no" ""])
                nil)
                (or (= jswitch "CreateDistanceJoints")) (do
                (set _type "Physics2::AddDistanceJoint")
                (set _args @["" "" _x1 _y1 "" _x2 _y2 (jm_number (this :f_distance)) (jm_number (this :f_frequency)) (jm_number (this :f_damping)) "no" ""])
                nil)
                (or (= jswitch "CreateRopeJoints")) (do
                (set _type "Physics2::AddRopeJoint")
                (set _args @["" "" _x1 _y1 "" _x2 _y2 (jm_number (this :f_distance)) "no" ""])
                nil)
                (do
                (return jreturn 0))))
        (var _action (GDInstruction/jnew_6 (_data :f_scene) (_data :f_game) (array/new-filled 0 nil) _type false _args))
        (return jreturn (JR/invoke (JR/invoke (_data :f_state) :jm_physics) :jm_connect _type _first _second _action)))))
    
(set jm_connect (fn jm_connect [this _data _operation _marker _bodies]
    (label jreturn
        (if (or (not= (this :f_joint) 0) (JR/invoke _marker :jm_isDestroyed))
            (do
            (return jreturn)))
        (var _common (or (= _operation "CreateWeldJoints") (= _operation "CreateRevoluteJoints")))
        (var _first _marker)
        (do (def jeach (JR/iterableValues _bodies)) (var jindex 0) (var jbreak false)
            (while (and (not jbreak) (< jindex (length jeach))) (var _candidate (jeach jindex)) (++ jindex)
                (while true
            (if (or (or (= _candidate _first) (= _candidate _marker)) (JR/invoke _candidate :jm_isDestroyed))
                (do
                (break)))
            (if (not (if _common (jm_contains (_candidate :f_gdObject) (_marker :f_gdObject)) (jm_contains (_marker :f_gdObject) (_candidate :f_gdObject))))
                (do
                (break)))
            (if (= _first _marker)
                (do
                (set _first _candidate)
                (GDInstruction/jm_link _first _marker))
                (do
                (set (this :f_joint) (JR/invoke this :jm_create _data _operation _marker _first _candidate _common))
                (if (not= (this :f_joint) 0)
                    (do
                    (GDInstruction/jm_link _candidate _marker)
                    (JR/invoke (_data :f_variables) :jm_set (_marker :f_gdObject) (jstatic_ID) (this :f_joint))))
                (do (set jbreak true) (break)))) (break)))))))
    
(set jm_update (fn jm_update [this _data _operation]
    (label jreturn
        (do (def jswitch _operation)
            (cond
                (or (= jswitch "SetBreakingForce")) (do
                (set (this :f_breakingForce) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "SetEnableMotor") (= jswitch "SetMotorEnabled")) (do
                (set (this :f_motor) (GDPhysicsJoints/jm_enabled (JR/invoke _data :jm_p 2)))
                nil)
                (or (= jswitch "SetMotorStrength")) (do
                (set (this :f_torque) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "SetMotorSpeed")) (do
                (set (this :f_speed) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "SetEnableAngleLimits")) (do
                (set (this :f_limits) (GDPhysicsJoints/jm_enabled (JR/invoke _data :jm_p 2)))
                nil)
                (or (= jswitch "SetClockwiseAngleLimit")) (do
                (set (this :f_upper) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "SetCounterClockwiseAngleLimit")) (do
                (set (this :f_lower) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "SetFrequency")) (do
                (set (this :f_frequency) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "SetDampingRatio")) (do
                (set (this :f_damping) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "SetMaxDistance")) (do
                (set (this :f_distance) (JR/invoke _data :jm_n 2))
                nil)
                (or (= jswitch "BreakJointIfNeeded")) (do
                (if (and (> (this :f_joint) 0) (>= (JR/invoke (JR/invoke (_data :f_state) :jm_physics) :jm_reactionForce (this :f_joint)) (this :f_breakingForce)))
                    (do
                    (JR/invoke (JR/invoke (_data :f_state) :jm_physics) :jm_remove (this :f_joint))
                    (set (this :f_joint) (JR/i32 (- 1)))))
                nil)
                (do
                (return jreturn false))))
        (return jreturn true))))
    
(set jm_execute (fn jm_execute [_data _type _picked _index]
    (label jreturn
        (var _operation (JR/substring _type (JR/i32 (+ (JR/lastIndexOf _type "::") 2))))
        (if (JR/startsWith _operation "Create")
            (do
            (var _bodies (ArrayList/jnew_0))
            (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 1) _bodies)
            (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 3) (_data :f_selection))
            (do (def jeach (JR/iterableValues (_data :f_selection))) (var jindex 0)
                (while (< jindex (length jeach)) (var _marker (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke (JR/invoke (_data :f_state) :jm_jointConnector _marker) :jm_connect _data _operation _marker _bodies))))
            (return jreturn true)))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 0) (_data :f_selection))
        (if (>= _index 0)
            (do
            (return jreturn (and (< _index (JR/invoke (_data :f_selection) :jm_size)) (JR/invoke (JR/invoke (_data :f_state) :jm_jointConnector (JR/invoke (_data :f_selection) :jm_get _index)) :jm_update _data _operation)))))
        (do (def jeach (JR/iterableValues _picked)) (var jindex 0)
            (while (< jindex (length jeach)) (var _marker (jeach jindex)) (++ jindex)
                (do
            (if (and (not (nil? _marker)) (JR/invoke (_data :f_selection) :jm_contains _marker))
                (do
                (return jreturn (JR/invoke (JR/invoke (_data :f_state) :jm_jointConnector _marker) :jm_update _data _operation)))))))
        (do (def jeach (JR/iterableValues (_data :f_selection))) (var jindex 0)
            (while (< jindex (length jeach)) (var _marker (jeach jindex)) (++ jindex)
                (do
            (if (not (JR/invoke (JR/invoke (_data :f_state) :jm_jointConnector _marker) :jm_update _data _operation))
                (do
                (return jreturn false))))))
        (return jreturn true))))

(set jproto @{:java-type "GDJointConnector" :java-interfaces [] :jm_configure jm_configure :jm_configure_10 jm_configure :jm_create jm_create :types_jm_create_6 ["Any" "GDInstruction" "String" "GDGameLayer" "GDGameLayer" "GDGameLayer" "BOOLEAN" ]  :jm_create_6 jm_create :jm_connect jm_connect :types_jm_connect_4 ["Any" "GDInstruction" "String" "GDGameLayer" "ArrayList" ]  :jm_connect_4 jm_connect :jm_update jm_update :types_jm_update_2 ["Any" "GDInstruction" "String" ]  :jm_update_2 jm_update})


