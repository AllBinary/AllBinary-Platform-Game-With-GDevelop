(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDFlash extends Object*)
TYPE
  GDFlash* = POINTER TO GDFlashDesc;
  GDFlashDesc* = RECORD (ObjectDesc)
    f90kind*: Object;
    f90halfPeriod*: LONGREAL;
    f90elapsed*: LONGINT;
    f90duration*: LONGINT;
    f90running*: BOOLEAN;
    f90original*: BOOLEAN;
    f90opacity*: REAL;
    f90target*: LONGREAL;
    f90color*: Object;
    f90tint*: Object;
    f90effect*: Object;
  END;
VAR
  GDFlash9090sinit: BOOLEAN;
PROCEDURE GDFlash9090clinit*();
BEGIN
    IF GDFlash9090sinit THEN RETURN END;
    GDFlash9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDFlash9090clinit;
PROCEDURE GDFlash9090initFields*(this: GDFlash);
BEGIN
    this.f90effect := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDFlash9090initFields;
PROCEDURE GDFlash9090init9029090pTD*(this: GDFlash; l90kind: Object; l90period: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFlash9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90kind := l90kind;
        this.f90halfPeriod := l90period;
END GDFlash9090init9029090pTD;
PROCEDURE GDFlash9090new9029090pTD*(l90kind: Object; l90period: LONGREAL): Object;
  VAR this: GDFlash;
BEGIN
    GDFlash9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFlash9090init9029090pTD(this, l90kind, l90period);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFlash9090new9029090pTD;
PROCEDURE (VAR this: GDFlashDesc) m90running9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90running;
    RETURN FALSE;
END m90running9009090p90rZ;
PROCEDURE (VAR this: GDFlashDesc) m90period9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90halfPeriod;
    RETURN 0.0D0;
END m90period9009090p90rD;
PROCEDURE (VAR this: GDFlashDesc) m90period9019090pD90rV*(l90seconds: LONGREAL);
BEGIN
        this.f90halfPeriod := Math9090s90max9029090hDD(0.001D0, l90seconds);
        IF jr90exc # NIL THEN RETURN END;
END m90period9019090pD90rV;
(*jparams GDFlash__m_start_6__pOODODT_rV GDGameLayer,GDInstructionState,_,BasicColor,_,String*)
PROCEDURE (VAR this: GDFlashDesc) m90start9069090pOODODT90rV*(l90layer: Object; l90state: Object; l90seconds: LONGREAL; l90tint: Object; l90target: LONGREAL; l90effect: Object);
  PROCEDURE ^ jif90N865399(): BOOLEAN;
  PROCEDURE ^ jif90N86855(): LONGINT;
  PROCEDURE jif90N865399(): BOOLEAN;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90kind, jr90str("FlashEffect")) THEN RETURN Boolean9090s90parseBoolean9019090hU(jm90getOrDefault9029090hTT9090cHashMap(jm90effects9019090hO9090cGDInstructionState(l90state, l90layer), l90effect, jr90str("false"))) ELSE RETURN jm90isVisible9009090h9090cGDGameLayer(l90layer) END;
  END jif90N865399;
  PROCEDURE jif90N86855(): LONGINT;
  BEGIN
    IF (l90seconds > jr90d(0.0D0)) THEN RETURN (this.f90elapsed + Math9090s90max9029090hJU(jr90long(1), Math9090s90round9019090hD((l90seconds * jr90d(1000.0D0))))) ELSE RETURN 0 END;
  END jif90N86855;
BEGIN
        IF (this.f90running & (~jm90equals9019090hT9090cString(this.f90effect, l90effect))) THEN
            GDFlash9090u90stop9029090hOO(this.jself, l90layer, l90state);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~this.f90running) THEN
            this.f90color := jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            this.f90opacity := jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            this.f90original := jif90N865399();
            IF jr90exc # NIL THEN RETURN END;
            this.f90running := TRUE;
            this.f90elapsed := 0;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90tint := l90tint;
        this.f90effect := l90effect;
        this.f90target := Math9090s90max9029090hID(0, Math9090s90min9029090hID(255, l90target));
        IF jr90exc # NIL THEN RETURN END;
        this.f90duration := jif90N86855();
        IF jr90exc # NIL THEN RETURN END;
        GDFlash9090u90step9039090hOOI(this.jself, l90layer, l90state, 0);
        IF jr90exc # NIL THEN RETURN END;
