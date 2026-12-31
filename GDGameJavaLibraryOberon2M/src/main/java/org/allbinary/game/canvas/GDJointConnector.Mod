(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDJointConnector extends Object*)
TYPE
  GDJointConnector* = POINTER TO GDJointConnectorDesc;
  GDJointConnectorDesc* = RECORD (ObjectDesc)
    f90joint*: INTEGER;
    f90distance*: LONGREAL;
    f90frequency*: LONGREAL;
    f90damping*: LONGREAL;
    f90breakingForce*: LONGREAL;
    f90motor*: BOOLEAN;
    f90speed*: LONGREAL;
    f90torque*: LONGREAL;
    f90limits*: BOOLEAN;
    f90lower*: LONGREAL;
    f90upper*: LONGREAL;
  END;
VAR
  GDJointConnector9090sinit: BOOLEAN;
  GDJointConnector9090sv90ID*: Object;
  GDJointConnector9090sv90WELD90FREQUENCY*: LONGREAL;
  GDJointConnector9090sv90WELD90DAMPING*: LONGREAL;
PROCEDURE GDJointConnector9090sget90ID*(): Object; BEGIN GDJointConnector9090clinit(); RETURN GDJointConnector9090sv90ID END GDJointConnector9090sget90ID;
PROCEDURE GDJointConnector9090sset90ID*(v: Object): Object; BEGIN GDJointConnector9090clinit(); GDJointConnector9090sv90ID := v; RETURN v END GDJointConnector9090sset90ID;
PROCEDURE GDJointConnector9090sget90WELD90FREQUENCY*(): LONGREAL; BEGIN GDJointConnector9090clinit(); RETURN GDJointConnector9090sv90WELD90FREQUENCY END GDJointConnector9090sget90WELD90FREQUENCY;
PROCEDURE GDJointConnector9090sset90WELD90FREQUENCY*(v: LONGREAL): LONGREAL; BEGIN GDJointConnector9090clinit(); GDJointConnector9090sv90WELD90FREQUENCY := v; RETURN v END GDJointConnector9090sset90WELD90FREQUENCY;
PROCEDURE GDJointConnector9090sget90WELD90DAMPING*(): LONGREAL; BEGIN GDJointConnector9090clinit(); RETURN GDJointConnector9090sv90WELD90DAMPING END GDJointConnector9090sget90WELD90DAMPING;
PROCEDURE GDJointConnector9090sset90WELD90DAMPING*(v: LONGREAL): LONGREAL; BEGIN GDJointConnector9090clinit(); GDJointConnector9090sv90WELD90DAMPING := v; RETURN v END GDJointConnector9090sset90WELD90DAMPING;
PROCEDURE GDJointConnector9090clinit*();
BEGIN
    IF GDJointConnector9090sinit THEN RETURN END;
    GDJointConnector9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDJointConnector9090sv90ID := jr90str("JointID");
    IF jr90exc # NIL THEN RETURN END;
    GDJointConnector9090sv90WELD90FREQUENCY := 30.0D0;
    GDJointConnector9090sv90WELD90DAMPING := 1.0D0;
END GDJointConnector9090clinit;
PROCEDURE GDJointConnector9090initFields*(this: GDJointConnector);
BEGIN
END GDJointConnector9090initFields;
PROCEDURE GDJointConnector9090init9009090p*(this: GDJointConnector);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDJointConnector9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDJointConnector9090init9009090p;
PROCEDURE GDJointConnector9090new9009090p*(): Object;
  VAR this: GDJointConnector;
BEGIN
    GDJointConnector9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDJointConnector9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDJointConnector9090new9009090p;
PROCEDURE (VAR this: GDJointConnectorDesc) m90configure90109090pDDDDZDDZDD90rV*(l90distance: LONGREAL; l90frequency: LONGREAL; l90damping: LONGREAL; l90breakingForce: LONGREAL; l90motor: BOOLEAN; l90speed: LONGREAL; l90torque: LONGREAL; l90limits: BOOLEAN; l90lower: LONGREAL; l90upper: LONGREAL);
BEGIN
        this.f90distance := l90distance;
        this.f90frequency := l90frequency;
        this.f90damping := l90damping;
        this.f90breakingForce := l90breakingForce;
        this.f90motor := l90motor;
        this.f90speed := l90speed;
        this.f90torque := l90torque;
        this.f90limits := l90limits;
        this.f90lower := l90lower;
        this.f90upper := l90upper;
