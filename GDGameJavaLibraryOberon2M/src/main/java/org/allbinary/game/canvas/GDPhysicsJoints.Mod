(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPhysicsJoints extends Object*)
TYPE
  GDPhysicsJoints* = POINTER TO GDPhysicsJointsDesc;
  GDPhysicsJointsDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDPhysicsJoints9090sinit: BOOLEAN;
PROCEDURE GDPhysicsJoints9090clinit*();
BEGIN
    IF GDPhysicsJoints9090sinit THEN RETURN END;
    GDPhysicsJoints9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsJoints9090clinit;
PROCEDURE GDPhysicsJoints9090initFields*(this: GDPhysicsJoints);
BEGIN
END GDPhysicsJoints9090initFields;
PROCEDURE GDPhysicsJoints9090init9009090p*(this: GDPhysicsJoints);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPhysicsJoints9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsJoints9090init9009090p;
PROCEDURE GDPhysicsJoints9090new9009090p*(): Object;
  VAR this: GDPhysicsJoints;
BEGIN
    GDPhysicsJoints9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPhysicsJoints9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPhysicsJoints9090new9009090p;
(*jparams GDPhysicsJoints__s_enabled_1__pT String*)
PROCEDURE GDPhysicsJoints9090s90enabled9019090pT*(l90value: Object): BOOLEAN;
BEGIN
    GDPhysicsJoints9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), l90value) OR jm90equals9019090hT9090cString(jr90str("1"), l90value)) OR Boolean9090s90parseBoolean9019090hT(l90value));
    RETURN FALSE;
END GDPhysicsJoints9090s90enabled9019090pT;
PROCEDURE GDPhysicsJoints9090s90angle9019090pD*(l90degrees: LONGREAL): REAL;
BEGIN
    GDPhysicsJoints9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90d2f(Math9090s90toRadians9019090hD(l90degrees));
    RETURN 0.0E0;
END GDPhysicsJoints9090s90angle9019090pD;
(*jparams GDPhysicsJoints__s_axis_2__pOD Body,_*)
PROCEDURE GDPhysicsJoints9090s90axis9029090pOD*(l90owner: Object; l90degrees: LONGREAL): Object;
  VAR
    l90angle: LONGREAL;
BEGIN
    GDPhysicsJoints9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90angle := (Math9090s90toRadians9019090hD(l90degrees) - jr90d(jm90getAngle9009090h9090cBody(l90owner)));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN Vec29090s90of9029090hFF(jr90d2f(Math9090s90cos9019090hD(l90angle)), jr90d2f(Math9090s90sin9019090hD(l90angle)));
    RETURN NIL;
END GDPhysicsJoints9090s90axis9029090pOD;
(*jparams GDPhysicsJoints__s_position_3__pOIF GDInstruction,_,_*)
PROCEDURE GDPhysicsJoints9090s90position9039090pOIF*(l90action: Object; l90index: INTEGER; l90scale: REAL): Object;
BEGIN
    GDPhysicsJoints9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN Vec29090s90of9029090hFF((jr90d2f(jm90n9019090hI9090cGDInstruction(l90action, l90index)) / l90scale), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90action, (l90index + 1))) / l90scale));
    RETURN NIL;
