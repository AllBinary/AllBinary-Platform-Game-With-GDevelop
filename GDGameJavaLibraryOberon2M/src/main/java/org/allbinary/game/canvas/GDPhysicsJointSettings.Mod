(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPhysicsJointSettings extends Object*)
TYPE
  GDPhysicsJointSettings* = POINTER TO GDPhysicsJointSettingsDesc;
  GDPhysicsJointSettingsDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDPhysicsJointSettings9090sinit: BOOLEAN;
PROCEDURE GDPhysicsJointSettings9090clinit*();
BEGIN
    IF GDPhysicsJointSettings9090sinit THEN RETURN END;
    GDPhysicsJointSettings9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsJointSettings9090clinit;
PROCEDURE GDPhysicsJointSettings9090initFields*(this: GDPhysicsJointSettings);
BEGIN
END GDPhysicsJointSettings9090initFields;
PROCEDURE GDPhysicsJointSettings9090init9009090p*(this: GDPhysicsJointSettings);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPhysicsJointSettings9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsJointSettings9090init9009090p;
PROCEDURE GDPhysicsJointSettings9090new9009090p*(): Object;
  VAR this: GDPhysicsJointSettings;
BEGIN
    GDPhysicsJointSettings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPhysicsJointSettings9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPhysicsJointSettings9090new9009090p;
(*jparams GDPhysicsJointSettings__s_axisAngle_1__pO Vec2*)
PROCEDURE GDPhysicsJointSettings9090s90axisAngle9019090pO*(l90axis: Object): LONGREAL;
BEGIN
    GDPhysicsJointSettings9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hFF(jgetf90y9090cVec2(l90axis), jgetf90x9090cVec2(l90axis)));
    RETURN 0.0D0;
END GDPhysicsJointSettings9090s90axisAngle9019090pO;
(*jparams GDPhysicsJointSettings__s_id_2__pOO HashMap,Joint*)
PROCEDURE GDPhysicsJointSettings9090s90id9029090pOO*(l90joints: Object; l90joint: Object): INTEGER;
  VAR
    l90key: Object;
    jfi90N71583: INTEGER;
    jfit90N71583: Object;
BEGIN
    GDPhysicsJointSettings9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        jfit90N71583 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(l90joints));
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N71583 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N71583) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90key := jm90next9009090h9090cIterator(jfit90N71583);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (l90joint = jm90get9019090hO9090cHashMap(l90joints, l90key)) THEN
                RETURN jm90intValue9009090h9090cInteger(l90key);
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        RETURN 0;
    RETURN 0;
END GDPhysicsJointSettings9090s90id9029090pOO;
(*jparams GDPhysicsJointSettings__s_read_5__pOOTFF HashMap,Joint,String,_,_*)
PROCEDURE GDPhysicsJointSettings9090s90read9059090pOOTFF*(l90joints: Object; l90joint: Object; l90property: Object; l90scale: REAL; l90inverseDt: REAL): LONGREAL;
  VAR
    l90current: Object;
    l90current90j1: Object;
    l90current90j2: Object;
    l90current90j3: Object;
    l90current90j4: Object;
    l90current90j5: Object;
    l90current90j6: Object;
    l90current90j7: Object;
    l90current90j8: Object;
    l90current90j99: Object;
  PROCEDURE ^ jif90N72752(): LONGREAL;
  PROCEDURE ^ jif90N72818(): LONGREAL;
  PROCEDURE ^ jif90N73577(): LONGREAL;
  PROCEDURE ^ jif90N73643(): LONGREAL;
  PROCEDURE ^ jif90N75610(): LONGREAL;
  PROCEDURE jif90N72752(): LONGREAL;
  BEGIN
    IF jm90isMotorEnabled9009090h9090cRevoluteJoint(l90current90j1) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N72752;
  PROCEDURE jif90N72818(): LONGREAL;
  BEGIN
    IF jm90isLimitEnabled9009090h9090cRevoluteJoint(l90current90j1) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N72818;
  PROCEDURE jif90N73577(): LONGREAL;
  BEGIN
    IF jm90isMotorEnabled9009090h9090cPrismaticJoint(l90current90j2) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N73577;
  PROCEDURE jif90N73643(): LONGREAL;
  BEGIN
    IF jm90isLimitEnabled9009090h9090cPrismaticJoint(l90current90j2) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N73643;
  PROCEDURE jif90N75610(): LONGREAL;
  BEGIN
    IF jm90isMotorEnabled9009090h9090cWheelJoint(l90current90j6) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N75610;