END m90configure90109090pDDDDZDDZDD90rV;
(*jparams GDJointConnector__s_contains_2__pOO GDObject,GDObject*)
PROCEDURE GDJointConnector9090s90contains9029090pOO*(l90area: Object; l90point: Object): BOOLEAN;
  VAR
    l90angle: LONGREAL;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
BEGIN
    GDJointConnector9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90angle := Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(l90area));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cos := Math9090s90cos9019090hD(l90angle);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90sin := Math9090s90sin9019090hD(l90angle);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx := jr90d((jm90CenterX9009090h9090cGDObject(l90point) - jm90CenterX9009090h9090cGDObject(l90area)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy := jr90d((jm90CenterY9009090h9090cGDObject(l90point) - jm90CenterY9009090h9090cGDObject(l90area)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((Math9090s90abs9019090hD(((l90dx * l90cos) + (l90dy * l90sin))) <= (jr90d(jr90d(jgetf90width9090cGDObject(l90area))) * 0.5D0)) & (Math9090s90abs9019090hD(((l90dy * l90cos) - (l90dx * l90sin))) <= (jr90d(jr90d(jgetf90height9090cGDObject(l90area))) * 0.5D0)));
    RETURN FALSE;
END GDJointConnector9090s90contains9029090pOO;
PROCEDURE GDJointConnector9090s90number9019090pD*(l90value: LONGREAL): Object;
BEGIN
    GDJointConnector9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN Double9090s90toString9019090hD(l90value);
    RETURN NIL;
END GDJointConnector9090s90number9019090pD;
(*jparams GDJointConnector__m_create_6__pOTOOOZ_rI GDInstruction,String,GDGameLayer,GDGameLayer,GDGameLayer,_*)
PROCEDURE (VAR this: GDJointConnectorDesc) m90create9069090pOTOOOZ90rI*(l90data: Object; l90operation: Object; l90marker: Object; l90first: Object; l90second: Object; l90commonAnchor: BOOLEAN): INTEGER;
  VAR
    l90a: Object;
    l90b: Object;
    l90x1: Object;
    l90y1: Object;
    l90x2: Object;
    l90y2: Object;
    l90angle90j1: Object;
    l90args: JObjArray;
    l90type: Object;
    l90action: Object;
    jsw90N993476: Object;
    jswcont90N993476: BOOLEAN;
  PROCEDURE ^ jif90N992883(): Object;
  PROCEDURE ^ jif90N9929961(): Object;
  PROCEDURE jif90N992883(): Object;
  BEGIN
    IF l90commonAnchor THEN RETURN jgetf90gdObject9090cGDGameLayer(l90marker) ELSE RETURN jgetf90gdObject9090cGDGameLayer(l90first) END;
  END jif90N992883;
  PROCEDURE jif90N9929961(): Object;
  BEGIN
    IF l90commonAnchor THEN RETURN jgetf90gdObject9090cGDGameLayer(l90marker) ELSE RETURN jgetf90gdObject9090cGDGameLayer(l90second) END;
  END jif90N9929961;
BEGIN
        l90a := jif90N992883();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90b := jif90N9929961();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90x1 := Integer9090s90toString9019090hI(jm90CenterX9009090h9090cGDObject(l90a));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90y1 := Integer9090s90toString9019090hI(jm90CenterY9009090h9090cGDObject(l90a));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90x2 := Integer9090s90toString9019090hI(jm90CenterX9009090h9090cGDObject(l90b));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90y2 := Integer9090s90toString9019090hI(jm90CenterY9009090h9090cGDObject(l90b));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90angle90j1 := Integer9090s90toString9019090hI((jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90second)) - jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90first))));
        IF jr90exc # NIL THEN RETURN 0 END;
        
        
        jswcont90N993476 := FALSE;
        jsw90N993476 := l90operation;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N993476 = jr90str("CreateRevoluteJoints")) THEN
                l90type := jr90str("Physics2::AddRevoluteJointBetweenTwoBodies");
                IF jr90exc # NIL THEN RETURN 0 END;
                l90args := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(16), 0, jr90str("")), 1, jr90str("")), 2, l90x1), 3, l90y1), 4, jr90str("")), 5, l90x2), 6, l90y2), 7, Boolean9090s90toString9019090hZ(this.f90limits)), 8, l90angle90j1), 9, GDJointConnector9090s90number9019090hD(this.f90lower)), 10, GDJointConnector9090s90number9019090hD(this.f90upper)), 11, Boolean9090s90toString9019090hZ(this.f90motor)), 12, GDJointConnector9090s90number9019090hD(this.f90speed)), 13, GDJointConnector9090s90number9019090hD(this.f90torque)), 14, jr90str("no")), 15, jr90str(""));
                IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            ELSIF (jsw90N993476 = jr90str("CreateWeldJoints")) THEN
                l90type := jr90str("Physics2::AddWeldJoint");
                IF jr90exc # NIL THEN RETURN 0 END;
                l90args := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(12), 0, jr90str("")), 1, jr90str("")), 2, l90x1), 3, l90y1), 4, jr90str("")), 5, l90x2), 6, l90y2), 7, l90angle90j1), 8, GDJointConnector9090s90number9019090hD(GDJointConnector9090sget90WELD90FREQUENCY())), 9, GDJointConnector9090s90number9019090hD(GDJointConnector9090sget90WELD90DAMPING())), 10, jr90str("no")), 11, jr90str(""));
                IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            ELSIF (jsw90N993476 = jr90str("CreateDistanceJoints")) THEN
                l90type := jr90str("Physics2::AddDistanceJoint");
                IF jr90exc # NIL THEN RETURN 0 END;
                l90args := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(12), 0, jr90str("")), 1, jr90str("")), 2, l90x1), 3, l90y1), 4, jr90str("")), 5, l90x2), 6, l90y2), 7, GDJointConnector9090s90number9019090hD(this.f90distance)), 8, GDJointConnector9090s90number9019090hD(this.f90frequency)), 9, GDJointConnector9090s90number9019090hD(this.f90damping)), 10, jr90str("no")), 11, jr90str(""));
                IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            ELSIF (jsw90N993476 = jr90str("CreateRopeJoints")) THEN
                l90type := jr90str("Physics2::AddRopeJoint");
                IF jr90exc # NIL THEN RETURN 0 END;
                l90args := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(10), 0, jr90str("")), 1, jr90str("")), 2, l90x1), 3, l90y1), 4, jr90str("")), 5, l90x2), 6, l90y2), 7, GDJointConnector9090s90number9019090hD(this.f90distance)), 8, jr90str("no")), 9, jr90str(""));
                IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            ELSE
                RETURN 0;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            EXIT;
        END;
        l90action := GDInstruction9090new9069090hOOAOTZAT(jgetf90scene9090cGDInstruction(l90data), jgetf90game9090cGDInstruction(l90data), jr90newObjArray(0), l90type, FALSE, l90args);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jm90connect9049090hTOOO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data)), l90type, l90first, l90second, l90action);
    RETURN 0;
