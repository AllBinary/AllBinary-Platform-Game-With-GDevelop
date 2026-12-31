(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDRtsSelection extends Object*)
TYPE
  GDRtsSelection* = POINTER TO GDRtsSelectionDesc;
  GDRtsSelectionDesc* = RECORD (ObjectDesc)
    f90selected*: Object;
    f90preview*: Object;
    f90startX*: INTEGER;
    f90startY*: INTEGER;
    f90dragging*: BOOLEAN;
    f90additive*: BOOLEAN;
    f90subtractive*: BOOLEAN;
  END;
VAR
  GDRtsSelection9090sinit: BOOLEAN;
PROCEDURE GDRtsSelection9090clinit*();
BEGIN
    IF GDRtsSelection9090sinit THEN RETURN END;
    GDRtsSelection9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRtsSelection9090clinit;
PROCEDURE GDRtsSelection9090initFields*(this: GDRtsSelection);
BEGIN
    this.f90selected := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90preview := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRtsSelection9090initFields;
PROCEDURE GDRtsSelection9090init9009090p*(this: GDRtsSelection);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRtsSelection9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRtsSelection9090init9009090p;
PROCEDURE GDRtsSelection9090new9009090p*(): Object;
  VAR this: GDRtsSelection;
BEGIN
    GDRtsSelection9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRtsSelection9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRtsSelection9090new9009090p;
PROCEDURE (VAR this: GDRtsSelectionDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cHashSet(this.f90selected);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90preview);
        IF jr90exc # NIL THEN RETURN END;
        this.f90dragging := FALSE;
END m90reset9009090p90rV;
(*jparams GDRtsSelection__m_contains_2__pOZ_rZ GDGameLayer,_*)
PROCEDURE (VAR this: GDRtsSelectionDesc) m90contains9029090pOZ90rZ*(l90unit: Object; l90pending: BOOLEAN): BOOLEAN;
  PROCEDURE jif90N990264(): Object;
  BEGIN
    IF l90pending THEN RETURN this.f90preview ELSE RETURN this.f90selected END;
  END jif90N990264;
BEGIN
        RETURN jm90contains9019090hO((jif90N990264()), l90unit);
    RETURN FALSE;
END m90contains9029090pOZ90rZ;
(*jparams GDRtsSelection__m_update_9__pOOOIITTTI_rV GDInstructionState,ArrayList,GDGameLayer,_,_,String,String,String,_*)
PROCEDURE (VAR this: GDRtsSelectionDesc) m90update90999090pOOOIITTTI90rV*(l90state: Object; l90units: Object; l90painter: Object; l90x: INTEGER; l90y: INTEGER; l90button: Object; l90add: Object; l90subtract: Object; l90color: INTEGER);
  VAR
    l90pressed: BOOLEAN;
    l90left: INTEGER;
    l90right: INTEGER;
    l90top: INTEGER;
    l90bottom: INTEGER;
    l90box: BOOLEAN;
    l90anyType: Object;
    l90centerX: INTEGER;
    l90centerY: INTEGER;
    l90contains: BOOLEAN;
    l90unit: Object;
    jfi90N991253: INTEGER;
    jfit90N991253: Object;
  PROCEDURE jif90N991527(): BOOLEAN;
  BEGIN
    IF l90box THEN RETURN ((((l90centerX >= l90left) & (l90centerX <= l90right)) & (l90centerY >= l90top)) & (l90centerY <= l90bottom)) ELSE RETURN jm90pathContains9029090hII9090cGDGameLayer(l90unit, l90x, l90y) END;
  END jif90N991527;
BEGIN
        jm90beginFrame9009090h9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90painter));
        IF jr90exc # NIL THEN RETURN END;
        l90pressed := jm90pointerDown9019090hT9090cGDInstructionState(l90state, l90button);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90pressed & (~this.f90dragging)) THEN
            this.f90dragging := TRUE;
            this.f90startX := l90x;
            this.f90startY := l90y;
            this.f90additive := jm90held9019090hT9090cGDInstructionState(l90state, l90add);
            IF jr90exc # NIL THEN RETURN END;
            this.f90subtractive := jm90held9019090hT9090cGDInstructionState(l90state, l90subtract);
            IF jr90exc # NIL THEN RETURN END;
            IF ((~this.f90additive) & (~this.f90subtractive)) THEN
                jm90clear9009090h9090cHashSet(this.f90selected);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~this.f90dragging) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90left := Math9090s90min9029090hII(this.f90startX, l90x);
        IF jr90exc # NIL THEN RETURN END;
        l90right := Math9090s90max9029090hII(this.f90startX, l90x);
        IF jr90exc # NIL THEN RETURN END;
        l90top := Math9090s90min9029090hII(this.f90startY, l90y);
        IF jr90exc # NIL THEN RETURN END;
        l90bottom := Math9090s90max9029090hII(this.f90startY, l90y);
        IF jr90exc # NIL THEN RETURN END;
        l90box := ((l90left # l90right) & (l90top # l90bottom));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90pressed & l90box) THEN
            jm90rectangle9059090hIIIII9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90painter), l90left, l90top, l90right, l90bottom, l90color);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90preview);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N991253 := jm90iterator9009090h(l90units);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N991253 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N991253) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90unit := jm90next9009090h9090cIterator(jfit90N991253);
                IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90unit) THEN
                jm90remove9019090hO9090cHashSet(this.f90selected, l90unit);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90unit);
            IF jr90exc # NIL THEN RETURN END;
            l90centerX := (jm90CenterX9009090h9090cGDObject(l90anyType) - jm90spriteOriginX9009090h9090cGDGameLayer(l90unit));
            IF jr90exc # NIL THEN RETURN END;
            l90centerY := (jm90CenterY9009090h9090cGDObject(l90anyType) - jm90spriteOriginY9009090h9090cGDGameLayer(l90unit));
            IF jr90exc # NIL THEN RETURN END;
            l90contains := jif90N991527();
            IF jr90exc # NIL THEN RETURN END;
            IF l90contains THEN
                jm90add9019090hO9090cHashSet(this.f90preview, l90unit);
                IF jr90exc # NIL THEN RETURN END;
            END;
                EXIT;
            END;
        END;
        IF (~l90pressed) THEN
            IF this.f90subtractive THEN
                jm90removeAll9019090hO9090cHashSet(this.f90selected, this.f90preview);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90addAll9019090hO9090cHashSet(this.f90selected, this.f90preview);
                IF jr90exc # NIL THEN RETURN END;
            END;
            jm90clear9009090h9090cHashSet(this.f90preview);
            IF jr90exc # NIL THEN RETURN END;
            this.f90dragging := FALSE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90update90999090pOOOIITTTI90rV;