END GDPhysicsJoints9090s90position9039090pOIF;
(*jparams GDPhysicsJoints__s_create_5__pTOOOF String,Body,Body,GDInstruction,_*)
PROCEDURE GDPhysicsJoints9090s90create9059090pTOOOF*(l90type: Object; l90a: Object; l90b: Object; l90data: Object; l90scale: REAL): Object;
  VAR
    l90first: Object;
    l90second: Object;
    l90localA: Object;
    l90localB: Object;
    l90result: Object;
    l90friction: Object;
    l90rope: Object;
    l90weld: Object;
    l90wheel: Object;
    l90pulley: Object;
    l90ratio: REAL;
    l90slider: Object;
    l90pivot: Object;
    l90distance: Object;
  PROCEDURE ^ jif90N81505(): REAL;
  PROCEDURE ^ jif90N818699(): REAL;
  PROCEDURE ^ jif90N82282(): REAL;
  PROCEDURE ^ jif90N829917(): REAL;
  PROCEDURE ^ jif90N84888(): REAL;
  PROCEDURE jif90N81505(): REAL;
  BEGIN
    IF (jm90n9019090hI9090cGDInstruction(l90data, 7) > jr90d(0.0D0)) THEN RETURN (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 7)) / l90scale) ELSE RETURN jm90length9009090h9090cVec2(jm90sub9019090hO9090cVec2(l90second, l90first)) END;
  END jif90N81505;
  PROCEDURE jif90N818699(): REAL;
  BEGIN
    IF (jm90n9019090hI9090cGDInstruction(l90data, 8) > jr90d(0.0D0)) THEN RETURN jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 8)) ELSE RETURN 1 END;
  END jif90N818699;
  PROCEDURE jif90N82282(): REAL;
  BEGIN
    IF (jm90n9019090hI9090cGDInstruction(l90data, 8) > jr90d(0.0D0)) THEN RETURN jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 8)) ELSE RETURN 1 END;
  END jif90N82282;
  PROCEDURE jif90N829917(): REAL;
  BEGIN
    IF (l90ratio > jr90d2f(jr90d(0.0E0))) THEN RETURN l90ratio ELSE RETURN 1 END;
  END jif90N829917;
  PROCEDURE jif90N84888(): REAL;
  BEGIN
    IF (jm90length9009090h9090cString(jm90p9019090hI9090cGDInstruction(l90data, 9)) = 0) THEN RETURN 1 ELSE RETURN jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 9))) END;
  END jif90N84888;
