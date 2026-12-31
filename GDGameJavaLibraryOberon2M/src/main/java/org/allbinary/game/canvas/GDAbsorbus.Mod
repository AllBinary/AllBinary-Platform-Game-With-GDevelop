(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDAbsorbus extends Object*)
TYPE
  GDAbsorbus* = POINTER TO GDAbsorbusDesc;
  GDAbsorbusDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDAbsorbus9090sinit: BOOLEAN;
  GDAbsorbus9090sv90REFERENCE90DIAMETER*: REAL;
PROCEDURE GDAbsorbus9090sget90REFERENCE90DIAMETER*(): REAL; BEGIN GDAbsorbus9090clinit(); RETURN GDAbsorbus9090sv90REFERENCE90DIAMETER END GDAbsorbus9090sget90REFERENCE90DIAMETER;
PROCEDURE GDAbsorbus9090sset90REFERENCE90DIAMETER*(v: REAL): REAL; BEGIN GDAbsorbus9090clinit(); GDAbsorbus9090sv90REFERENCE90DIAMETER := v; RETURN v END GDAbsorbus9090sset90REFERENCE90DIAMETER;
PROCEDURE GDAbsorbus9090clinit*();
BEGIN
    IF GDAbsorbus9090sinit THEN RETURN END;
    GDAbsorbus9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDAbsorbus9090sv90REFERENCE90DIAMETER := 124.0E0;
END GDAbsorbus9090clinit;
PROCEDURE GDAbsorbus9090initFields*(this: GDAbsorbus);
BEGIN
END GDAbsorbus9090initFields;
PROCEDURE GDAbsorbus9090init9009090p*(this: GDAbsorbus);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDAbsorbus9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDAbsorbus9090init9009090p;
PROCEDURE GDAbsorbus9090new9009090p*(): Object;
  VAR this: GDAbsorbus;
BEGIN
    GDAbsorbus9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAbsorbus9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAbsorbus9090new9009090p;
(*jparams GDAbsorbus__s_selected_4__pOAOIZ ArrayList,_,_,_*)
PROCEDURE GDAbsorbus9090s90selected9049090pOAOIZ*(l90candidates: Object; l90picked: JObjArray; l90slot: INTEGER; l90newest: BOOLEAN): Object;
  VAR
    l90candidate: Object;
    jfi90N992443: INTEGER;
    jfit90N992443: JObjArray;
  PROCEDURE jif90N992583(): INTEGER;
  BEGIN
    IF l90newest THEN RETURN (jm90size9009090h9090cArrayList(l90candidates) - 1) ELSE RETURN 0 END;
  END jif90N992583;
