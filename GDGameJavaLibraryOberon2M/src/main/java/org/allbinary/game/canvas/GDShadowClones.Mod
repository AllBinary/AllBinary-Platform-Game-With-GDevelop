(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDShadowClones extends Object*)
TYPE
  GDShadowClones* = POINTER TO GDShadowClonesDesc;
  GDShadowClonesDesc* = RECORD (ObjectDesc)
    f90owner*: Object;
    f90clones*: Object;
    f90history*: Object;
    f90head*: INTEGER;
  END;
VAR
  GDShadowClones9090sinit: BOOLEAN;
PROCEDURE GDShadowClones9090clinit*();
BEGIN
    IF GDShadowClones9090sinit THEN RETURN END;
    GDShadowClones9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDShadowClones9090clinit;
PROCEDURE GDShadowClones9090initFields*(this: GDShadowClones);
BEGIN
    this.f90clones := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90history := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDShadowClones9090initFields;
PROCEDURE GDShadowClones9090init9019090pO*(this: GDShadowClones; l90owner: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDShadowClones9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90owner := l90owner;
END GDShadowClones9090init9019090pO;
PROCEDURE GDShadowClones9090new9019090pO*(l90owner: Object): Object;
  VAR this: GDShadowClones;
BEGIN
    GDShadowClones9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDShadowClones9090init9019090pO(this, l90owner);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDShadowClones9090new9019090pO;
PROCEDURE (VAR this: GDShadowClonesDesc) m90trim9019090pI90rV*(l90count: INTEGER);
  VAR
    l90clone: Object;
BEGIN
        WHILE (jm90size9009090h9090cArrayList(this.f90clones) > l90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90clone := jm90remove9019090hI9090cArrayList(this.f90clones, (jm90size9009090h9090cArrayList(this.f90clones) - 1));
            IF jr90exc # NIL THEN RETURN END;
            jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(this.f90owner), l90clone);
            IF jr90exc # NIL THEN RETURN END;
            jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90clone), this.f90owner);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90clone)) THEN
                jm90setDestroyed9019090hZ9090cGDGameLayer(l90clone, TRUE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90trim9019090pI90rV;
PROCEDURE (VAR this: GDShadowClonesDesc) m90expired9009090p90rZ*(): BOOLEAN;
BEGIN
        IF (~jm90isDestroyed9009090h9090cGDGameLayer(this.f90owner)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDShadowClones9090u90trim9019090hI(this.jself, 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90expired9009090p90rZ;
PROCEDURE GDShadowClones9090s90scale9059090pFDDZZ*(l90value: REAL; l90end: LONGREAL; l90ratio: LONGREAL; l90copyScale: BOOLEAN; l90copyFlip: BOOLEAN): REAL;
  VAR
    l90magnitude: LONGREAL;
  PROCEDURE ^ jif90N9917499(): LONGREAL;
  PROCEDURE ^ jif90N9917699(): REAL;
  PROCEDURE ^ jif90N9919913(): LONGREAL;
  PROCEDURE jif90N9917499(): LONGREAL;
  BEGIN
    IF (l90end # jr90d(1.0D0)) THEN RETURN ((Math9090s90abs9019090hF(l90value) * ((jr90d(1.0D0) - l90ratio))) + (l90end * l90ratio)) ELSE RETURN jif90N9917699() END;
  END jif90N9917499;
  PROCEDURE jif90N9917699(): REAL;
  BEGIN
    IF l90copyScale THEN RETURN Math9090s90abs9019090hF(l90value) ELSE RETURN 1 END;
  END jif90N9917699;
  PROCEDURE jif90N9919913(): LONGREAL;
  BEGIN
    IF (l90copyFlip & (l90value < jr90d2f(jr90d(0.0E0)))) THEN RETURN (-l90magnitude) ELSE RETURN l90magnitude END;
  END jif90N9919913;
BEGIN
    GDShadowClones9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90magnitude := jif90N9917499();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90d2f((jif90N9919913()));
    RETURN 0.0E0;
END GDShadowClones9090s90scale9059090pFDDZZ;
(*jparams GDShadowClones__m_animate_14__pOOIIDDDZZZZZZZ_rV GDInstructionState,GDExtensionObjectList,_,_,_,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDShadowClonesDesc) m90animate90149090pOOIIDDDZZZZZZZ90rV*(l90state: Object; l90factory: Object; l90count: INTEGER; l90gap: INTEGER; l90start: LONGREAL; l90end: LONGREAL; l90targetScale: LONGREAL; l90scaleX90j1: BOOLEAN; l90scaleY90j1: BOOLEAN; l90angle90j1: BOOLEAN; l90animation90j1: BOOLEAN; l90frame90j1: BOOLEAN; l90horizontal: BOOLEAN; l90vertical: BOOLEAN);
  VAR
    l90source: Object;
    l90size: INTEGER;
    l90initial: Object;
    l90i: INTEGER;
    l90lastOpacity: LONGREAL;
    l90lastScale: LONGREAL;
    l90pose: Object;
    l90next: Object;
    l90clone: Object;
    l90anyType: Object;
    l90ratio: LONGREAL;
BEGIN
        IF (((l90count < 0) OR (l90gap < 0)) OR ((l90count * Math9090s90max9029090hII(l90gap, 1)) >= Integer9090sget90MAX90VALUE())) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Invalid shadow history size")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90source := jgetf90gdObject9090cGDGameLayer(this.f90owner);
        IF jr90exc # NIL THEN RETURN END;
        l90size := ((l90count * l90gap) + 1);
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90size9009090h9090cArrayList(this.f90history) # l90size) THEN
            jm90clear9009090h9090cArrayList(this.f90history);
            IF jr90exc # NIL THEN RETURN END;
            this.f90head := 0;
            l90i := 0;
            WHILE (l90i < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initial := Pose9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90read9019090hO9090cPose(l90initial, this.f90owner);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cArrayList(this.f90history, l90initial);
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90read9019090hO9090cObject(jm90get9019090hI9090cArrayList(this.f90history, this.f90head), this.f90owner);
        IF jr90exc # NIL THEN RETURN END;
        GDShadowClones9090u90trim9019090hI(this.jself, l90count);
        IF jr90exc # NIL THEN RETURN END;
        l90lastOpacity := Math9090s90max9029090hDD(l90end, (((l90start - l90end)) / jr90d(jr90d(((l90count + 1))))));
        IF jr90exc # NIL THEN RETURN END;
        l90lastScale := Math9090s90max9029090hDD(l90targetScale, (1.0D0 / jr90d(jr90d(((l90count + 1))))));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90pose := jm90get9019090hI9090cArrayList(this.f90history, jr90irem((((this.f90head + l90size) - (((l90i + 1)) * l90gap))), l90size));
            IF jr90exc # NIL THEN RETURN END;
            IF ((jm90size9009090h9090cArrayList(this.f90clones) = l90i) OR jm90isDestroyed9009090h9090cObject(jm90get9019090hI9090cArrayList(this.f90clones, l90i))) THEN
                l90next := jm90create9049090hOIIT9090cGDExtensionObjectList(l90factory, l90state, jgetf90x9090cPose(l90pose), jgetf90y9090cPose(l90pose), jgetf90gdLayerName9090cGDObject(l90source));
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90size9009090h9090cArrayList(this.f90clones) = l90i) THEN
                    jm90add9019090hO9090cArrayList(this.f90clones, l90next);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(this.f90owner), jm90set9029090hIO9090cArrayList(this.f90clones, l90i, l90next));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(this.f90owner), l90next);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90next), this.f90owner);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90next)), (jgetf90zOrder9090cGDObject(l90source) - 1));
                IF jr90exc # NIL THEN RETURN END;
                jm90moveDXYZ9039090hIII9090cGDGameLayer(l90next, 0, 0, (jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90next)) - jm90getZP9009090h9090cGDGameLayer(l90next)));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateDepth9019090hO9090cGDInstructionState(l90state, l90next);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90clone := jm90get9019090hI9090cArrayList(this.f90clones, l90i);
            IF jr90exc # NIL THEN RETURN END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90clone);
            IF jr90exc # NIL THEN RETURN END;
            l90ratio := (((jr90d(jr90d(l90i)) + 1.0D0)) / jr90d(jr90d(l90count)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90clone, jgetf90x9090cPose(l90pose), jgetf90y9090cPose(l90pose), jgetf90zOrder9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90opacity9090cGDObject(l90anyType), jr90d2f(((jr90d(jgetf90opacity9090cGDObject(l90source)) * (((l90start * ((jr90d(1.0D0) - l90ratio))) + (l90lastOpacity * l90ratio)))))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90scaleX9090cGDObject(l90anyType), GDShadowClones9090s90scale9059090hFDDZZ(jgetf90scaleX9090cPose(l90pose), l90lastScale, l90ratio, l90scaleX90j1, l90horizontal));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90scaleY9090cGDObject(l90anyType), GDShadowClones9090s90scale9059090hFDDZZ(jgetf90scaleY9090cPose(l90pose), l90lastScale, l90ratio, l90scaleY90j1, l90vertical));
            IF jr90exc # NIL THEN RETURN END;
            IF l90angle90j1 THEN
                jm90setAngle9029090hIO9090cGDObject(l90anyType, jgetf90angle9090cPose(l90pose), l90clone);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF (l90animation90j1 & jm90setAnimationByIndex9019090hI9090cGDObject(l90anyType, jgetf90animation9090cPose(l90pose))) THEN
                jm90resetAnimation9009090h9090cGDGameLayer(l90clone);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF l90frame90j1 THEN
                jm90pauseAnimation9009090h9090cGDGameLayer(l90clone);
                IF jr90exc # NIL THEN RETURN END;
                jm90changeFrame9019090hI9090cGDGameLayer(l90clone, jgetf90frame9090cPose(l90pose));
                IF jr90exc # NIL THEN RETURN END;
            END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90clone, 0);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90head := jr90irem(((this.f90head + 1)), l90size);
        IF jr90exc # NIL THEN RETURN END;
