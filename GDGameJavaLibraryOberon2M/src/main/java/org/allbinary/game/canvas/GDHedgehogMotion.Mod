(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDHedgehogMotion extends Object*)
TYPE
  GDHedgehogMotion* = POINTER TO GDHedgehogMotionDesc;
  GDHedgehogMotionDesc* = RECORD (ObjectDesc)
    f90bodies*: Object;
  END;
VAR
  GDHedgehogMotion9090sinit: BOOLEAN;
PROCEDURE GDHedgehogMotion9090clinit*();
BEGIN
    IF GDHedgehogMotion9090sinit THEN RETURN END;
    GDHedgehogMotion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion9090clinit;
PROCEDURE GDHedgehogMotion9090initFields*(this: GDHedgehogMotion);
BEGIN
    this.f90bodies := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion9090initFields;
PROCEDURE GDHedgehogMotion9090init9009090p*(this: GDHedgehogMotion);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDHedgehogMotion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion9090init9009090p;
PROCEDURE GDHedgehogMotion9090new9009090p*(): Object;
  VAR this: GDHedgehogMotion;
BEGIN
    GDHedgehogMotion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDHedgehogMotion9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDHedgehogMotion9090new9009090p;
(*jparams GDHedgehogMotion__m_body_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDHedgehogMotionDesc) m90body9019090pO90rO*(l90layer: Object): Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) THEN
            jm90put9029090hOO9090cIdentityHashMap(this.f90bodies, l90layer, GDHedgehogMotion90Body9090new9019090hO(l90layer));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
    RETURN NIL;