BEGIN
    GDAbsorbus9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (((l90slot >= 0) & (l90slot < jr90alen(l90picked))) & jm90contains9019090hO9090cArrayList(l90candidates, l90picked.a[l90slot])) THEN
            RETURN l90picked.a[l90slot];
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jfit90N992443 := l90picked;
        jfi90N992443 := 0;
        LOOP
            IF jfi90N992443 >= jfit90N992443.jlen THEN EXIT END;
            l90candidate := jfit90N992443.a[jfi90N992443]; jfi90N992443 := jfi90N992443 + 1;
            IF ((l90candidate # NIL) & jm90contains9019090hO9090cArrayList(l90candidates, l90candidate)) THEN
                RETURN l90candidate;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN jm90get9019090hI9090cArrayList(l90candidates, jif90N992583());
    RETURN NIL;
END GDAbsorbus9090s90selected9049090pOAOIZ;
(*jparams GDAbsorbus__s_execute_5__pOTAOII GDInstruction,String,_,_,_*)
PROCEDURE GDAbsorbus9090s90execute9059090pOTAOII*(l90data: Object; l90action: Object; l90picked: JObjArray; l90sourceSlot: INTEGER; l90targetSlot: INTEGER): BOOLEAN;
  VAR
    l90place: BOOLEAN;
    l90remove: BOOLEAN;
    l90sources: Object;
    l90targets: Object;
    l90first: Object;
    l90attached: BOOLEAN;
    l90image: Object;
    l90second: Object;
    l90scale: REAL;
    l90physics: Object;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90vx: LONGREAL;
    l90vy: LONGREAL;
    l90otherX: LONGREAL;
    l90otherY: LONGREAL;
    l90diameter: LONGREAL;
    l90other: LONGREAL;
    l90reduced: LONGREAL;
    l90original: LONGREAL;
    l90transferred: LONGREAL;
    l90total: LONGREAL;
    jfi90N993348: INTEGER;
    jfit90N993348: Object;
  PROCEDURE jif90N993083(): INTEGER;
  BEGIN
    IF (l90place OR l90remove) THEN RETURN 2 ELSE RETURN 3 END;
  END jif90N993083;
BEGIN
    GDAbsorbus9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90place := jm90equals9019090hT9090cString(l90action, jr90str("Absorbus::PlaceImage"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90remove := jm90equals9019090hT9090cString(l90action, jr90str("Absorbus::RemoveWithImage"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90sources := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90targets := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1), l90sources);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, jif90N993083()), l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90isEmpty9009090h9090cArrayList(l90sources) OR jm90isEmpty9009090h9090cArrayList(l90targets)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90first := GDAbsorbus9090s90selected9049090hOAOIZ(l90sources, l90picked, l90sourceSlot, l90place);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isDestroyed9009090h9090cGDGameLayer(l90first) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF l90remove THEN
            l90attached := FALSE;
            jfit90N993348 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N993348 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N993348) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90image := jm90next9009090h9090cIterator(jfit90N993348);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90image)) & jm90attached9029090hOO9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data), l90image, l90first)) THEN
                    jm90setDestroyed9019090hZ9090cGDGameLayer(l90image, TRUE);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90attached := TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF l90attached THEN
                jm90setDestroyed9019090hZ9090cGDGameLayer(l90first, TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            RETURN l90attached;
        END;
        l90second := GDAbsorbus9090s90selected9049090hOAOIZ(l90targets, l90picked, l90targetSlot, l90place);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((l90second = l90first) OR jm90isDestroyed9009090h9090cGDGameLayer(l90second)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF l90place THEN
            l90scale := (jr90d2f(jr90d(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90first)))) / GDAbsorbus9090sget90REFERENCE90DIAMETER());
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90second)), l90scale);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90second)), l90scale);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90setScalable9009090h9090cGDGameLayer(l90second);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDAbsorbus9090s90center9039090hOII(l90second, jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90first)), jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90first)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        l90physics := jm90physics9009090h9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jm90ready9009090h9090cGDPhysicsWorld(l90physics)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx := jr90d((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90second)) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90first))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy := jr90d((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90second)) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90first))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90vx := jm90velocity9029090hOZ9090cGDPhysicsWorld(l90physics, l90first, TRUE);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90vy := jm90velocity9029090hOZ9090cGDPhysicsWorld(l90physics, l90first, FALSE);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90otherX := jm90velocity9029090hOZ9090cGDPhysicsWorld(l90physics, l90second, TRUE);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90otherY := jm90velocity9029090hOZ9090cGDPhysicsWorld(l90physics, l90second, FALSE);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(l90action, jr90str("Absorbus::AreGoingNearer")) THEN
            RETURN (((l90dx * ((l90vx - l90otherX))) + (l90dy * ((l90vy - l90otherY)))) > jr90d(0.0D0));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90diameter := jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90first));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90other := jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90second));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90reduced := Math9090s90max9029090hID(0, ((jr90d(2.0D0) * Math9090s90hypot9029090hDD(l90dx, l90dy)) - l90diameter));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((l90reduced >= l90other) OR (l90diameter <= jr90d(0.0D0))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90original := (l90diameter * l90diameter);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90transferred := ((l90other * l90other) - (l90reduced * l90reduced));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90total := (l90original + l90transferred);
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDAbsorbus9090s90resize9039090hOOI(l90physics, l90first, jr90l2i(Math9090s90round9019090hD(Math9090s90sqrt9019090hD(l90total))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDAbsorbus9090s90resize9039090hOOI(l90physics, l90second, jr90l2i(Math9090s90round9019090hD(l90reduced)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90velocity9039090hODD9090cGDPhysicsWorld(l90physics, l90first, ((((l90vx * l90original) + (l90otherX * l90transferred))) / l90total), ((((l90vy * l90original) + (l90otherY * l90transferred))) / l90total));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END GDAbsorbus9090s90execute9059090pOTAOII;
(*jparams GDAbsorbus__s_center_3__pOII GDGameLayer,_,_*)
PROCEDURE GDAbsorbus9090s90center9039090pOII*(l90layer: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
    GDAbsorbus9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jm90setPosition9039090hIII9090cGDGameLayer(l90layer, ((jm90getXP9009090h9090cGDGameLayer(l90layer) + l90x) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))), ((jm90getYP9009090h9090cGDGameLayer(l90layer) + l90y) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))), jm90getZP9009090h9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
        IF jr90exc # NIL THEN RETURN END;
END GDAbsorbus9090s90center9039090pOII;
(*jparams GDAbsorbus__s_resize_3__pOOI GDPhysicsWorld,GDGameLayer,_*)
PROCEDURE GDAbsorbus9090s90resize9039090pOOI*(l90physics: Object; l90layer: Object; l90size: INTEGER);
  VAR
    l90anyType: Object;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
    GDAbsorbus9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90x := jm90CenterX9009090h9090cGDObject(l90anyType);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jm90CenterY9009090h9090cGDObject(l90anyType);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90scaleX9090cGDObject(l90anyType), (jgetf90scaleX9090cGDObject(l90anyType) * (jr90d2f(l90size) / jr90d2f(jr90d(Math9090s90max9029090hII(1, jgetf90width9090cGDObject(l90anyType)))))));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90scaleY9090cGDObject(l90anyType), (jgetf90scaleY9090cGDObject(l90anyType) * (jr90d2f(l90size) / jr90d2f(jr90d(Math9090s90max9029090hII(1, jgetf90height9090cGDObject(l90anyType)))))));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateSize9029090hII9090cGDObject(l90anyType, l90size, l90size);
        IF jr90exc # NIL THEN RETURN END;
        jm90updateSize9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jm90setScalable9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        GDAbsorbus9090s90center9039090hOII(l90layer, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        jm90resizeCircle9029090hOI9090cGDPhysicsWorld(l90physics, l90layer, l90size);
        IF jr90exc # NIL THEN RETURN END;
END GDAbsorbus9090s90resize9039090pOOI;