BEGIN
    GDPhysicsJoints9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90first := GDPhysicsJoints9090s90position9039090hOIF(l90data, 2, l90scale);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90second := GDPhysicsJoints9090s90position9039090hOIF(l90data, 5, l90scale);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90localA := jm90getLocalPoint9019090hO9090cBody(l90a, l90first);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90localB := jm90getLocalPoint9019090hO9090cBody(l90b, l90second);
        IF jr90exc # NIL THEN RETURN NIL END;
        
        IF jm90equals9019090hT9090cString(jr90str("Physics2::AddDistanceJoint"), l90type) THEN
            l90distance := DistanceJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90initialize9049090hOOOO9090cDistanceJointDef(l90distance, l90a, l90b, l90first, l90second);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90n9019090hI9090cGDInstruction(l90data, 7) > jr90d(0.0D0)) THEN
                jr90setget(jgetf90length9090cDistanceJointDef(l90distance), jr90d2i((jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 7)) / l90scale)));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90frequencyHz9090cDistanceJointDef(l90distance), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 8))));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90dampingRatio9090cDistanceJointDef(l90distance), jif90N84888());
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90distance;
        ELSIF jm90equals9019090hT9090cString(jr90str("Physics2::AddRevoluteJointBetweenTwoBodies"), l90type) THEN
            l90pivot := RevoluteJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorA9090cRevoluteJointDef(l90pivot), l90localA);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorB9090cRevoluteJointDef(l90pivot), l90localB);
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90enableLimit9090cRevoluteJointDef(l90pivot), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 7)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90referenceAngle9090cRevoluteJointDef(l90pivot), GDPhysicsJoints9090s90angle9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 8)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90lowerAngle9090cRevoluteJointDef(l90pivot), GDPhysicsJoints9090s90angle9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 9)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90upperAngle9090cRevoluteJointDef(l90pivot), GDPhysicsJoints9090s90angle9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 10)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90enableMotor9090cRevoluteJointDef(l90pivot), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 11)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90motorSpeed9090cRevoluteJointDef(l90pivot), GDPhysicsJoints9090s90angle9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 12)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90maxMotorTorque9090cRevoluteJointDef(l90pivot), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 13))));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90pivot;
        ELSIF jm90equals9019090hT9090cString(jr90str("Physics2::AddPrismaticJoint"), l90type) THEN
            l90slider := PrismaticJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorA9090cPrismaticJointDef(l90slider), l90localA);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorB9090cPrismaticJointDef(l90slider), l90localB);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAxisA9090cPrismaticJointDef(l90slider), GDPhysicsJoints9090s90axis9029090hOD(l90a, jm90n9019090hI9090cGDInstruction(l90data, 7)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90referenceAngle9090cPrismaticJointDef(l90slider), GDPhysicsJoints9090s90angle9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 8)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90enableLimit9090cPrismaticJointDef(l90slider), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 9)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90lowerTranslation9090cPrismaticJointDef(l90slider), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 10)) / l90scale));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90upperTranslation9090cPrismaticJointDef(l90slider), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 11)) / l90scale));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90enableMotor9090cPrismaticJointDef(l90slider), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 12)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90motorSpeed9090cPrismaticJointDef(l90slider), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 13)) / l90scale));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90maxMotorForce9090cPrismaticJointDef(l90slider), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 14))));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90slider;
        ELSIF jm90equals9019090hT9090cString(jr90str("Physics2::AddPulleyJoint"), l90type) THEN
            l90pulley := PulleyJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90ratio := jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 13));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90initialize9079090hOOOOOOF9090cPulleyJointDef(l90pulley, l90a, l90b, GDPhysicsJoints9090s90position9039090hOIF(l90data, 7, l90scale), GDPhysicsJoints9090s90position9039090hOIF(l90data, 9, l90scale), l90first, l90second, jif90N829917());
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90n9019090hI9090cGDInstruction(l90data, 11) > jr90d(0.0D0)) THEN
                jr90setget(jgetf90lengthA9090cPulleyJointDef(l90pulley), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 11)) / l90scale));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90n9019090hI9090cGDInstruction(l90data, 12) > jr90d(0.0D0)) THEN
                jr90setget(jgetf90lengthB9090cPulleyJointDef(l90pulley), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 12)) / l90scale));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90pulley;
        ELSIF jm90equals9019090hT9090cString(jr90str("Physics2::AddWheelJoint"), l90type) THEN
            l90wheel := WheelJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorA9090cWheelJointDef(l90wheel), l90localA);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorB9090cWheelJointDef(l90wheel), l90localB);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAxisA9090cWheelJointDef(l90wheel), GDPhysicsJoints9090s90axis9029090hOD(l90a, jm90n9019090hI9090cGDInstruction(l90data, 7)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90frequencyHz9090cWheelJointDef(l90wheel), jif90N82282());
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90dampingRatio9090cWheelJointDef(l90wheel), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 9))));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90enableMotor9090cWheelJointDef(l90wheel), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 10)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90motorSpeed9090cWheelJointDef(l90wheel), GDPhysicsJoints9090s90angle9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 11)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90maxMotorTorque9090cWheelJointDef(l90wheel), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 12))));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90wheel;
        ELSIF jm90equals9019090hT9090cString(jr90str("Physics2::AddWeldJoint"), l90type) THEN
            l90weld := WeldJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorA9090cWeldJointDef(l90weld), l90localA);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorB9090cWeldJointDef(l90weld), l90localB);
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90referenceAngle9090cWeldJointDef(l90weld), GDPhysicsJoints9090s90angle9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 7)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90frequencyHz9090cWeldJointDef(l90weld), jif90N818699());
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90dampingRatio9090cWeldJointDef(l90weld), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 9))));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90weld;
        ELSIF jm90equals9019090hT9090cString(jr90str("Physics2::AddRopeJoint"), l90type) THEN
            l90rope := RopeJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorA9090cRopeJointDef(l90rope), l90localA);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorB9090cRopeJointDef(l90rope), l90localB);
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90maxLength9090cRopeJointDef(l90rope), jif90N81505());
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90rope;
        ELSIF jm90equals9019090hT9090cString(jr90str("Physics2::AddFrictionJoint"), l90type) THEN
            l90friction := FrictionJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorA9090cFrictionJointDef(l90friction), l90localA);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90localAnchorB9090cFrictionJointDef(l90friction), l90localB);
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90maxForce9090cFrictionJointDef(l90friction), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 7))));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90maxTorque9090cFrictionJointDef(l90friction), jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 8))));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90result := l90friction;
        ELSE
            jr90throw(IllegalArgumentException9090new9019090hT(l90type));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90bodyA9090cJointDef(l90result), l90a);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90bodyB9090cJointDef(l90result), l90b);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90collideConnected9090cJointDef(l90result), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, (jm90parameterCount9009090h9090cGDInstruction(l90data) - 2))));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90result;
    RETURN NIL;
END GDPhysicsJoints9090s90create9059090pTOOOF;