END m90create9069090pOTOOOZ90rI;
(*jparams GDJointConnector__m_connect_4__pOTOO_rV GDInstruction,String,GDGameLayer,ArrayList*)
PROCEDURE (VAR this: GDJointConnectorDesc) m90connect9049090pOTOO90rV*(l90data: Object; l90operation: Object; l90marker: Object; l90bodies: Object);
  VAR
    l90common: BOOLEAN;
    l90first: Object;
    l90candidate: Object;
    jbrk90N9949980: BOOLEAN;
    jfi90N9949980: INTEGER;
    jfit90N9949980: Object;
  PROCEDURE jif90N995080(): BOOLEAN;
  BEGIN
    IF l90common THEN RETURN GDJointConnector9090s90contains9029090hOO(jgetf90gdObject9090cGDGameLayer(l90candidate), jgetf90gdObject9090cGDGameLayer(l90marker)) ELSE RETURN GDJointConnector9090s90contains9029090hOO(jgetf90gdObject9090cGDGameLayer(l90marker), jgetf90gdObject9090cGDGameLayer(l90candidate)) END;
  END jif90N995080;
BEGIN
        IF ((this.f90joint # 0) OR jm90isDestroyed9009090h9090cGDGameLayer(l90marker)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90common := (jm90equals9019090hT9090cString(l90operation, jr90str("CreateWeldJoints")) OR jm90equals9019090hT9090cString(l90operation, jr90str("CreateRevoluteJoints")));
        IF jr90exc # NIL THEN RETURN END;
        l90first := l90marker;
        jfit90N9949980 := jm90iterator9009090h(l90bodies);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N9949980 := 0;
        jbrk90N9949980 := FALSE;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N9949980) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90candidate := jm90next9009090h9090cIterator(jfit90N9949980);
                IF jr90exc # NIL THEN RETURN END;
            IF (((l90candidate = l90first) OR (l90candidate = l90marker)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90candidate)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~(jif90N995080())) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90first = l90marker) THEN
                l90first := l90candidate;
                GDInstruction9090s90link9029090hOO(l90first, l90marker);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                this.f90joint := GDJointConnector9090u90create9069090hOTOOOZ(this.jself, l90data, l90operation, l90marker, l90first, l90candidate, l90common);
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90joint # 0) THEN
                    GDInstruction9090s90link9029090hOO(l90candidate, l90marker);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90set9039090hOOI9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90data), jgetf90gdObject9090cGDGameLayer(l90marker), GDJointConnector9090sget90ID(), this.f90joint);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jbrk90N9949980 := TRUE; EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jbrk90N9949980 THEN EXIT END;
        END;