END m90body9019090pO90rO;
PROCEDURE (VAR this: GDHedgehogMotionDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cIdentityHashMap(this.f90bodies);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
(*jparams GDHedgehogMotion__m_control_2__pOT_rV GDGameLayer,String*)
PROCEDURE (VAR this: GDHedgehogMotionDesc) m90control9029090pOT90rV*(l90layer: Object; l90control: Object);
  VAR
    l90body: Object;
BEGIN
        l90body := GDHedgehogMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equals9019090hT9090cString(jr90str("Left"), l90control) THEN
            jr90setget(jgetf90left9090cGDHedgehogMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jm90equals9019090hT9090cString(jr90str("Right"), l90control) THEN
            jr90setget(jgetf90right9090cGDHedgehogMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jm90equals9019090hT9090cString(jr90str("Jump"), l90control) THEN
            jr90setget(jgetf90jump9090cGDHedgehogMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90control9029090pOT90rV;
PROCEDURE GDHedgehogMotion9090s90approach9039090pDDD*(l90value: LONGREAL; l90target: LONGREAL; l90change: LONGREAL): LONGREAL;
  PROCEDURE jif90N994481(): LONGREAL;
  BEGIN
    IF (l90value < l90target) THEN RETURN Math9090s90min9029090hDD(l90target, (l90value + l90change)) ELSE RETURN Math9090s90max9029090hDD(l90target, (l90value - l90change)) END;
  END jif90N994481;
BEGIN
    GDHedgehogMotion9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N994481();
    RETURN 0.0D0;
END GDHedgehogMotion9090s90approach9039090pDDD;
(*jparams GDHedgehogMotion__m_step_17__pOOOJTZDDDDDDDDDDD_rV GDGameLayer,GDInstructionState,GDHedgehogMotion_Profile,_,String,_,_,_,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDHedgehogMotionDesc) m90step90179090pOOOJTZDDDDDDDDDDD90rV*(l90layer: Object; l90state: Object; l90profile: Object; l90milliseconds: LONGINT; l90name: Object; l90controls: BOOLEAN; l90gravity: LONGREAL; l90jump90j1: LONGREAL; l90maxSpeed: LONGREAL; l90fallLimit: LONGREAL; l90acceleration: LONGREAL; l90airAcceleration: LONGREAL; l90friction: LONGREAL; l90braking: LONGREAL; l90jumpReducer: LONGREAL; l90originToFoot: LONGREAL; l90sensor: LONGREAL);
  VAR
    l90body: Object;
    l90anyType: Object;
    l90foot: LONGREAL;
    l90direction: INTEGER;
    l90steps: INTEGER;
    l90dt: LONGREAL;
    l90bottom: LONGREAL;
    l90rate: LONGREAL;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90snap: LONGREAL;
    l90surface: LONGREAL;
    l90i: INTEGER;
    l90prefix: Object;
  PROCEDURE ^ jif90N995386(): INTEGER;
  PROCEDURE ^ jif90N995418(): INTEGER;
  PROCEDURE ^ jif90N9959904(): LONGREAL;
  PROCEDURE ^ jif90N9959934(): LONGREAL;
  PROCEDURE ^ jif90N9959957(): LONGREAL;
  PROCEDURE ^ jif90N9965994(): LONGREAL;
  PROCEDURE jif90N995386(): INTEGER;
  BEGIN
    IF jgetf90right9090cGDHedgehogMotion90Body(l90body) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N995386;
  PROCEDURE jif90N995418(): INTEGER;
  BEGIN
    IF jgetf90left9090cGDHedgehogMotion90Body(l90body) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N995418;
  PROCEDURE jif90N9959904(): LONGREAL;
  BEGIN
    IF jgetf90grounded9090cGDHedgehogMotion90Body(l90body) THEN RETURN (jif90N9959934()) ELSE RETURN l90airAcceleration END;
  END jif90N9959904;
  PROCEDURE jif90N9959934(): LONGREAL;
  BEGIN
    IF (l90direction = 0) THEN RETURN l90friction ELSE RETURN (jif90N9959957()) END;
  END jif90N9959934;
  PROCEDURE jif90N9959957(): LONGREAL;
  BEGIN
    IF ((jgetf90vx9090cGDHedgehogMotion90Body(l90body) * jr90d(l90direction)) < jr90d(0)) THEN RETURN l90braking ELSE RETURN l90acceleration END;
  END jif90N9959957;
  PROCEDURE jif90N9965994(): LONGREAL;
  BEGIN
    IF jgetf90grounded9090cGDHedgehogMotion90Body(l90body) THEN RETURN Math9090s90max9029090hID(3, (Math9090s90abs9019090hD(l90dx) + jr90d(1))) ELSE RETURN 1 END;
  END jif90N9965994;
BEGIN
        l90body := GDHedgehogMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90foot := jr90d(jgetf90height9090cGDObject(l90anyType));
        IF jr90exc # NIL THEN RETURN END;
        IF l90controls THEN
            jr90setget(jgetf90left9090cGDHedgehogMotion90Body(l90body), (jgetf90left9090cGDHedgehogMotion90Body(l90body) OR jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Left"))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90right9090cGDHedgehogMotion90Body(l90body), (jgetf90right9090cGDHedgehogMotion90Body(l90body) OR jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Right"))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90jump9090cGDHedgehogMotion90Body(l90body), (jgetf90jump9090cGDHedgehogMotion90Body(l90body) OR jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Space"))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF ((Math9090s90round9019090hD(jgetf90x9090cGDHedgehogMotion90Body(l90body)) # jm90getXP9009090h9090cGDGameLayer(l90layer)) OR (Math9090s90round9019090hD(jgetf90y9090cGDHedgehogMotion90Body(l90body)) # jm90getYP9009090h9090cGDGameLayer(l90layer))) THEN
            jr90setget(jgetf90x9090cGDHedgehogMotion90Body(l90body), jm90getXP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90y9090cGDHedgehogMotion90Body(l90body), jm90getYP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90grounded9090cGDHedgehogMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jgetf90placed9090cGDHedgehogMotion90Body(l90body)) THEN
            jr90setget(jgetf90y9090cGDHedgehogMotion90Body(l90body), (jgetf90y9090cGDHedgehogMotion90Body(l90body) - (l90foot - l90originToFoot)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90placed9090cGDHedgehogMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90direction := ((jif90N995386()) - (jif90N995418()));
        IF jr90exc # NIL THEN RETURN END;
        IF (((~jgetf90jump9090cGDHedgehogMotion90Body(l90body)) & jgetf90previousJump9090cGDHedgehogMotion90Body(l90body)) & (jgetf90vy9090cGDHedgehogMotion90Body(l90body) < ((-l90jump90j1) * l90jumpReducer))) THEN
            jr90setget(jgetf90vy9090cGDHedgehogMotion90Body(l90body), ((-l90jump90j1) * l90jumpReducer));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90steps := Math9090s90max9029090hII(1, jr90d2i(Math9090s90ceil9019090hD((jr90d(Math9090s90min9029090hIJ(100, l90milliseconds)) / 8.0D0))));
        IF jr90exc # NIL THEN RETURN END;
        l90dt := ((jr90d(Math9090s90min9029090hIJ(100, l90milliseconds)) * 0.001D0) / jr90d(l90steps));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90steps) DO
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := (jgetf90y9090cGDHedgehogMotion90Body(l90body) + l90foot);
            IF jr90exc # NIL THEN RETURN END;
            l90rate := jif90N9959904();
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90direction # 0) OR jgetf90grounded9090cGDHedgehogMotion90Body(l90body)) THEN
                jr90setget(jgetf90vx9090cGDHedgehogMotion90Body(l90body), GDHedgehogMotion9090s90approach9039090hDDD(jgetf90vx9090cGDHedgehogMotion90Body(l90body), (jr90d(jr90d(l90direction)) * l90maxSpeed), (l90rate * l90dt)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((jgetf90grounded9090cGDHedgehogMotion90Body(l90body) & jgetf90jump9090cGDHedgehogMotion90Body(l90body)) & (~jgetf90previousJump9090cGDHedgehogMotion90Body(l90body))) THEN
                jr90setget(jgetf90vy9090cGDHedgehogMotion90Body(l90body), (-l90jump90j1));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90grounded9090cGDHedgehogMotion90Body(l90body), FALSE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90dx := (jgetf90vx9090cGDHedgehogMotion90Body(l90body) * l90dt);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90x9090cGDHedgehogMotion90Body(l90body), (jgetf90x9090cGDHedgehogMotion90Body(l90body) + l90dx));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDHedgehogMotion90Body(l90body), Math9090s90min9029090hDD(l90fallLimit, (jgetf90vy9090cGDHedgehogMotion90Body(l90body) + (l90gravity * l90dt))));
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (jgetf90vy9090cGDHedgehogMotion90Body(l90body) * l90dt);
            IF jr90exc # NIL THEN RETURN END;
            l90snap := jif90N9965994();
            IF jr90exc # NIL THEN RETURN END;
            l90surface := jm90support9049090hDDDD9090cGDHedgehogMotion90Profile(l90profile, (jgetf90x9090cGDHedgehogMotion90Body(l90body) + l90sensor), l90bottom, l90snap, Math9090s90max9029090hDD(l90snap, l90dy));
            IF jr90exc # NIL THEN RETURN END;
            IF ((jgetf90vy9090cGDHedgehogMotion90Body(l90body) >= jr90d(0)) & Double9090s90isFinite9019090hD(l90surface)) THEN
                jr90setget(jgetf90y9090cGDHedgehogMotion90Body(l90body), (l90surface - l90foot));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90vy9090cGDHedgehogMotion90Body(l90body), 0);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90grounded9090cGDHedgehogMotion90Body(l90body), TRUE);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90setget(jgetf90grounded9090cGDHedgehogMotion90Body(l90body), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90y9090cGDHedgehogMotion90Body(l90body), (jgetf90y9090cGDHedgehogMotion90Body(l90body) + l90dy));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setX9019090hI9090cGDObject(l90anyType, jr90l2i(Math9090s90round9019090hD(jgetf90x9090cGDHedgehogMotion90Body(l90body))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setY9019090hI9090cGDObject(l90anyType, jr90l2i(Math9090s90round9019090hD(jgetf90y9090cGDHedgehogMotion90Body(l90body))));
        IF jr90exc # NIL THEN RETURN END;
        jm90updatePosition9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90prefix := jr90concat(jr90concat(jr90str("__behavior."), l90name), jr90str("."));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), l90anyType, jr90concat(l90prefix, jr90str("GroundSpeed")), jgetf90vx9090cGDHedgehogMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), l90anyType, jr90concat(l90prefix, jr90str("SpeedX")), jgetf90vx9090cGDHedgehogMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), l90anyType, jr90concat(l90prefix, jr90str("SpeedY")), jgetf90vy9090cGDHedgehogMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTZ9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), l90anyType, jr90concat(l90prefix, jr90str("IsOnFloor")), jgetf90grounded9090cGDHedgehogMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTZ9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), l90anyType, jr90concat(l90prefix, jr90str("IsJumping")), ((~jgetf90grounded9090cGDHedgehogMotion90Body(l90body)) & (jgetf90vy9090cGDHedgehogMotion90Body(l90body) < jr90d(0))));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTZ9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), l90anyType, jr90concat(l90prefix, jr90str("IsLeftKeyPressed")), jgetf90left9090cGDHedgehogMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTZ9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), l90anyType, jr90concat(l90prefix, jr90str("IsRightKeyPressed")), jgetf90right9090cGDHedgehogMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90previousJump9090cGDHedgehogMotion90Body(l90body), jgetf90jump9090cGDHedgehogMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90left9090cGDHedgehogMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90right9090cGDHedgehogMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90jump9090cGDHedgehogMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90step90179090pOOOJTZDDDDDDDDDDD90rV;