END m90start9069090pOODODT90rV;
(*jparams GDFlash__m_stop_2__pOO_rV GDGameLayer,GDInstructionState*)
PROCEDURE (VAR this: GDFlashDesc) m90stop9029090pOO90rV*(l90layer: Object; l90state: Object);
BEGIN
        IF this.f90running THEN
            this.f90running := FALSE;
            GDFlash9090u90apply9049090hOOZI(this.jself, l90layer, l90state, FALSE, 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90stop9029090pOO90rV;
(*jparams GDFlash__m_step_3__pOOJ_rV GDGameLayer,GDInstructionState,_*)
PROCEDURE (VAR this: GDFlashDesc) m90step9039090pOOJ90rV*(l90layer: Object; l90state: Object; l90delta: LONGINT);
  VAR
    l90phase: LONGREAL;
    l90t: LONGREAL;
    l90ease: LONGREAL;
  PROCEDURE ^ jif90N87605(): LONGREAL;
  PROCEDURE ^ jif90N87681(): LONGREAL;
  PROCEDURE jif90N87605(): LONGREAL;
  BEGIN
    IF (l90phase <= jr90d(1.0D0)) THEN RETURN l90phase ELSE RETURN (jr90d(2.0D0) - l90phase) END;
  END jif90N87605;
  PROCEDURE jif90N87681(): LONGREAL;
  BEGIN
    IF (l90t < 0.5D0) THEN RETURN (((jr90d(4.0D0) * l90t) * l90t) * l90t) ELSE RETURN (jr90d(1.0D0) - (((jr90d(4.0D0) * ((jr90d(1.0D0) - l90t))) * ((jr90d(1.0D0) - l90t))) * ((jr90d(1.0D0) - l90t)))) END;
  END jif90N87681;
BEGIN
        IF (~this.f90running) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90elapsed := (this.f90elapsed + l90delta);
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90duration > 0) & (this.f90elapsed >= this.f90duration)) THEN
            GDFlash9090u90stop9029090hOO(this.jself, l90layer, l90state);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90phase := jr90drem((jr90d(this.f90elapsed) / Math9090s90max9029090hDD(1.0D0, (jr90d(1000.0D0) * this.f90halfPeriod))), 2);
        IF jr90exc # NIL THEN RETURN END;
        l90t := jif90N87605();
        IF jr90exc # NIL THEN RETURN END;
        l90ease := jif90N87681();
        IF jr90exc # NIL THEN RETURN END;
        GDFlash9090u90apply9049090hOOZD(this.jself, l90layer, l90state, (l90phase < jr90d(1.0D0)), l90ease);
        IF jr90exc # NIL THEN RETURN END;
END m90step9039090pOOJ90rV;
(*jparams GDFlash__m_apply_4__pOOZD_rV GDGameLayer,GDInstructionState,_,_*)
PROCEDURE (VAR this: GDFlashDesc) m90apply9049090pOOZD90rV*(l90layer: Object; l90state: Object; l90on: BOOLEAN; l90ease: LONGREAL);
  VAR
    jsw90N88007: Object;
    jswcont90N88007: BOOLEAN;
  PROCEDURE jif90N88134(): Object;
  BEGIN
    IF l90on THEN RETURN this.f90tint ELSE RETURN this.f90color END;
  END jif90N88134;
BEGIN
        jswcont90N88007 := FALSE;
        jsw90N88007 := this.f90kind;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N88007 = jr90str("Flash")) THEN
                jm90setVisible9019090hZ9090cGDGameLayer(l90layer, (l90on # this.f90original));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N88007 = jr90str("FlashColor")) THEN
                jr90setget(jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jif90N88134());
                IF jr90exc # NIL THEN RETURN END;
                jm90setBasicColor9019090hO9090cGDGameLayer(l90layer, jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N88007 = jr90str("FlashOpacity")) THEN
                jr90setget(jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2f(((jr90d(this.f90opacity) + (((this.f90target - jr90d(this.f90opacity))) * l90ease)))));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N88007 = jr90str("FlashEffect")) THEN
                jm90put9029090hTT9090cHashMap(jm90effects9019090hO9090cGDInstructionState(l90state, l90layer), this.f90effect, Boolean9090s90toString9019090hZ((l90on # this.f90original)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            EXIT;
        END;
END m90apply9049090pOOZD90rV;