END m90connect9049090pOTOO90rV;
(*jparams GDJointConnector__m_update_2__pOT_rZ GDInstruction,String*)
PROCEDURE (VAR this: GDJointConnectorDesc) m90update9029090pOT90rZ*(l90data: Object; l90operation: Object): BOOLEAN;
  VAR
    jsw90N995726: Object;
    jswcont90N995726: BOOLEAN;
BEGIN
        jswcont90N995726 := FALSE;
        jsw90N995726 := l90operation;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N995726 = jr90str("SetBreakingForce")) THEN
                this.f90breakingForce := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetEnableMotor")) OR (jsw90N995726 = jr90str("SetMotorEnabled")) THEN
                this.f90motor := GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetMotorStrength")) THEN
                this.f90torque := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetMotorSpeed")) THEN
                this.f90speed := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetEnableAngleLimits")) THEN
                this.f90limits := GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetClockwiseAngleLimit")) THEN
                this.f90upper := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetCounterClockwiseAngleLimit")) THEN
                this.f90lower := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetFrequency")) THEN
                this.f90frequency := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetDampingRatio")) THEN
                this.f90damping := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("SetMaxDistance")) THEN
                this.f90distance := jm90n9019090hI9090cGDInstruction(l90data, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N995726 = jr90str("BreakJointIfNeeded")) THEN
                IF ((this.f90joint > 0) & (jm90reactionForce9019090hI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data)), this.f90joint) >= this.f90breakingForce)) THEN
                    jm90remove9019090hI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data)), this.f90joint);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90joint := (-1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSE
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90update9029090pOT90rZ;
(*jparams GDJointConnector__s_execute_4__pOTAOI GDInstruction,String,_,_*)
PROCEDURE GDJointConnector9090s90execute9049090pOTAOI*(l90data: Object; l90type: Object; l90picked: JObjArray; l90index: INTEGER): BOOLEAN;
  VAR
    l90operation: Object;
    l90bodies: Object;
    l90marker: Object;
    jfi90N997016: INTEGER;
    jfit90N997016: Object;
    jfi90N9973991: INTEGER;
    jfit90N9973991: JObjArray;
    jfi90N997573: INTEGER;
    jfit90N997573: Object;
BEGIN
    GDJointConnector9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90operation := jm90substring9019090hI9090cString(l90type, (jm90lastIndexOf9019090hT9090cString(l90type, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(l90operation, jr90str("Create")) THEN
            l90bodies := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1), l90bodies);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 3), jgetf90selection9090cGDInstruction(l90data));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N997016 := jm90iterator9009090h(jgetf90selection9090cGDInstruction(l90data));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N997016 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N997016) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90marker := jm90next9009090h9090cIterator(jfit90N997016);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90connect9049090hOTOO9090cGDJointConnector(jm90jointConnector9019090hO9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data), l90marker), l90data, l90operation, l90marker, l90bodies);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 0), jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90index >= 0) THEN
            RETURN ((l90index < jm90size9009090h9090cArrayList(jgetf90selection9090cGDInstruction(l90data))) & jm90update9029090hOT9090cGDJointConnector(jm90jointConnector9019090hO9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data), jm90get9019090hI9090cArrayList(jgetf90selection9090cGDInstruction(l90data), l90index)), l90data, l90operation));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N9973991 := l90picked;
        jfi90N9973991 := 0;
        LOOP
            IF jfi90N9973991 >= jfit90N9973991.jlen THEN EXIT END;
            l90marker := jfit90N9973991.a[jfi90N9973991]; jfi90N9973991 := jfi90N9973991 + 1;
            IF ((l90marker # NIL) & jm90contains9019090hO9090cArrayList(jgetf90selection9090cGDInstruction(l90data), l90marker)) THEN
                RETURN jm90update9029090hOT9090cGDJointConnector(jm90jointConnector9019090hO9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data), l90marker), l90data, l90operation);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        jfit90N997573 := jm90iterator9009090h(jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N997573 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N997573) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90marker := jm90next9009090h9090cIterator(jfit90N997573);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90update9029090hOT9090cGDJointConnector(jm90jointConnector9019090hO9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data), l90marker), l90data, l90operation)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END GDJointConnector9090s90execute9049090pOTAOI;