(*jclass GDHedgehogMotion_Body extends Object*)
(*jouter GDHedgehogMotion_Body GDHedgehogMotion static*)
TYPE
  GDHedgehogMotion90Body* = POINTER TO GDHedgehogMotion90BodyDesc;
  GDHedgehogMotion90BodyDesc* = RECORD (ObjectDesc)
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90vx*: LONGREAL;
    f90vy*: LONGREAL;
    f90grounded*: BOOLEAN;
    f90placed*: BOOLEAN;
    f90left*: BOOLEAN;
    f90right*: BOOLEAN;
    f90jump*: BOOLEAN;
    f90previousJump*: BOOLEAN;
  END;
VAR
  GDHedgehogMotion90Body9090sinit: BOOLEAN;
PROCEDURE GDHedgehogMotion90Body9090clinit*();
BEGIN
    IF GDHedgehogMotion90Body9090sinit THEN RETURN END;
    GDHedgehogMotion90Body9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion90Body9090clinit;
PROCEDURE GDHedgehogMotion90Body9090initFields*(this: GDHedgehogMotion90Body);
BEGIN
END GDHedgehogMotion90Body9090initFields;
PROCEDURE GDHedgehogMotion90Body9090init9019090pO*(this: GDHedgehogMotion90Body; l90layer: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDHedgehogMotion90Body9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90x := jr90d(jm90getXP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jr90d(jm90getYP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion90Body9090init9019090pO;
PROCEDURE GDHedgehogMotion90Body9090new9019090pO*(l90layer: Object): Object;
  VAR this: GDHedgehogMotion90Body;
BEGIN
    GDHedgehogMotion90Body9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDHedgehogMotion90Body9090init9019090pO(this, l90layer);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDHedgehogMotion90Body9090new9019090pO;

(*jclass GDHedgehogMotion_Profile extends Object*)
(*jouter GDHedgehogMotion_Profile GDHedgehogMotion static*)
TYPE
  GDHedgehogMotion90Profile* = POINTER TO GDHedgehogMotion90ProfileDesc;
  GDHedgehogMotion90ProfileDesc* = RECORD (ObjectDesc)
    f90edges*: Object;
  END;
VAR
  GDHedgehogMotion90Profile9090sinit: BOOLEAN;
PROCEDURE GDHedgehogMotion90Profile9090clinit*();
BEGIN
    IF GDHedgehogMotion90Profile9090sinit THEN RETURN END;
    GDHedgehogMotion90Profile9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion90Profile9090clinit;
PROCEDURE GDHedgehogMotion90Profile9090initFields*(this: GDHedgehogMotion90Profile);
BEGIN
    this.f90edges := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion90Profile9090initFields;
PROCEDURE GDHedgehogMotion90Profile9090init9019090pT*(this: GDHedgehogMotion90Profile; l90encoded: Object);
  VAR
    l90index: INTEGER;
    l90edge: JIntArray;
    l90end: INTEGER;
    l90i: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDHedgehogMotion90Profile9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            WHILE (l90index < jm90length9009090h9090cString(l90encoded)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90edge := jr90newIntArray(4);
                IF jr90exc # NIL THEN RETURN END;
                l90i := 0;
                WHILE (l90i < jr90alen(l90edge)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90end := jm90indexOf9029090hCI9090cString(l90encoded, 44, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                    l90edge.a[l90i] := Integer9090s90parseInt9019090hT(jm90substring9029090hII9090cString(l90encoded, l90index, l90end));
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := (l90end + 1);
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hAI9090cArrayList(this.f90edges, l90edge);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END GDHedgehogMotion90Profile9090init9019090pT;
PROCEDURE GDHedgehogMotion90Profile9090new9019090pT*(l90encoded: Object): Object;
  VAR this: GDHedgehogMotion90Profile;
BEGIN
    GDHedgehogMotion90Profile9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDHedgehogMotion90Profile9090init9019090pT(this, l90encoded);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDHedgehogMotion90Profile9090new9019090pT;
PROCEDURE (VAR this: GDHedgehogMotion90ProfileDesc) m90support9049090pDDDD90rD*(l90x: LONGREAL; l90bottom: LONGREAL; l90above: LONGREAL; l90below: LONGREAL): LONGREAL;
  VAR
    l90nearest: LONGREAL;
    l90edge: JIntArray;
    l90y: LONGREAL;
    l90i: INTEGER;
BEGIN
            l90nearest := Double9090sget90POSITIVE90INFINITY();
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90i := 0;
            LOOP
                IF ~((l90i < jm90size9009090h9090cArrayList(this.f90edges))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                LOOP
                l90edge := jr90toIntArray(jm90get9019090hI9090cArrayList(this.f90edges, l90i));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF ((l90x < jr90d(jr90d(l90edge.a[0]))) OR (l90x >= jr90d(jr90d(l90edge.a[2])))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90y := (jr90d(jr90d(l90edge.a[1])) + ((((l90x - jr90d(jr90d(l90edge.a[0])))) * jr90d(jr90d(((l90edge.a[3] - l90edge.a[1]))))) / jr90d(jr90d(((l90edge.a[2] - l90edge.a[0]))))));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF (((l90bottom - l90above) <= l90y) & (l90y <= (l90bottom + l90below))) THEN
                    l90nearest := Math9090s90min9029090hDD(l90nearest, l90y);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
            RETURN l90nearest;
    RETURN 0.0D0;
END m90support9049090pDDDD90rD;

