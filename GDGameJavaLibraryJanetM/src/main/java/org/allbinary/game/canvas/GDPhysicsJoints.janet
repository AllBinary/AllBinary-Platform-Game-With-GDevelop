# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Vec2/jm_of [& args] (JR/call jfile "../../../../org/jbox2d/common/Vec2" "jm_of" args))
(defn- DistanceJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/DistanceJointDef" "jnew_0" args))
(defn- FrictionJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/FrictionJointDef" "jnew_0" args))
(defn- PrismaticJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/PrismaticJointDef" "jnew_0" args))
(defn- PulleyJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/PulleyJointDef" "jnew_0" args))
(defn- RevoluteJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/RevoluteJointDef" "jnew_0" args))
(defn- RopeJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/RopeJointDef" "jnew_0" args))
(defn- WeldJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/WeldJointDef" "jnew_0" args))
(defn- WheelJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/WheelJointDef" "jnew_0" args))
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/Math :as Math)

# Build a constraint from the two independent world-space anchors supplied by Physics2. 
# Java class GDPhysicsJoints
(var jproto nil)
(var jnew_0 nil)
(var jm_enabled nil)
(var jm_angle nil)
(var jm_axis nil)
(var jm_position nil)
(var jm_create nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPhysicsJoints" :jname "org.allbinary.game.canvas.GDPhysicsJoints"} jproto))
    this))
    
(set jm_enabled (fn jm_enabled [_value]
        (or (or (JR/equalsIgnoreCase "yes" _value) (= "1" _value)) (Boolean/jm_parseBoolean _value))))
    
(set jm_angle (fn jm_angle [_degrees]
        (JR/f32 (* _degrees (/ math/pi 180)))))
    
(set jm_axis (fn jm_axis [_owner _degrees]
        (var _angle (- (* _degrees (/ math/pi 180)) (JR/invoke _owner :jm_getAngle)))
        (Vec2/jm_of (JR/f32 (math/cos _angle)) (JR/f32 (math/sin _angle)))))
    
(set jm_position (fn jm_position [_action _index _scale]
        (Vec2/jm_of (/ (JR/f32 (JR/invoke _action :jm_n _index)) _scale) (/ (JR/f32 (JR/invoke _action :jm_n (JR/i32 (+ _index 1)))) _scale))))
    
(set jm_create (fn jm_create [_type _a _b _data _scale]
        (var _first (jm_position _data 2 _scale))
        (var _second (jm_position _data 5 _scale))
        (var _localA (JR/invoke _a :jm_getLocalPoint _first))
        (var _localB (JR/invoke _b :jm_getLocalPoint _second))
        (var _result nil)
        (if (= "Physics2::AddDistanceJoint" _type)
            (do
            (var _distance (DistanceJointDef/jnew_0))
            (JR/invoke _distance :jm_initialize _a _b _first _second)
            (if (> (JR/invoke _data :jm_n 7) 0)
                (do
                (set (_distance :f_length) (JR/d2i (/ (JR/f32 (JR/invoke _data :jm_n 7)) _scale)))))
            (set (_distance :f_frequencyHz) (JR/f32 (max 0 (JR/invoke _data :jm_n 8))))
            (set (_distance :f_dampingRatio) (if (= (JR/invoke (JR/invoke _data :jm_p 9) :jm_length) 0) 1 (JR/f32 (max 0 (JR/invoke _data :jm_n 9)))))
            (set _result _distance))
            (if (= "Physics2::AddRevoluteJointBetweenTwoBodies" _type)
            (do
            (var _pivot (RevoluteJointDef/jnew_0))
            (JR/invoke (_pivot :f_localAnchorA) :jm_set _localA)
            (JR/invoke (_pivot :f_localAnchorB) :jm_set _localB)
            (set (_pivot :f_enableLimit) (jm_enabled (JR/invoke _data :jm_p 7)))
            (set (_pivot :f_referenceAngle) (jm_angle (JR/invoke _data :jm_n 8)))
            (set (_pivot :f_lowerAngle) (jm_angle (JR/invoke _data :jm_n 9)))
            (set (_pivot :f_upperAngle) (jm_angle (JR/invoke _data :jm_n 10)))
            (set (_pivot :f_enableMotor) (jm_enabled (JR/invoke _data :jm_p 11)))
            (set (_pivot :f_motorSpeed) (jm_angle (JR/invoke _data :jm_n 12)))
            (set (_pivot :f_maxMotorTorque) (JR/f32 (max 0 (JR/invoke _data :jm_n 13))))
            (set _result _pivot))
            (if (= "Physics2::AddPrismaticJoint" _type)
            (do
            (var _slider (PrismaticJointDef/jnew_0))
            (JR/invoke (_slider :f_localAnchorA) :jm_set _localA)
            (JR/invoke (_slider :f_localAnchorB) :jm_set _localB)
            (JR/invoke (_slider :f_localAxisA) :jm_set (jm_axis _a (JR/invoke _data :jm_n 7)))
            (set (_slider :f_referenceAngle) (jm_angle (JR/invoke _data :jm_n 8)))
            (set (_slider :f_enableLimit) (jm_enabled (JR/invoke _data :jm_p 9)))
            (set (_slider :f_lowerTranslation) (/ (JR/f32 (JR/invoke _data :jm_n 10)) _scale))
            (set (_slider :f_upperTranslation) (/ (JR/f32 (JR/invoke _data :jm_n 11)) _scale))
            (set (_slider :f_enableMotor) (jm_enabled (JR/invoke _data :jm_p 12)))
            (set (_slider :f_motorSpeed) (/ (JR/f32 (JR/invoke _data :jm_n 13)) _scale))
            (set (_slider :f_maxMotorForce) (JR/f32 (max 0 (JR/invoke _data :jm_n 14))))
            (set _result _slider))
            (if (= "Physics2::AddPulleyJoint" _type)
            (do
            (var _pulley (PulleyJointDef/jnew_0))
            (var _ratio (JR/f32 (JR/invoke _data :jm_n 13)))
            (JR/invoke _pulley :jm_initialize _a _b (jm_position _data 7 _scale) (jm_position _data 9 _scale) _first _second (if (> _ratio 0) _ratio 1))
            (if (> (JR/invoke _data :jm_n 11) 0)
                (do
                (set (_pulley :f_lengthA) (/ (JR/f32 (JR/invoke _data :jm_n 11)) _scale))))
            (if (> (JR/invoke _data :jm_n 12) 0)
                (do
                (set (_pulley :f_lengthB) (/ (JR/f32 (JR/invoke _data :jm_n 12)) _scale))))
            (set _result _pulley))
            (if (= "Physics2::AddWheelJoint" _type)
            (do
            (var _wheel (WheelJointDef/jnew_0))
            (JR/invoke (_wheel :f_localAnchorA) :jm_set _localA)
            (JR/invoke (_wheel :f_localAnchorB) :jm_set _localB)
            (JR/invoke (_wheel :f_localAxisA) :jm_set (jm_axis _a (JR/invoke _data :jm_n 7)))
            (set (_wheel :f_frequencyHz) (if (> (JR/invoke _data :jm_n 8) 0) (JR/f32 (JR/invoke _data :jm_n 8)) 1))
            (set (_wheel :f_dampingRatio) (JR/f32 (max 0 (JR/invoke _data :jm_n 9))))
            (set (_wheel :f_enableMotor) (jm_enabled (JR/invoke _data :jm_p 10)))
            (set (_wheel :f_motorSpeed) (jm_angle (JR/invoke _data :jm_n 11)))
            (set (_wheel :f_maxMotorTorque) (JR/f32 (max 0 (JR/invoke _data :jm_n 12))))
            (set _result _wheel))
            (if (= "Physics2::AddWeldJoint" _type)
            (do
            (var _weld (WeldJointDef/jnew_0))
            (JR/invoke (_weld :f_localAnchorA) :jm_set _localA)
            (JR/invoke (_weld :f_localAnchorB) :jm_set _localB)
            (set (_weld :f_referenceAngle) (jm_angle (JR/invoke _data :jm_n 7)))
            (set (_weld :f_frequencyHz) (if (> (JR/invoke _data :jm_n 8) 0) (JR/f32 (JR/invoke _data :jm_n 8)) 1))
            (set (_weld :f_dampingRatio) (JR/f32 (max 0 (JR/invoke _data :jm_n 9))))
            (set _result _weld))
            (if (= "Physics2::AddRopeJoint" _type)
            (do
            (var _rope (RopeJointDef/jnew_0))
            (JR/invoke (_rope :f_localAnchorA) :jm_set _localA)
            (JR/invoke (_rope :f_localAnchorB) :jm_set _localB)
            (set (_rope :f_maxLength) (if (> (JR/invoke _data :jm_n 7) 0) (/ (JR/f32 (JR/invoke _data :jm_n 7)) _scale) (JR/invoke (JR/invoke _second :jm_sub _first) :jm_length)))
            (set _result _rope))
            (if (= "Physics2::AddFrictionJoint" _type)
            (do
            (var _friction (FrictionJointDef/jnew_0))
            (JR/invoke (_friction :f_localAnchorA) :jm_set _localA)
            (JR/invoke (_friction :f_localAnchorB) :jm_set _localB)
            (set (_friction :f_maxForce) (JR/f32 (max 0 (JR/invoke _data :jm_n 7))))
            (set (_friction :f_maxTorque) (JR/f32 (max 0 (JR/invoke _data :jm_n 8))))
            (set _result _friction))
            (do
            (error (JR/newException "IllegalArgumentException" _type)))))))))))
        (set (_result :f_bodyA) _a)
        (set (_result :f_bodyB) _b)
        (set (_result :f_collideConnected) (jm_enabled (JR/invoke _data :jm_p (JR/i32 (- (JR/invoke _data :jm_parameterCount) 2)))))
        _result))

(set jproto @{:java-type "GDPhysicsJoints" :java-interfaces [] })