END m90animate90149090pOOIIDDDZZZZZZZ90rV;

(*jclass Pose extends Object*)
(*jouter Pose GDShadowClones static*)
TYPE
  Pose* = POINTER TO PoseDesc;
  PoseDesc* = RECORD (ObjectDesc)
    f90x*: INTEGER;
    f90y*: INTEGER;
    f90angle*: INTEGER;
    f90scaleX*: REAL;
    f90scaleY*: REAL;
    f90animation*: INTEGER;
    f90frame*: INTEGER;
  END;
VAR
  Pose9090sinit: BOOLEAN;
PROCEDURE Pose9090clinit*();
BEGIN
    IF Pose9090sinit THEN RETURN END;
    Pose9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Pose9090clinit;
PROCEDURE Pose9090initFields*(this: Pose);
BEGIN
END Pose9090initFields;
PROCEDURE Pose9090init9009090p*(this: Pose);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Pose9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Pose9090init9009090p;
PROCEDURE Pose9090new9009090p*(): Object;
  VAR this: Pose;
BEGIN
    Pose9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Pose9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Pose9090new9009090p;
(*jparams Pose__m_read_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: PoseDesc) m90read9019090pO90rV*(l90owner: Object);
  VAR
    l90anyType: Object;
BEGIN
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90owner);
            IF jr90exc # NIL THEN RETURN END;
            this.f90x := jm90X9009090h9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jm90Y9009090h9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90angle := jm90Angle9009090h9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90scaleX := jgetf90scaleX9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90scaleY := jgetf90scaleY9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90animation := jgetf90animation9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90frame := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDGameLayer(l90owner));
            IF jr90exc # NIL THEN RETURN END;
END m90read9019090pO90rV;