BEGIN
    GDPhysicsJointSettings9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90DistanceJoint(l90joint) THEN
            l90current := jcast90DistanceJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("DistanceJointDampingRatio"), l90property) THEN
                RETURN jr90d(jm90getDampingRatio9009090h9090cDistanceJoint(l90current));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("DistanceJointFrequency"), l90property) THEN
                RETURN jr90d(jm90getFrequency9009090h9090cDistanceJoint(l90current));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("DistanceJointLength"), l90property) THEN
                RETURN jr90d((jm90getLength9009090h9090cDistanceJoint(l90current) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90RevoluteJoint(l90joint) THEN
            l90current90j1 := jcast90RevoluteJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointReferenceAngle"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getReferenceAngle9009090h9090cRevoluteJoint(l90current90j1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointAngle"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getJointAngle9009090h9090cRevoluteJoint(l90current90j1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointSpeed"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getJointSpeed9009090h9090cRevoluteJoint(l90current90j1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointMinAngle"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getLowerLimit9009090h9090cRevoluteJoint(l90current90j1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointMaxAngle"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getUpperLimit9009090h9090cRevoluteJoint(l90current90j1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointMaxMotorTorque"), l90property) THEN
                RETURN jr90d(jm90getMaxMotorTorque9009090h9090cRevoluteJoint(l90current90j1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointMotorTorque"), l90property) THEN
                RETURN jr90d(jm90getMotorTorque9019090hF9090cRevoluteJoint(l90current90j1, l90inverseDt));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointMotorSpeed"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getMotorSpeed9009090h9090cRevoluteJoint(l90current90j1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointMotorEnabled"), l90property) THEN
                RETURN jr90d(jif90N72752());
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RevoluteJointLimitsEnabled"), l90property) THEN
                RETURN jr90d(jif90N72818());
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90PrismaticJoint(l90joint) THEN
            l90current90j2 := jcast90PrismaticJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointAxisAngle"), l90property) THEN
                RETURN GDPhysicsJointSettings9090s90axisAngle9019090hO(jm90getLocalAxisA9009090h9090cPrismaticJoint(l90current90j2));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointSpeed"), l90property) THEN
                RETURN jr90d((jm90getJointSpeed9009090h9090cPrismaticJoint(l90current90j2) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointTranslation"), l90property) THEN
                RETURN jr90d((jm90getJointTranslation9009090h9090cPrismaticJoint(l90current90j2) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointReferenceAngle"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getReferenceAngle9009090h9090cPrismaticJoint(l90current90j2));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointMinTranslation"), l90property) THEN
                RETURN jr90d((jm90getLowerLimit9009090h9090cPrismaticJoint(l90current90j2) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointMaxTranslation"), l90property) THEN
                RETURN jr90d((jm90getUpperLimit9009090h9090cPrismaticJoint(l90current90j2) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointMotorForce"), l90property) THEN
                RETURN jr90d(jm90getMotorForce9019090hF9090cPrismaticJoint(l90current90j2, l90inverseDt));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointMotorSpeed"), l90property) THEN
                RETURN jr90d((jm90getMotorSpeed9009090h9090cPrismaticJoint(l90current90j2) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointMaxMotorForce"), l90property) THEN
                RETURN jr90d(jm90getMaxMotorForce9009090h9090cPrismaticJoint(l90current90j2));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointMotorEnabled"), l90property) THEN
                RETURN jr90d(jif90N73577());
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PrismaticJointLimitsEnabled"), l90property) THEN
                RETURN jr90d(jif90N73643());
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90PulleyJoint(l90joint) THEN
            l90current90j3 := jcast90PulleyJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PulleyJointFirstLength"), l90property) THEN
                RETURN jr90d((jm90getLengthA9009090h9090cPulleyJoint(l90current90j3) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PulleyJointSecondLength"), l90property) THEN
                RETURN jr90d((jm90getLengthB9009090h9090cPulleyJoint(l90current90j3) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PulleyJointFirstGroundAnchorX"), l90property) THEN
                RETURN (jgetf90x9090cVec2(jm90getGroundAnchorA9009090h9090cPulleyJoint(l90current90j3)) * l90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PulleyJointFirstGroundAnchorY"), l90property) THEN
                RETURN (jgetf90y9090cVec2(jm90getGroundAnchorA9009090h9090cPulleyJoint(l90current90j3)) * l90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PulleyJointSecondGroundAnchorX"), l90property) THEN
                RETURN (jgetf90x9090cVec2(jm90getGroundAnchorB9009090h9090cPulleyJoint(l90current90j3)) * l90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PulleyJointSecondGroundAnchorY"), l90property) THEN
                RETURN (jgetf90y9090cVec2(jm90getGroundAnchorB9009090h9090cPulleyJoint(l90current90j3)) * l90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("PulleyJointRatio"), l90property) THEN
                RETURN jr90d(jm90getRatio9009090h9090cPulleyJoint(l90current90j3));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90GearJoint(l90joint) THEN
            l90current90j4 := jcast90GearJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("GearJointRatio"), l90property) THEN
                RETURN jr90d(jm90getRatio9009090h9090cGearJoint(l90current90j4));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("GearJointFirstJoint"), l90property) THEN
                RETURN GDPhysicsJointSettings9090s90id9029090hOO(l90joints, jm90getJoint19009090h9090cGearJoint(l90current90j4));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("GearJointSecondJoint"), l90property) THEN
                RETURN GDPhysicsJointSettings9090s90id9029090hOO(l90joints, jm90getJoint29009090h9090cGearJoint(l90current90j4));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90MouseJoint(l90joint) THEN
            l90current90j5 := jcast90MouseJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MouseJointTargetX"), l90property) THEN
                RETURN (jgetf90x9090cVec2(jm90getTarget9009090h9090cMouseJoint(l90current90j5)) * l90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MouseJointTargetY"), l90property) THEN
                RETURN (jgetf90y9090cVec2(jm90getTarget9009090h9090cMouseJoint(l90current90j5)) * l90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MouseJointMaxForce"), l90property) THEN
                RETURN jr90d(jm90getMaxForce9009090h9090cMouseJoint(l90current90j5));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MouseJointFrequency"), l90property) THEN
                RETURN jr90d(jm90getFrequency9009090h9090cMouseJoint(l90current90j5));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MouseJointDampingRatio"), l90property) THEN
                RETURN jr90d(jm90getDampingRatio9009090h9090cMouseJoint(l90current90j5));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90WheelJoint(l90joint) THEN
            l90current90j6 := jcast90WheelJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointAxisAngle"), l90property) THEN
                RETURN GDPhysicsJointSettings9090s90axisAngle9019090hO(jm90getLocalAxisA9009090h9090cWheelJoint(l90current90j6));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointTranslation"), l90property) THEN
                RETURN jr90d((jm90getJointTranslation9009090h9090cWheelJoint(l90current90j6) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointSpeed"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getJointSpeed9009090h9090cWheelJoint(l90current90j6));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointMaxMotorTorque"), l90property) THEN
                RETURN jr90d(jm90getMaxMotorTorque9009090h9090cWheelJoint(l90current90j6));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointMotorTorque"), l90property) THEN
                RETURN jr90d(jm90getMotorTorque9019090hF9090cWheelJoint(l90current90j6, l90inverseDt));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointMotorSpeed"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getMotorSpeed9009090h9090cWheelJoint(l90current90j6));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointFrequency"), l90property) THEN
                RETURN jr90d(jm90getSpringFrequencyHz9009090h9090cWheelJoint(l90current90j6));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointDampingRatio"), l90property) THEN
                RETURN jr90d(jm90getSpringDampingRatio9009090h9090cWheelJoint(l90current90j6));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WheelJointMotorEnabled"), l90property) THEN
                RETURN jr90d(jif90N75610());
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90FrictionJoint(l90joint) THEN
            l90current90j7 := jcast90FrictionJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("FrictionJointMaxForce"), l90property) THEN
                RETURN jr90d(jm90getMaxForce9009090h9090cFrictionJoint(l90current90j7));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("FrictionJointMaxTorque"), l90property) THEN
                RETURN jr90d(jm90getMaxTorque9009090h9090cFrictionJoint(l90current90j7));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90RopeJoint(l90joint) THEN
            l90current90j8 := jcast90RopeJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("RopeJointMaxLength"), l90property) THEN
                RETURN jr90d((jm90getMaxLength9009090h9090cRopeJoint(l90current90j8) * l90scale));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90WeldJoint(l90joint) THEN
            l90current90j99 := jcast90WeldJoint(l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WeldJointReferenceAngle"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jm90getReferenceAngle9009090h9090cWeldJoint(l90current90j99));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WeldJointFrequency"), l90property) THEN
                RETURN jr90d(jm90getFrequency9009090h9090cWeldJoint(l90current90j99));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("WeldJointDampingRatio"), l90property) THEN
                RETURN jr90d(jm90getDampingRatio9009090h9090cWeldJoint(l90current90j99));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN 0.0D0;
    RETURN 0.0D0;
END GDPhysicsJointSettings9090s90read9059090pOOTFF;
(*jparams GDPhysicsJointSettings__s_update_4__pOTDF Joint,String,_,_*)
PROCEDURE GDPhysicsJointSettings9090s90update9049090pOTDF*(l90joint: Object; l90property: Object; l90value: LONGREAL; l90scale: REAL);
  VAR
    l90v: REAL;
    l90target: Object;
    l90target90j1: Object;
    l90target90j2: Object;
    l90target90j3: Object;
    l90target90j4: Object;
    l90target90j5: Object;
    l90target90j6: Object;
BEGIN
    GDPhysicsJointSettings9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        IF (Double9090s90isNaN9019090hD(l90value) OR Double9090s90isInfinite9019090hD(l90value)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90v := jr90d2f(l90value);
        IF jr90exc # NIL THEN RETURN END;
        IF jisa90DistanceJoint(l90joint) THEN
            l90target90j6 := jcast90DistanceJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(l90property, jr90str("DistanceJointLength")) & (l90v > jr90d2f(jr90d(0.0E0)))) THEN
                jm90setLength9019090hF9090cDistanceJoint(l90target90j6, (l90v / l90scale));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("DistanceJointFrequency")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setFrequency9019090hF9090cDistanceJoint(l90target90j6, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("DistanceJointDampingRatio")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setDampingRatio9019090hF9090cDistanceJoint(l90target90j6, l90v);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jisa90RevoluteJoint(l90joint) THEN
            l90target90j5 := jcast90RevoluteJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(l90property, jr90str("RevoluteJointMaxMotorTorque")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setMaxMotorTorque9019090hF9090cRevoluteJoint(l90target90j5, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90equals9019090hT9090cString(l90property, jr90str("RevoluteJointMotorSpeed")) THEN
                jm90setMotorSpeed9019090hF9090cRevoluteJoint(l90target90j5, jr90d2f(Math9090s90toRadians9019090hD(l90value)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jisa90PrismaticJoint(l90joint) THEN
            l90target90j4 := jcast90PrismaticJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(l90property, jr90str("PrismaticJointMaxMotorForce")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setMaxMotorForce9019090hF9090cPrismaticJoint(l90target90j4, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90equals9019090hT9090cString(l90property, jr90str("PrismaticJointMotorSpeed")) THEN
                jm90setMotorSpeed9019090hF9090cPrismaticJoint(l90target90j4, (l90v / l90scale));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jisa90MouseJoint(l90joint) THEN
            l90target90j3 := jcast90MouseJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(l90property, jr90str("MouseJointFrequency")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setFrequency9019090hF9090cMouseJoint(l90target90j3, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("MouseJointDampingRatio")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setDampingRatio9019090hF9090cMouseJoint(l90target90j3, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("MouseJointMaxForce")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setMaxForce9019090hF9090cMouseJoint(l90target90j3, l90v);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jisa90WheelJoint(l90joint) THEN
            l90target90j2 := jcast90WheelJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(l90property, jr90str("WheelJointFrequency")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setSpringFrequencyHz9019090hF9090cWheelJoint(l90target90j2, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("WheelJointDampingRatio")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setSpringDampingRatio9019090hF9090cWheelJoint(l90target90j2, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("WheelJointMaxMotorTorque")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setMaxMotorTorque9019090hF9090cWheelJoint(l90target90j2, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90equals9019090hT9090cString(l90property, jr90str("WheelJointMotorSpeed")) THEN
                jm90setMotorSpeed9019090hF9090cWheelJoint(l90target90j2, jr90d2f(Math9090s90toRadians9019090hD(l90value)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jisa90WeldJoint(l90joint) THEN
            l90target90j1 := jcast90WeldJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(l90property, jr90str("WeldJointFrequency")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setFrequency9019090hF9090cWeldJoint(l90target90j1, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("WeldJointDampingRatio")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setDampingRatio9019090hF9090cWeldJoint(l90target90j1, l90v);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jisa90FrictionJoint(l90joint) THEN
            l90target := jcast90FrictionJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(l90property, jr90str("FrictionJointMaxTorque")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setMaxTorque9019090hF9090cFrictionJoint(l90target, l90v);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("FrictionJointMaxForce")) & (l90v >= jr90d2f(jr90d(0.0E0)))) THEN
                jm90setMaxForce9019090hF9090cFrictionJoint(l90target, l90v);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jisa90GearJoint(l90joint) & jm90equals9019090hT9090cString(l90property, jr90str("GearJointRatio"))) THEN
            jm90setRatio9019090hF9090cGearJoint((jcast90GearJoint(l90joint)), l90v);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF ((jisa90RopeJoint(l90joint) & jm90equals9019090hT9090cString(l90property, jr90str("RopeJointMaxLength"))) & (l90v > jr90d2f(jr90d(0.0E0)))) THEN
            jm90setMaxLength9019090hF9090cRopeJoint((jcast90RopeJoint(l90joint)), (l90v / l90scale));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDPhysicsJointSettings9090s90update9049090pOTDF;

