(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDInstructionOperands extends Object*)
TYPE
  GDInstructionOperands* = POINTER TO GDInstructionOperandsDesc;
  GDInstructionOperandsDesc* = RECORD (ObjectDesc)
    f90scene*: Object;
    f90game*: Object;
    f90state*: Object;
    f90variables*: Object;
    f90util*: Object;
    f90arguments*: Object;
    f90selection*: Object;
    f90other*: Object;
    f90context*: JObjArray;
    f90selected*: INTEGER;
    f90nearestNode*: INTEGER;
    f90instanceFilters*: JIntArray;
    f90pointerSource*: BOOLEAN;
    f90pointerSelection*: Object;
    f90countLayers*: Object;
    f90positionFilters*: Object;
    f90pointOffsetX*: INTEGER;
    f90pointOffsetY*: INTEGER;
  END;
VAR
  GDInstructionOperands9090sinit: BOOLEAN;
  GDInstructionOperands9090sv90RANKS90PER90SUIT*: INTEGER;
  GDInstructionOperands9090sv90SUITS*: INTEGER;
  GDInstructionOperands9090sv90GRID90NEIGHBORS*: Object;
  GDInstructionOperands9090sv90NO90FILTERS*: JIntArray;
PROCEDURE GDInstructionOperands9090sget90RANKS90PER90SUIT*(): INTEGER; BEGIN GDInstructionOperands9090clinit(); RETURN GDInstructionOperands9090sv90RANKS90PER90SUIT END GDInstructionOperands9090sget90RANKS90PER90SUIT;
PROCEDURE GDInstructionOperands9090sset90RANKS90PER90SUIT*(v: INTEGER): INTEGER; BEGIN GDInstructionOperands9090clinit(); GDInstructionOperands9090sv90RANKS90PER90SUIT := v; RETURN v END GDInstructionOperands9090sset90RANKS90PER90SUIT;
PROCEDURE GDInstructionOperands9090sget90SUITS*(): INTEGER; BEGIN GDInstructionOperands9090clinit(); RETURN GDInstructionOperands9090sv90SUITS END GDInstructionOperands9090sget90SUITS;
PROCEDURE GDInstructionOperands9090sset90SUITS*(v: INTEGER): INTEGER; BEGIN GDInstructionOperands9090clinit(); GDInstructionOperands9090sv90SUITS := v; RETURN v END GDInstructionOperands9090sset90SUITS;
PROCEDURE GDInstructionOperands9090sget90GRID90NEIGHBORS*(): Object; BEGIN GDInstructionOperands9090clinit(); RETURN GDInstructionOperands9090sv90GRID90NEIGHBORS END GDInstructionOperands9090sget90GRID90NEIGHBORS;
PROCEDURE GDInstructionOperands9090sset90GRID90NEIGHBORS*(v: Object): Object; BEGIN GDInstructionOperands9090clinit(); GDInstructionOperands9090sv90GRID90NEIGHBORS := v; RETURN v END GDInstructionOperands9090sset90GRID90NEIGHBORS;
PROCEDURE GDInstructionOperands9090sget90NO90FILTERS*(): JIntArray; BEGIN GDInstructionOperands9090clinit(); RETURN GDInstructionOperands9090sv90NO90FILTERS END GDInstructionOperands9090sget90NO90FILTERS;
PROCEDURE GDInstructionOperands9090sset90NO90FILTERS*(v: JIntArray): JIntArray; BEGIN GDInstructionOperands9090clinit(); GDInstructionOperands9090sv90NO90FILTERS := v; RETURN v END GDInstructionOperands9090sset90NO90FILTERS;
PROCEDURE GDInstructionOperands9090clinit*();
BEGIN
    IF GDInstructionOperands9090sinit THEN RETURN END;
    GDInstructionOperands9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionOperands9090sv90RANKS90PER90SUIT := 13;
    GDInstructionOperands9090sv90SUITS := 4;
    GDInstructionOperands9090sv90GRID90NEIGHBORS := jr90str("__Minesweeper.Neighbors");
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionOperands9090sv90NO90FILTERS := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionOperands9090clinit;
PROCEDURE GDInstructionOperands9090initFields*(this: GDInstructionOperands);
BEGIN
    this.f90util := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arguments := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90selection := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90other := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90context := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90nearestNode := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90instanceFilters := GDInstructionOperands9090sget90NO90FILTERS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointerSelection := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90countLayers := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90positionFilters := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionOperands9090initFields;
PROCEDURE GDInstructionOperands9090s90cardColor9019090pD*(l90id: LONGREAL): Object;
  PROCEDURE jif90N106337(): Object;
  BEGIN
    IF (l90id <= jr90d(jr90d(((2 * GDInstructionOperands9090sget90RANKS90PER90SUIT()) - 1)))) THEN RETURN jr90str("Red") ELSE RETURN jr90str("Black") END;
  END jif90N106337;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jif90N106337();
    RETURN NIL;
END GDInstructionOperands9090s90cardColor9019090pD;
(*jparams GDInstructionOperands__m_cardId_2__pOT_rD GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90cardId9029090pOT90rD*(l90layer: Object; l90behavior: Object): LONGREAL;
  VAR
    l90path: Object;
BEGIN
        l90path := jr90concat(jr90concat(jr90str("__behavior."), l90behavior), jr90str(".CardId"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90path)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), l90path);
    RETURN 0.0D0;
END m90cardId9029090pOT90rD;
(*jparams GDInstructionOperands__m_setCardId_3__pOTD_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90setCardId9039090pOTD90rV*(l90layer: Object; l90behavior: Object; l90id: LONGREAL);
BEGIN
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), jr90concat(jr90concat(jr90str("__behavior."), l90behavior), jr90str(".CardId")), l90id);
        IF jr90exc # NIL THEN RETURN END;
END m90setCardId9039090pOTD90rV;
(*jparams GDInstructionOperands__s_cardNumber_2__pDT _,String*)
PROCEDURE GDInstructionOperands9090s90cardNumber9029090pDT*(l90id: LONGREAL; l90member: Object): LONGREAL;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(jr90str("Value"), l90member) THEN
            RETURN jr90drem(l90id, jr90d(GDInstructionOperands9090sget90RANKS90PER90SUIT()));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(jr90str("SuiteId"), l90member) THEN
            RETURN Math9090s90floor9019090hD((l90id / jr90d(jr90d(GDInstructionOperands9090sget90RANKS90PER90SUIT()))));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(jr90str("Id"), l90member) THEN
            RETURN l90id;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unknown card property "), l90member)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0D0;
END GDInstructionOperands9090s90cardNumber9029090pDT;
(*jparams GDInstructionOperands__m_checkCard_4__pOTTT_rZ GDGameLayer,String,String,String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90checkCard9049090pOTTT90rZ*(l90layer: Object; l90type: Object; l90behavior: Object; l90expression: Object): BOOLEAN;
  VAR
    l90id: LONGREAL;
BEGIN
        l90id := GDInstructionOperands9090u90cardId9029090hOT(this.jself, l90layer, l90behavior);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::CheckColor")) THEN
            RETURN jm90equals9019090hO9090cString(GDInstructionOperands9090s90cardColor9019090hD(l90id), GDInstructionOperands9090u90text9019090hT(this.jself, l90expression));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (GDInstructionOperands9090s90cardNumber9029090hDT(l90id, jm90substring9019090hI9090cString(l90type, (jm90lastIndexOf9019090hT9090cString(l90type, jr90str("::Check")) + 7))) = GDInstructionOperands9090u90number9019090hT(this.jself, l90expression));
    RETURN FALSE;
END m90checkCard9049090pOTTT90rZ;
(*jparams GDInstructionOperands__m_sourceLayer_1__pO_rO ArrayList*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90sourceLayer9019090pO90rO*(l90candidates: Object): Object;
  VAR
    l90candidate: Object;
    l90nearest: Object;
    jfi90N108225: INTEGER;
    jfit90N108225: Object;
    jfi90N108710: INTEGER;
    jfit90N108710: JObjArray;
BEGIN
        IF this.f90pointerSource THEN
            jfit90N108225 := jm90iterator9009090h(l90candidates);
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N108225 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N108225) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90candidate := jm90next9009090h9090cIterator(jfit90N108225);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90overPointer9039090hOII9090cGDInstructionState(this.f90state, l90candidate, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util)) THEN
                    RETURN l90candidate;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
        END;
        IF ((this.f90nearestNode >= 0) & jm90containsKey9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode)) THEN
            l90nearest := jm90get9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90contains9019090hO9090cArrayList(l90candidates, l90nearest) THEN
                RETURN l90nearest;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((this.f90selected < jm90size9009090h9090cArrayList(this.f90selection)) & jm90contains9019090hO9090cArrayList(l90candidates, jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected))) THEN
            RETURN jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jfit90N108710 := this.f90context;
        jfi90N108710 := 0;
        LOOP
            IF jfi90N108710 >= jfit90N108710.jlen THEN EXIT END;
            l90candidate := jfit90N108710.a[jfi90N108710]; jfi90N108710 := jfi90N108710 + 1;
            IF ((l90candidate # NIL) & jm90contains9019090hO9090cArrayList(l90candidates, l90candidate)) THEN
                RETURN l90candidate;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN jm90get9019090hI9090cArrayList(l90candidates, 0);
    RETURN NIL;
END m90sourceLayer9019090pO90rO;
(*jparams GDInstructionOperands__m_addPositionFilter_5__pTZTTZ_rV String,_,String,String,_*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90addPositionFilter9059090pTZTTZ90rV*(l90target: Object; l90horizontal: BOOLEAN; l90op: Object; l90threshold: Object; l90inverted: BOOLEAN);
BEGIN
        jm90add9019090hO9090cArrayList(this.f90positionFilters, PositionFilter9090new9059090hTZTTZ(l90target, l90horizontal, l90op, l90threshold, l90inverted));
        IF jr90exc # NIL THEN RETURN END;
END m90addPositionFilter9059090pTZTTZ90rV;
(*jparams GDInstructionOperands__m_pickedCount_2__pTO_rI String,ArrayList*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90pickedCount9029090pTO90rI*(l90target: Object; l90candidates: Object): INTEGER;
  VAR
    l90count: INTEGER;
    l90picked: BOOLEAN;
    l90position: LONGREAL;
    l90filter: Object;
    l90candidate: Object;
    jfi90N10997699: INTEGER;
    jfit90N10997699: Object;
    jfi90N1099804: INTEGER;
    jfit90N1099804: Object;
  PROCEDURE jif90N1099873(): LONGREAL;
  BEGIN
    IF jgetf90horizontal9090cPositionFilter(l90filter) THEN RETURN jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90candidate)) ELSE RETURN jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90candidate)) END;
  END jif90N1099873;
BEGIN
        IF jm90isEmpty9009090h9090cArrayList(this.f90positionFilters) THEN
            RETURN jm90size9009090h9090cArrayList(l90candidates);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90count := 0;
        jfit90N10997699 := jm90iterator9009090h(l90candidates);
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N10997699 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N10997699) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90candidate := jm90next9009090h9090cIterator(jfit90N10997699);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90picked := TRUE;
            jfit90N1099804 := jm90iterator9009090h(this.f90positionFilters);
            IF jr90exc # NIL THEN RETURN 0 END;
            jfi90N1099804 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1099804) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN 0 END;
                l90filter := jm90next9009090h9090cIterator(jfit90N1099804);
                IF jr90exc # NIL THEN RETURN 0 END;
                IF jm90equals9019090hT9090cString(jgetf90target9090cPositionFilter(l90filter), l90target) THEN
                    l90position := jr90d(jif90N1099873());
                    IF jr90exc # NIL THEN RETURN 0 END;
                    IF (jgetf90inverted9090cPositionFilter(l90filter) = GDInstructionOperands9090s90compare9039090hDTD(l90position, jgetf90op9090cPositionFilter(l90filter), GDInstructionOperands9090u90number9019090hT(this.jself, jgetf90threshold9090cPositionFilter(l90filter)))) THEN
                        l90picked := FALSE;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN 0 END;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
            END;
            IF l90picked THEN
                l90count := l90count + 1;
            END;
        END;
        RETURN l90count;
    RETURN 0;
END m90pickedCount9029090pTO90rI;
(*jparams GDInstructionOperands__m_countInstances_2__pTZ_rI String,_*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90countInstances9029090pTZ90rI*(l90target: Object; l90picked: BOOLEAN): INTEGER;
  PROCEDURE jif90N110413(): INTEGER;
  BEGIN
    IF l90picked THEN RETURN GDInstructionOperands9090u90pickedCount9029090hTO(this.jself, l90target, this.f90countLayers) ELSE RETURN jm90size9009090h9090cArrayList(this.f90countLayers) END;
  END jif90N110413;
BEGIN
        IF l90picked THEN
            GDInstructionOperands9090u90collect9029090hTO(this.jself, l90target, this.f90countLayers);
            IF jr90exc # NIL THEN RETURN 0 END;
        ELSE
            GDInstructionOperands9090u90collectScene9029090hTO(this.jself, l90target, this.f90countLayers);
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        RETURN jif90N110413();
    RETURN 0;
END m90countInstances9029090pTZ90rI;
PROCEDURE GDInstructionOperands9090init9029090pOO*(this: GDInstructionOperands; l90scene: Object; l90game: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionOperands9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90scene := l90scene;
        this.f90game := l90game;
        this.f90state := jgetf90instructions9090cGDSceneGlobals(l90scene);
        IF jr90exc # NIL THEN RETURN END;
        this.f90variables := jgetf90variables9090cGDInstructionState(this.f90state);
        IF jr90exc # NIL THEN RETURN END;
END GDInstructionOperands9090init9029090pOO;
PROCEDURE GDInstructionOperands9090new9029090pOO*(l90scene: Object; l90game: Object): Object;
  VAR this: GDInstructionOperands;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInstructionOperands9090init9029090pOO(this, l90scene, l90game);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstructionOperands9090new9029090pOO;
(*jparams GDInstructionOperands__m_collect_2__pTO_rV String,ArrayList*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90collect9029090pTO90rV*(l90name: Object; l90list: Object);
  VAR
    l90n: INTEGER;
    l90node: INTEGER;
    jfi90N111081: INTEGER;
    jfit90N111081: JIntArray;
BEGIN
        GDInstructionOperands9090u90collectScene9029090hTO(this.jself, l90name, l90list);
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jm90isEmpty9009090h9090cString(this.f90pointerSelection)) & jm90equals9019090hT9090cString(this.f90pointerSelection, l90name)) THEN
            l90n := (jm90size9009090h9090cArrayList(l90list) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90n >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                IF (~jm90overPointer9039090hOII9090cGDInstructionState(this.f90state, jm90get9019090hI9090cArrayList(l90list, l90n), jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util))) THEN
                    jm90remove9019090hI9090cArrayList(l90list, l90n);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90n := l90n - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jfit90N111081 := this.f90instanceFilters;
        jfi90N111081 := 0;
        LOOP
            IF jfi90N111081 >= jfit90N111081.jlen THEN EXIT END;
            l90node := jfit90N111081.a[jfi90N111081]; jfi90N111081 := jfi90N111081 + 1;
            jm90restrict9019090hO9090cGDInstanceSelection(jm90picks9019090hI9090cGDInstructionState(this.f90state, l90node), l90list);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90collect9029090pTO90rV;
(*jparams GDInstructionOperands__m_copyGridFields_3__pOOAT2_rZ GDGameLayer,GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90copyGridFields9039090pOOAT290rZ*(l90source: Object; l90target90j1: Object; l90fields: JObjArray): BOOLEAN;
  VAR
    l90path: Object;
    l90value: Object;
    l90field: JObjArray;
    jfi90N111371: INTEGER;
    jfit90N111371: JObjArray;
  PROCEDURE jif90N111517(): Object;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90source), l90path) THEN RETURN jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90source), l90path) ELSE RETURN l90field.a[2] END;
  END jif90N111517;
BEGIN
        IF ((((l90source = NIL) OR (l90target90j1 = NIL)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90source)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90target90j1)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N111371 := l90fields;
        jfi90N111371 := 0;
        LOOP
            IF jfi90N111371 >= jfit90N111371.jlen THEN EXIT END;
            LOOP
                l90field := jr90toObjArray(jfit90N111371.a[jfi90N111371]); jfi90N111371 := jfi90N111371 + 1;
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90equals9019090hT9090cString(jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)), l90field.a[0])) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90path := l90field.a[1];
            l90value := jif90N111517();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90target90j1), l90path, l90value);
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90copyGridFields9039090pOOAT290rZ;
(*jparams GDInstructionOperands__m_collectScene_2__pTO_rV String,ArrayList*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90collectScene9029090pTO90rV*(l90name: Object; l90list: Object);
  VAR
    l90picked90j1: Object;
BEGIN
        jm90clear9009090h9090cArrayList(l90list);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90containsKey9019090hT9090cHashMap(jgetf90releasedGroups9090cGDInstructionState(this.f90state), l90name) THEN
            l90picked90j1 := jm90get9019090hT9090cHashMap(jgetf90releasedGroups9090cGDInstructionState(this.f90state), l90name);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90picked90j1)) THEN
                jm90add9019090hO9090cArrayList(l90list, l90picked90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, this.f90scene, l90name, l90list);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isEmpty9009090h9090cArrayList(l90list) THEN
            jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, this.f90game, l90name, l90list);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90collectScene9029090pTO90rV;
(*jparams GDInstructionOperands__m_owner_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90owner9019090pT90rO*(l90path: Object): Object;
  VAR
    l90dot: INTEGER;
    l90bracket: INTEGER;
    l90end: INTEGER;
    l90root: Object;
  PROCEDURE ^ jif90N112438(): INTEGER;
  PROCEDURE ^ jif90N112458(): INTEGER;
  PROCEDURE ^ jif90N112561(): Object;
  PROCEDURE jif90N112438(): INTEGER;
  BEGIN
    IF (l90bracket < 0) THEN RETURN l90dot ELSE RETURN jif90N112458() END;
  END jif90N112438;
  PROCEDURE jif90N112458(): INTEGER;
  BEGIN
    IF (l90dot < 0) THEN RETURN l90bracket ELSE RETURN Math9090s90min9029090hII(l90dot, l90bracket) END;
  END jif90N112458;
  PROCEDURE jif90N112561(): Object;
  BEGIN
    IF (l90end < 0) THEN RETURN l90path ELSE RETURN jm90substring9029090hII9090cString(l90path, 0, l90end) END;
  END jif90N112561;
BEGIN
        l90dot := jm90indexOf9019090hC9090cString(l90path, 46);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90bracket := jm90indexOf9019090hC9090cString(l90path, 91);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90end := jif90N112438();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90root := jif90N112561();
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90root)) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, l90root)) THEN
            RETURN this.f90game;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.f90scene;
    RETURN NIL;
END m90owner9019090pT90rO;
(*jparams GDInstructionOperands__s_unquote_1__pT String*)
PROCEDURE GDInstructionOperands9090s90unquote9019090pT*(l90value90j1: Object): Object;
  VAR
    l90literal: Object;
    l90text: Object;
    l90ch: INTEGER;
    l90escaped: INTEGER;
    l90i: INTEGER;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (((jm90length9009090h9090cString(l90value90j1) >= 2) & jm90startsWith9019090hT9090cString(l90value90j1, jr90strx('\"'))) & jm90endsWith9019090hT9090cString(l90value90j1, jr90strx('\"'))) THEN
            l90literal := jm90substring9029090hII9090cString(l90value90j1, 1, (jm90length9009090h9090cString(l90value90j1) - 1));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90indexOf9019090hC9090cString(l90literal, 92) < 0) THEN
                RETURN l90literal;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90text := StringBuilder9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90i := 0;
            WHILE (l90i < jm90length9009090h9090cString(l90literal)) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90ch := jm90charAt9019090hI9090cString(l90literal, l90i);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF ((l90ch = 92) & ((l90i + 1) < jm90length9009090h9090cString(l90literal))) THEN
                    l90escaped := jm90charAt9019090hI9090cString(l90literal, jr90preincI(l90i));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF ((l90escaped # 92) & (l90escaped # 34)) THEN
                        jm90append9019090hC9090cStringBuilder(l90text, 92);
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    jm90append9019090hC9090cStringBuilder(l90text, l90escaped);
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSE
                    jm90append9019090hC9090cStringBuilder(l90text, l90ch);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90toString9009090h9090cStringBuilder(l90text);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90value90j1;
    RETURN NIL;
END GDInstructionOperands9090s90unquote9019090pT;
(*jparams GDInstructionOperands__s_compare_3__pDTD _,String,_*)
PROCEDURE GDInstructionOperands9090s90compare9039090pDTD*(l90left: LONGREAL; l90op: Object; l90right: LONGREAL): BOOLEAN;
  VAR
    jsw90N113613: Object;
    jswcont90N113613: BOOLEAN;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        jswcont90N113613 := FALSE;
        jsw90N113613 := l90op;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N113613 = jr90str("=")) OR (jsw90N113613 = jr90str("==")) THEN
                RETURN (l90left = l90right);
            ELSIF (jsw90N113613 = jr90str("!=")) OR (jsw90N113613 = jr90str("<>")) THEN
                RETURN (l90left # l90right);
            ELSIF (jsw90N113613 = jr90str("<")) THEN
                RETURN (l90left < l90right);
            ELSIF (jsw90N113613 = jr90str("<=")) THEN
                RETURN (l90left <= l90right);
            ELSIF (jsw90N113613 = jr90str(">")) THEN
                RETURN (l90left > l90right);
            ELSIF (jsw90N113613 = jr90str(">=")) THEN
                RETURN (l90left >= l90right);
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Comparison "), l90op)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
    RETURN FALSE;
END GDInstructionOperands9090s90compare9039090pDTD;
(*jparams GDInstructionOperands__m_expressionProperty_2__pOT_rD GDObject,String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90expressionProperty9029090pOT90rD*(l90anyType: Object; l90name: Object): LONGREAL;
BEGIN
        RETURN GDInstructionOperands9090s90property9029090hOT(l90anyType, l90name);
    RETURN 0.0D0;
END m90expressionProperty9029090pOT90rD;
(*jparams GDInstructionOperands__s_halfExtent_2__pOZ GDObject,_*)
PROCEDURE GDInstructionOperands9090s90halfExtent9029090pOZ*(l90anyType: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90width: LONGREAL;
    l90height: LONGREAL;
    l90angle: INTEGER;
    l90radians: LONGREAL;
  PROCEDURE ^ jif90N114203(): LONGREAL;
  PROCEDURE ^ jif90N114277(): LONGREAL;
  PROCEDURE jif90N114203(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90width9090cGDObject(l90anyType) ELSE RETURN jgetf90height9090cGDObject(l90anyType) END;
  END jif90N114203;
  PROCEDURE jif90N114277(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90height9090cGDObject(l90anyType) ELSE RETURN jgetf90width9090cGDObject(l90anyType) END;
  END jif90N114277;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90width := jr90d(jif90N114203());
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90height := jr90d(jif90N114277());
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90angle := jr90irem(jm90Angle9009090h9090cGDObject(l90anyType), 180);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90angle = 0) THEN
            RETURN (l90width * 0.5D0);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (Math9090s90abs9019090hI(l90angle) = 90) THEN
            RETURN (l90height * 0.5D0);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90radians := Math9090s90toRadians9019090hI(l90angle);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN ((((Math9090s90abs9019090hD(Math9090s90cos9019090hD(l90radians)) * l90width) + (Math9090s90abs9019090hD(Math9090s90sin9019090hD(l90radians)) * l90height))) * 0.5D0);
    RETURN 0.0D0;
END GDInstructionOperands9090s90halfExtent9029090pOZ;
(*jparams GDInstructionOperands__s_edgeCoordinate_2__pOT GDGameLayer,String*)
PROCEDURE GDInstructionOperands9090s90edgeCoordinate9029090pOT*(l90layer: Object; l90side: Object): LONGREAL;
  VAR
    l90horizontal: BOOLEAN;
  PROCEDURE jif90N1149913(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90spriteOriginX9009090h9090cGDGameLayer(l90layer) ELSE RETURN jm90spriteOriginY9009090h9090cGDGameLayer(l90layer) END;
  END jif90N1149913;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90horizontal := (jm90equals9019090hT9090cString(jr90str("BoundingBoxLeft"), l90side) OR jm90equals9019090hT9090cString(jr90str("BoundingBoxRight"), l90side));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90layer), l90side) - jr90d((jif90N1149913())));
    RETURN 0.0D0;
END GDInstructionOperands9090s90edgeCoordinate9029090pOT;
(*jparams GDInstructionOperands__s_movingCenter_2__pOZ GDGameLayer,_*)
PROCEDURE GDInstructionOperands9090s90movingCenter9029090pOZ*(l90layer: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90origin: INTEGER;
  PROCEDURE ^ jif90N115055(): INTEGER;
  PROCEDURE ^ jif90N115172(): Object;
  PROCEDURE ^ jif90N115208(): LONGREAL;
  PROCEDURE jif90N115055(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90spriteOriginX9009090h9090cGDGameLayer(l90layer) ELSE RETURN jm90spriteOriginY9009090h9090cGDGameLayer(l90layer) END;
  END jif90N115055;
  PROCEDURE jif90N115172(): Object;
  BEGIN
    IF l90horizontal THEN RETURN jr90str("BoundingBoxCenterX") ELSE RETURN jr90str("BoundingBoxCenterY") END;
  END jif90N115172;
  PROCEDURE jif90N115208(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN (jr90d(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) + (jr90d(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) * 0.5D0)) ELSE RETURN (jr90d(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) + (jr90d(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) * 0.5D0)) END;
  END jif90N115208;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90origin := jif90N115055();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90origin = 0) THEN
            RETURN GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90layer), jif90N115172());
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN ((jif90N115208()) - jr90d(l90origin));
    RETURN 0.0D0;
END GDInstructionOperands9090s90movingCenter9029090pOZ;
(*jparams GDInstructionOperands__s_distanceToClosestEdge_2__pOO GDGameLayer,GDGameLayer*)
PROCEDURE GDInstructionOperands9090s90distanceToClosestEdge9029090pOO*(l90center: Object; l90moving: Object): LONGREAL;
  VAR
    l90x: LONGREAL;
    l90y: LONGREAL;
    l90left: LONGREAL;
    l90right: LONGREAL;
    l90top: LONGREAL;
    l90bottom: LONGREAL;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90x := GDInstructionOperands9090s90movingCenter9029090hOZ(l90moving, TRUE);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90y := GDInstructionOperands9090s90movingCenter9029090hOZ(l90moving, FALSE);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90left := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxLeft"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90right := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxRight"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90top := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxTop"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90bottom := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxBottom"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((((l90x >= l90left) & (l90x <= l90right)) & (l90y >= l90top)) & (l90y <= l90bottom)) THEN
            RETURN Math9090s90min9029090hDD(Math9090s90min9029090hDD((l90x - l90left), (l90right - l90x)), Math9090s90min9029090hDD((l90y - l90top), (l90bottom - l90y)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90hypot9029090hDD((l90x - Math9090s90max9029090hDD(l90left, Math9090s90min9029090hDD(l90right, l90x))), (l90y - Math9090s90max9029090hDD(l90top, Math9090s90min9029090hDD(l90bottom, l90y))));
    RETURN 0.0D0;
END GDInstructionOperands9090s90distanceToClosestEdge9029090pOO;
(*jparams GDInstructionOperands__m_rectangleObjects_1__pT_rV String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90rectangleObjects9019090pT90rV*(l90name: Object);
BEGIN
        IF jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)) THEN
            jm90clear9009090h9090cArrayList(this.f90other);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cArrayList(this.f90other, jcast90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDInstructionOperands9090u90collect9029090hTO(this.jself, l90name, this.f90other);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90rectangleObjects9019090pT90rV;
(*jparams GDInstructionOperands__s_property_2__pOT GDObject,String*)
PROCEDURE GDInstructionOperands9090s90property9029090pOT*(l90anyType: Object; l90name: Object): LONGREAL;
  VAR
    jsw90N116550: Object;
    jswcont90N116550: BOOLEAN;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        jswcont90N116550 := FALSE;
        jsw90N116550 := l90name;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N116550 = jr90str("Opacity")) THEN
                RETURN jr90d(jgetf90opacity9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("CurrentTime")) THEN
                RETURN jm90time9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("Duration")) THEN
                RETURN jm90duration9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("Volume")) THEN
                RETURN jm90volume9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("PlaybackSpeed")) THEN
                RETURN 1.0D0;
            ELSIF (jsw90N116550 = jr90str("Width")) THEN
                RETURN jr90d(jgetf90width9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("Height")) THEN
                RETURN jr90d(jgetf90height9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("X")) THEN
                RETURN jr90d(jm90X9009090h9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("Y")) THEN
                RETURN jr90d(jm90Y9009090h9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("BoundingBoxLeft")) THEN
                RETURN ((jr90d(jr90d(jm90X9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90width9090cGDObject(l90anyType))) * 0.5D0)) - GDInstructionOperands9090s90halfExtent9029090hOZ(l90anyType, TRUE));
            ELSIF (jsw90N116550 = jr90str("BoundingBoxTop")) THEN
                RETURN ((jr90d(jr90d(jm90Y9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90height9090cGDObject(l90anyType))) * 0.5D0)) - GDInstructionOperands9090s90halfExtent9029090hOZ(l90anyType, FALSE));
            ELSIF (jsw90N116550 = jr90str("CenterX")) OR (jsw90N116550 = jr90str("BoundingBoxCenterX")) THEN
                RETURN (jr90d(jr90d(jm90X9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90width9090cGDObject(l90anyType))) * ((0.5D0 - jgetf90maskAnchorX9090cGDObject(l90anyType)))));
            ELSIF (jsw90N116550 = jr90str("CenterY")) OR (jsw90N116550 = jr90str("BoundingBoxCenterY")) THEN
                RETURN (jr90d(jr90d(jm90Y9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90height9090cGDObject(l90anyType))) * ((0.5D0 - jgetf90maskAnchorY9090cGDObject(l90anyType)))));
            ELSIF (jsw90N116550 = jr90str("BoundingBoxRight")) THEN
                RETURN ((jr90d(jr90d(jm90X9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90width9090cGDObject(l90anyType))) * 0.5D0)) + GDInstructionOperands9090s90halfExtent9029090hOZ(l90anyType, TRUE));
            ELSIF (jsw90N116550 = jr90str("BoundingBoxBottom")) THEN
                RETURN ((jr90d(jr90d(jm90Y9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90height9090cGDObject(l90anyType))) * 0.5D0)) + GDInstructionOperands9090s90halfExtent9029090hOZ(l90anyType, FALSE));
            ELSIF (jsw90N116550 = jr90str("Animation")) THEN
                RETURN jr90d(jgetf90animation9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("AnimationSpeedScale")) THEN
                RETURN jr90d(jgetf90timeScale9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("SpineObject::Animation")) OR (jsw90N116550 = jr90str("SpineObject::SpineObject::Animation")) THEN
                RETURN jr90d(jgetf90animationMixingDuration9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("ZOrder")) THEN
                RETURN jr90d((jgetf90zOrder9090cGDObject(l90anyType) - jgetf90placementDepthBase9090cGDObject(l90anyType)));
            ELSIF (jsw90N116550 = jr90str("Direction")) THEN
                RETURN jr90d(jm90directionOrAngle9009090h9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("ScaleX")) THEN
                RETURN jr90d(jgetf90scaleX9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("ScaleY")) THEN
                RETURN jr90d(jgetf90scaleY9090cGDObject(l90anyType));
            ELSIF (jsw90N116550 = jr90str("Angle")) THEN
                RETURN jr90d(jm90Angle9009090h9090cGDObject(l90anyType));
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Object property "), l90name)));
                IF jr90exc # NIL THEN RETURN 0.0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            EXIT;
        END;
    RETURN 0.0D0;
END GDInstructionOperands9090s90property9029090pOT;
(*jparams GDInstructionOperands__s_operator_2__pTT String,String*)
PROCEDURE GDInstructionOperands9090s90operator9029090pTT*(l90expression: Object; l90operators: Object): INTEGER;
  VAR
    l90depth: INTEGER;
    l90last: INTEGER;
    l90quoted: BOOLEAN;
    l90ch: INTEGER;
    l90previous: INTEGER;
    l90i: INTEGER;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        l90depth := 0;
        l90last := (-1);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90quoted := FALSE;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90length9009090h9090cString(l90expression))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            LOOP
            l90ch := jm90charAt9019090hI9090cString(l90expression, l90i);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (l90quoted & (l90ch = 92)) THEN
                l90i := l90i + 1;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (l90ch = 34) THEN
                l90quoted := (~l90quoted);
                IF jr90exc # NIL THEN RETURN 0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF l90quoted THEN
                EXIT;
            END;
            IF ((l90ch = 40) OR (l90ch = 91)) THEN
                l90depth := l90depth + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((l90ch = 41) OR (l90ch = 93)) THEN
                l90depth := l90depth - 1;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (l90depth < 0) THEN
                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unbalanced expression "), l90expression)));
                IF jr90exc # NIL THEN RETURN 0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((l90depth = 0) & (jm90indexOf9019090hC9090cString(l90operators, l90ch) >= 0)) THEN
                l90previous := (l90i - 1);
                IF jr90exc # NIL THEN RETURN 0 END;
                WHILE ((l90previous >= 0) & Character9090s90isWhitespace9019090hC(jm90charAt9019090hI9090cString(l90expression, l90previous))) DO
                    IF jr90exc # NIL THEN RETURN 0 END;
                    l90previous := l90previous - 1;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
                IF ((l90previous < 0) OR (jm90indexOf9019090hC9090cString(jr90str("+-*/("), jm90charAt9019090hI9090cString(l90expression, l90previous)) >= 0)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
                IF ((((l90previous > 0) & (jm90indexOf9019090hC9090cString(jr90str("eE"), jm90charAt9019090hI9090cString(l90expression, l90previous)) >= 0)) & Character9090s90isDigit9019090hC(jm90charAt9019090hI9090cString(l90expression, (l90previous - 1)))) & (((l90ch = 43) OR (l90ch = 45)))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
                l90last := l90i;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        IF ((l90depth # 0) OR l90quoted) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unbalanced expression "), l90expression)));
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90last;
    RETURN 0;
END GDInstructionOperands9090s90operator9029090pTT;
(*jparams GDInstructionOperands__s_term_1__pT String*)
PROCEDURE GDInstructionOperands9090s90term9019090pT*(l90value90j1: Object): Object;
  VAR
    l90term: Object;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90term := jm90trim9009090h9090cString(l90value90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90term, jr90str("this.gdUtil.")) THEN
            RETURN jm90substring9019090hI9090cString(l90term, jm90length9009090h9090cString(jr90str("this.gdUtil.")));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90term, jr90str("gdUtil.")) THEN
            RETURN jm90substring9019090hI9090cString(l90term, jm90length9009090h9090cString(jr90str("gdUtil.")));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90term;
    RETURN NIL;
END GDInstructionOperands9090s90term9019090pT;
(*jparams GDInstructionOperands__s_path_1__pT String*)
PROCEDURE GDInstructionOperands9090s90path9019090pT*(l90value90j1: Object): Object;
  VAR
    l90name: Object;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90name := jm90trim9009090h9090cString(l90value90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90name, jr90str("this.globals.")) THEN
            RETURN jm90substring9019090hI9090cString(l90name, jm90length9009090h9090cString(jr90str("this.globals.")));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90name, jr90str("this.gameGlobals.")) THEN
            RETURN jm90substring9019090hI9090cString(l90name, jm90length9009090h9090cString(jr90str("this.gameGlobals.")));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90name, jr90str("globals.")) THEN
            RETURN jm90substring9019090hI9090cString(l90name, jm90length9009090h9090cString(jr90str("globals.")));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90name, jr90str("gameGlobals.")) THEN
            RETURN jm90substring9019090hI9090cString(l90name, jm90length9009090h9090cString(jr90str("gameGlobals.")));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90name, jr90str("this.")) THEN
            RETURN jm90substring9019090hI9090cString(l90name, jm90length9009090h9090cString(jr90str("this.")));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90name;
    RETURN NIL;
END GDInstructionOperands9090s90path9019090pT;
(*jparams GDInstructionOperands__m_scope_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90scope9019090pT90rO*(l90expression: Object): Object;
BEGIN
        IF (jm90startsWith9019090hT9090cString(l90expression, jr90str("this.gameGlobals.")) OR jm90startsWith9019090hT9090cString(l90expression, jr90str("gameGlobals."))) THEN
            RETURN this.f90game;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90startsWith9019090hT9090cString(l90expression, jr90str("this.")) OR jm90startsWith9019090hT9090cString(l90expression, jr90str("globals."))) THEN
            RETURN this.f90scene;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDInstructionOperands9090u90owner9019090hT(this.jself, l90expression);
    RETURN NIL;
END m90scope9019090pT90rO;
(*jparams GDInstructionOperands__s_stringValue_1__pO Object*)
PROCEDURE GDInstructionOperands9090s90stringValue9019090pO*(l90value: Object): Object;
  VAR
    l90number: Object;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90Number(l90value) THEN
            l90number := jcast90Number(l90value);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90doubleValue9009090h9090cNumber(l90number) = jr90d(jr90d(jm90longValue9009090h9090cNumber(l90number)))) THEN
                RETURN Long9090s90toString9019090hJ(jm90longValue9009090h9090cNumber(l90number));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN String9090s90valueOf9019090hO(l90value);
    RETURN NIL;
END GDInstructionOperands9090s90stringValue9019090pO;
(*jparams GDInstructionOperands__m_variableText_2__pOT_rT Object,String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90variableText9029090pOT90rT*(l90owner: Object; l90path: Object): Object;
  VAR
    l90open: INTEGER;
    l90base: Object;
    l90array: Object;
    l90index: INTEGER;
BEGIN
        l90open := jm90indexOf9019090hC9090cString(l90path, 91);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (((l90open > 0) & jm90endsWith9019090hT9090cString(l90path, jr90str("]"))) & (~jm90contains9019090hT9090cString(l90path, jr90str("][")))) THEN
            l90base := jm90substring9029090hII9090cString(l90path, 0, l90open);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90base) THEN
                l90array := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90base);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90isArray9009090h(jr90classOf(l90array)) THEN
                    l90index := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90path, (l90open + 1), (jm90length9009090h9090cString(l90path) - 1))));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF ((l90index < 0) OR (l90index >= Array9090s90getLength9019090hO(l90array))) THEN
                        RETURN jr90str("");
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN GDInstructionOperands9090s90stringValue9019090hU(Array9090s90get9029090hOI(l90array, l90index));
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90path)) THEN
            RETURN jr90str("");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDInstructionOperands9090s90stringValue9019090hO(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90path));
    RETURN NIL;
END m90variableText9029090pOT90rT;
PROCEDURE GDInstructionOperands9090s90channel9049090pDDDI*(l90hue: LONGREAL; l90saturation: LONGREAL; l90lightness: LONGREAL; l90offset: INTEGER): INTEGER;
  VAR
    l90k: LONGREAL;
    l90amplitude: LONGREAL;
    l90factor: LONGREAL;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        l90k := jr90drem(((jr90d(jr90d(l90offset)) + (l90hue / jr90d(30.0D0)))), 12.0D0);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90amplitude := (l90saturation * Math9090s90min9029090hDD(l90lightness, (jr90d(1.0D0) - l90lightness)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90factor := Math9090s90max9029090hID((-1), Math9090s90min9029090hID(1, Math9090s90min9029090hDD((l90k - jr90d(3.0D0)), (jr90d(9.0D0) - l90k))));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90l2i(Math9090s90round9019090hD((jr90d(255.0D0) * ((l90lightness - (l90amplitude * l90factor))))));
    RETURN 0;
END GDInstructionOperands9090s90channel9049090pDDDI;
(*jparams GDInstructionOperands__m_rgbMean_1__pT_rT String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90rgbMean9019090pT90rT*(l90arguments90j1: Object): Object;
  VAR
    l90last: INTEGER;
    l90first: INTEGER;
    l90low: INTEGER;
    l90high: INTEGER;
    l90ratio: LONGREAL;
    l90color: Object;
    l90a: INTEGER;
    l90b: INTEGER;
    l90shift: INTEGER;
BEGIN
        l90last := GDInstructionOperands9090s90operator9029090hTT(l90arguments90j1, jr90str(","));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90first := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arguments90j1, 0, l90last), jr90str(","));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90low := GDRichText9090s90rgb9019090hO(GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90arguments90j1, 0, l90first)));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90high := GDRichText9090s90rgb9019090hO(GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90arguments90j1, (l90first + 1), l90last)));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90ratio := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arguments90j1, (l90last + 1)));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90color := StringBuilder9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90shift := 16;
        WHILE (l90shift >= 0) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90shift < 16) THEN
                jm90append9019090hC9090cStringBuilder(l90color, 59);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90a := jr90bandI((jr90iushr(l90low, l90shift)), 255);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90b := jr90bandI((jr90iushr(l90high, l90shift)), 255);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hI9090cStringBuilder(l90color, Math9090s90max9029090hII(0, Math9090s90min9029090hII(255, jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90a)) + (l90ratio * jr90d(jr90d(((l90b - l90a)))))))))));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90shift := (l90shift - 8);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringBuilder(l90color);
    RETURN NIL;
END m90rgbMean9019090pT90rT;
(*jparams GDInstructionOperands__m_hslToRgb_1__pT_rT String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90hslToRgb9019090pT90rT*(l90arguments90j1: Object): Object;
  VAR
    l90last: INTEGER;
    l90first: INTEGER;
    l90hue: LONGREAL;
    l90saturation: LONGREAL;
    l90lightness: LONGREAL;
BEGIN
        l90last := GDInstructionOperands9090s90operator9029090hTT(l90arguments90j1, jr90str(","));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90last <= 0) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Expected HSL components")));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90first := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arguments90j1, 0, l90last), jr90str(","));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((l90first <= 0) OR (GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arguments90j1, 0, l90first), jr90str(",")) >= 0)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Expected three HSL components")));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90hue := jr90drem(((jr90drem(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arguments90j1, 0, l90first)), 360.0D0) + jr90d(360.0D0))), 360.0D0);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90saturation := (Math9090s90max9029090hID(0, Math9090s90min9029090hID(100, GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arguments90j1, (l90first + 1), l90last)))) / jr90d(100));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90lightness := (Math9090s90max9029090hID(0, Math9090s90min9029090hID(100, GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arguments90j1, (l90last + 1))))) / jr90d(100));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jr90concat(jr90concat(jr90concat(jr90concat(jr90strI(GDInstructionOperands9090s90channel9049090hDDDI(l90hue, l90saturation, l90lightness, 0)), jr90str(";")), jr90strI(GDInstructionOperands9090s90channel9049090hDDDI(l90hue, l90saturation, l90lightness, 8))), jr90str(";")), jr90strI(GDInstructionOperands9090s90channel9049090hDDDI(l90hue, l90saturation, l90lightness, 4)));
    RETURN NIL;
END m90hslToRgb9019090pT90rT;
(*jparams GDInstructionOperands__m_cameraLayer_1__pT_rT String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90cameraLayer9019090pT90rT*(l90arguments90j1: Object): Object;
  VAR
    l90comma: INTEGER;
  PROCEDURE jif90N1237399(): Object;
  BEGIN
    IF (l90comma < 0) THEN RETURN l90arguments90j1 ELSE RETURN jm90substring9029090hII9090cString(l90arguments90j1, 0, l90comma) END;
  END jif90N1237399;
BEGIN
        l90comma := GDInstructionOperands9090s90operator9029090hTT(l90arguments90j1, jr90str(","));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDInstructionOperands9090u90text9019090hT(this.jself, jif90N1237399());
    RETURN NIL;
END m90cameraLayer9019090pT90rT;
(*jparams GDInstructionOperands__m_structurePath_1__pT_rT String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90structurePath9019090pT90rT*(l90raw: Object): Object;
  VAR
    l90path: Object;
    l90result: Object;
    l90start: INTEGER;
    l90open: INTEGER;
    l90end: INTEGER;
    l90identifier: Object;
    l90base: Object;
    l90arrayOwner: Object;
BEGIN
        l90path := GDInstructionOperands9090s90path9019090hT(l90raw);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90result := StringBuilder9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90start := 0;
        l90open := jm90indexOf9019090hC9090cString(l90path, 91);
        IF jr90exc # NIL THEN RETURN NIL END;
        WHILE (l90open >= 0) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            l90end := jm90indexOf9029090hCI9090cString(l90path, 93, l90open);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90end = (-1)) THEN
                RETURN l90path;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90identifier := jm90substring9029090hII9090cString(l90path, (l90open + 1), l90end);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90base := jm90substring9029090hII9090cString(l90path, 0, l90open);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90arrayOwner := GDInstructionOperands9090u90owner9019090hT(this.jself, l90base);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (((l90start = 0) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90arrayOwner, l90base)) & jm90isArray9009090h(jr90classOf(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90arrayOwner, l90base)))) THEN
                jm90append9019090hI9090cStringBuilder(jm90append9019090hC9090cStringBuilder(jm90append9019090hT9090cStringBuilder(l90result, l90base), 46), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90identifier)));
                IF jr90exc # NIL THEN RETURN NIL END;
            ELSIF ((jm90indexOf9019090hC9090cString(l90identifier, 46) > 0) & (~jm90startsWith9019090hT9090cString(l90identifier, jr90strx('\"')))) THEN
                jm90append9019090hO9090cStringBuilder(jm90append9019090hC9090cStringBuilder(jm90append9039090hTII9090cStringBuilder(l90result, l90path, l90start, l90open), 46), GDInstructionOperands9090u90text9019090hT(this.jself, l90identifier));
                IF jr90exc # NIL THEN RETURN NIL END;
            ELSIF jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90identifier) THEN
                jm90append9019090hO9090cStringBuilder(jm90append9019090hC9090cStringBuilder(jm90append9039090hTII9090cStringBuilder(l90result, l90path, l90start, l90open), 46), jm90get9019090hT9090cHashMap(this.f90arguments, l90identifier));
                IF jr90exc # NIL THEN RETURN NIL END;
            ELSIF (jm90startsWith9019090hT9090cString(l90identifier, jr90strx('\"')) OR jm90endsWith9019090hT9090cString(l90identifier, jr90str(")"))) THEN
                jm90append9019090hO9090cStringBuilder(jm90append9019090hC9090cStringBuilder(jm90append9039090hTII9090cStringBuilder(l90result, l90path, l90start, l90open), 46), GDInstructionOperands9090u90text9019090hT(this.jself, l90identifier));
                IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jm90append9019090hT9090cStringBuilder(jm90append9019090hC9090cStringBuilder(jm90append9039090hTII9090cStringBuilder(l90result, l90path, l90start, l90open), 46), l90identifier);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90start := (l90end + 1);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90open := jm90indexOf9029090hCI9090cString(l90path, 91, l90start);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringBuilder(jm90append9019090hT9090cStringBuilder(l90result, jm90substring9019090hI9090cString(l90path, l90start)));
    RETURN NIL;
END m90structurePath9019090pT90rT;
(*jparams GDInstructionOperands__m_objectText_2__pTT_rT String,String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90objectText9029090pTT90rT*(l90name: Object; l90field90j1: Object): Object;
  VAR
    l90owner90j1: Object;
  PROCEDURE jif90N125506(): Object;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner90j1, l90field90j1) THEN RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, l90owner90j1, l90field90j1) ELSE RETURN jr90str("") END;
  END jif90N125506;
BEGIN
        GDInstructionOperands9090u90collect9029090hTO(this.jself, l90name, this.f90other);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
            RETURN jr90str("");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90owner90j1 := jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jif90N125506();
    RETURN NIL;
END m90objectText9029090pTT90rT;
(*jparams GDInstructionOperands__m_choose_1__pT_rT String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90choose9019090pT90rT*(l90argument: Object): Object;
  VAR
    l90choices: JObjArray;
BEGIN
        l90choices := jr90toObjArray(DesktopStringSupport9090s90split9039090hTTI(GDInstructionOperands9090u90text9019090hT(this.jself, l90argument), jr90str(","), (-1)));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90choices.a[jm90Random9019090hI9090cGDUtil(this.f90util, (jr90alen(l90choices) - 1))];
    RETURN NIL;
END m90choose9019090pT90rT;
(*jparams GDInstructionOperands__s_parseChoice_1__pT String*)
PROCEDURE GDInstructionOperands9090s90parseChoice9019090pT*(l90raw: Object): LONGREAL;
  VAR
    l90value90j1: Object;
    l90index: INTEGER;
    l90start: INTEGER;
    l90digits: INTEGER;
    l90exp: INTEGER;
    l90after: INTEGER;
  PROCEDURE jif90N1259952(): INTEGER;
  BEGIN
    IF (jm90startsWith9019090hT9090cString(l90value90j1, jr90str("+")) OR jm90startsWith9019090hT9090cString(l90value90j1, jr90str("-"))) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N1259952;
BEGIN
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90value90j1 := jm90trim9009090h9090cString(l90raw);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90index := jif90N1259952();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90start := l90index;
        WHILE (((l90index < jm90length9009090h9090cString(l90value90j1)) & (jm90charAt9019090hI9090cString(l90value90j1, l90index) >= 48)) & (jm90charAt9019090hI9090cString(l90value90j1, l90index) <= 57)) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90digits := (l90index - l90start);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90index < jm90length9009090h9090cString(l90value90j1)) & (jm90charAt9019090hI9090cString(l90value90j1, l90index) = 46)) THEN
            l90index := l90index + 1;
            WHILE (((l90index < jm90length9009090h9090cString(l90value90j1)) & (jm90charAt9019090hI9090cString(l90value90j1, l90index) >= 48)) & (jm90charAt9019090hI9090cString(l90value90j1, l90index) <= 57)) DO
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90index := l90index + 1;
                l90digits := l90digits + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90digits = 0) THEN
            RETURN Double9090sget90NaN();
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90index < jm90length9009090h9090cString(l90value90j1)) & (((jm90charAt9019090hI9090cString(l90value90j1, l90index) = 69) OR (jm90charAt9019090hI9090cString(l90value90j1, l90index) = 101)))) THEN
            l90exp := jr90postincI(l90index);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF ((l90index < jm90length9009090h9090cString(l90value90j1)) & (((jm90charAt9019090hI9090cString(l90value90j1, l90index) = 45) OR (jm90charAt9019090hI9090cString(l90value90j1, l90index) = 43)))) THEN
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90after := l90index;
            WHILE (((l90index < jm90length9009090h9090cString(l90value90j1)) & (jm90charAt9019090hI9090cString(l90value90j1, l90index) >= 48)) & (jm90charAt9019090hI9090cString(l90value90j1, l90index) <= 57)) DO
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (l90index = l90after) THEN
                l90index := l90exp;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Double9090s90parseDouble9019090hT(jm90substring9029090hII9090cString(l90value90j1, 0, l90index));
    RETURN 0.0D0;
END GDInstructionOperands9090s90parseChoice9019090pT;
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90digits9029090pJI90rT*(l90value90j2: LONGINT; l90size: INTEGER): Object;
  VAR
    l90text90j1: Object;
  PROCEDURE jif90N127275(): Object;
  BEGIN
    IF (jm90length9009090h9090cString(l90text90j1) < l90size) THEN RETURN jr90concat(jm90substring9029090hII9090cString(jr90str("000"), 0, (l90size - jm90length9009090h9090cString(l90text90j1))), l90text90j1) ELSE RETURN l90text90j1 END;
  END jif90N127275;
BEGIN
        l90text90j1 := Long9090s90toString9019090hJ(l90value90j2);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jif90N127275();
    RETURN NIL;
END m90digits9029090pJI90rT;
(*jparams GDInstructionOperands__m_text_1__pT_rT String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90text9019090pT90rT*(l90value90j1: Object): Object;
  VAR
    l90expression: Object;
    l90plus: INTEGER;
    l90objectName: Object;
    l90open: INTEGER;
    l90function: Object;
    l90arg: Object;
    l90operation: Object;
    l90box: Object;
    l90owner90j2: Object;
    l90shop: Object;
    l90globalTextPath: Object;
    l90comma: INTEGER;
    l90source90j1: Object;
    l90values: Object;
    l90end: INTEGER;
    l90split: INTEGER;
    l90original: Object;
    l90begin: INTEGER;
    l90length: INTEGER;
    l90layoutComma: INTEGER;
    l90seconds: LONGINT;
    l90partial: Object;
    l90millis: LONGINT;
    l90clock: Object;
    l90anyType: Object;
    l90animated: Object;
    l90name: Object;
    l90separator: INTEGER;
    l90data: Object;
    l90property: Object;
    l90arrayStart: INTEGER;
    l90bracket: INTEGER;
    l90close: INTEGER;
    l90index: INTEGER;
    l90field90j1: Object;
    l90childPath: Object;
    l90childOwner: Object;
    l90scope: Object;
    l90field90j2: INTEGER;
    jsw90N130450: Object;
    jswcont90N130450: BOOLEAN;
  PROCEDURE ^ jif90N1300199(): Object;
  PROCEDURE ^ jif90N1309984(): Object;
  PROCEDURE ^ jif90N1310997(): Object;
  PROCEDURE ^ jif90N1332099(): Object;
  PROCEDURE ^ jif90N133647(): Object;
  PROCEDURE ^ jif90N1346994(): Object;
  PROCEDURE ^ jif90N134886(): Object;
  PROCEDURE ^ jif90N135070(): Object;
  PROCEDURE ^ jif90N1359961(): Object;
  PROCEDURE ^ jif90N136478(): Object;
  PROCEDURE jif90N1300199(): Object;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".ItemIcon")) THEN RETURN jm90image9019090hO9090cGDShopDialog(l90shop, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)) ELSE RETURN jm90equipped9019090hO9090cGDShopDialog(l90shop, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)) END;
  END jif90N1300199;
  PROCEDURE jif90N1309984(): Object;
  BEGIN
    IF jm90contains9019090hT9090cString(l90arg, jr90str("[")) THEN RETURN GDInstructionOperands9090u90structurePath9019090hT(this.jself, l90arg) ELSE RETURN GDInstructionOperands9090s90path9019090hT(l90arg) END;
  END jif90N1309984;
  PROCEDURE jif90N1310997(): Object;
  BEGIN
    IF (jm90contains9019090hT9090cString(l90arg, jr90str("][")) OR jm90contains9019090hT9090cString(l90arg, jr90str("."))) THEN RETURN GDInstructionOperands9090u90structurePath9019090hT(this.jself, l90arg) ELSE RETURN GDInstructionOperands9090s90path9019090hT(l90arg) END;
  END jif90N1310997;
  PROCEDURE jif90N1332099(): Object;
  BEGIN
    IF (l90seconds < 3600) THEN RETURN l90partial ELSE RETURN jr90concat(jr90concat(GDInstructionOperands9090u90digits9029090hJI(this.jself, jr90ldiv(l90seconds, 3600), 2), jr90str(":")), l90partial) END;
  END jif90N1332099;
  PROCEDURE jif90N133647(): Object;
  BEGIN
    IF (l90millis < 3600000) THEN RETURN jm90substring9019090hI9090cString(l90clock, 3) ELSE RETURN l90clock END;
  END jif90N133647;
  PROCEDURE jif90N1346994(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN RETURN jr90str("") ELSE RETURN jgetf90name(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90other, 0))) END;
  END jif90N1346994;
  PROCEDURE jif90N134886(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN RETURN jr90str("") ELSE RETURN jm90Text9009090h9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90other, 0)) END;
  END jif90N134886;
  PROCEDURE jif90N135070(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN RETURN jr90str("") ELSE RETURN jm90Text9009090h9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other)) END;
  END jif90N135070;
  PROCEDURE jif90N1359961(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN RETURN jr90str("") ELSE RETURN jgetf90name(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90other, 0))) END;
  END jif90N1359961;
  PROCEDURE jif90N136478(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN RETURN jr90str("") ELSE RETURN jgetf90gdLayerName(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90other, 0))) END;
  END jif90N136478;
BEGIN
        l90expression := GDInstructionOperands9090s90term9019090hT(l90value90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90isEmpty9009090h9090cString(l90expression) OR jm90equals9019090hT9090cString(l90expression, jr90str("EMPTY_STRING"))) THEN
            RETURN jr90str("");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90plus := GDInstructionOperands9090s90operator9029090hTT(l90expression, jr90str("+"));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90plus > 0) THEN
            RETURN jr90concat(GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, 0, l90plus)), GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90expression, (l90plus + 1))));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90expression, jr90strx('\"')) THEN
            RETURN GDInstructionOperands9090s90unquote9019090hT(l90expression);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90endsWith9019090hT9090cString(l90expression, jr90str(".ClickedButtonId()")) THEN
            l90objectName := GDInstructionOperands9090s90path9019090hT(jm90substring9029090hII9090cString(l90expression, 0, jm90indexOf9019090hT9090cString(l90expression, jr90str(".ClickedButtonId()"))));
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jm90getOrDefault9029090hTT9090cHashMap(jgetf90titleClicks9090cGDInstructionState(this.f90state), l90objectName, jr90str(""));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90open := jm90indexOf9019090hC9090cString(l90expression, 40);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((l90open >= 0) & jm90endsWith9019090hT9090cString(l90expression, jr90str(")"))) THEN
            l90function := jm90substring9029090hII9090cString(l90expression, 0, l90open);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90arg := jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90expression, (l90open + 1), (jm90length9009090h9090cString(l90expression) - 1)));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90startsWith9019090hT9090cString(l90function, jr90str("DialogueTree::")) THEN
                l90operation := GDInstructionOperands9090s90term9019090hT(jm90substring9019090hI9090cString(l90function, jm90length9009090h9090cString(jr90str("DialogueTree::"))));
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90equals9019090hT9090cString(jr90str("Option"), l90operation) THEN
                    RETURN jm90option9019090hI9090cGDDialogueTree(jgetf90dialogue9090cGDInstructionState(this.f90state), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90equals9019090hT9090cString(jr90str("OptionsCount"), l90operation) THEN
                    RETURN Integer9090s90toString9019090hI(jm90optionCount9009090h9090cGDDialogueTree(jgetf90dialogue9090cGDInstructionState(this.f90state)));
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN jm90expression9029090hTT9090cGDDialogueTree(jgetf90dialogue9090cGDInstructionState(this.f90state), l90operation, GDInstructionOperands9090s90unquote9019090hT(l90arg));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (((jm90endsWith9019090hT9090cString(l90function, jr90str(".PickedChoice")) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".FocusedChoice"))) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".Speaker"))) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".Portrait"))) THEN
                GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, jm90indexOf9019090hC9090cString(l90function, 46)), this.f90other);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (~jm90isEmpty9009090h9090cArrayList(this.f90other)) THEN
                    l90box := jgetf90dialogueBox9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (l90box # GDDialogueBox9090sget90EMPTY()) THEN
                        IF jm90endsWith9019090hT9090cString(l90function, jr90str(".PickedChoice")) THEN
                            RETURN jm90picked9019090hJ9090cGDDialogueBox(l90box, jm90frameIndex9009090h9090cGDInstructionState(this.f90state));
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF jm90endsWith9019090hT9090cString(l90function, jr90str(".FocusedChoice")) THEN
                            RETURN jm90focusedChoice9009090h9090cGDDialogueBox(l90box);
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF jm90endsWith9019090hT9090cString(l90function, jr90str(".Speaker")) THEN
                            RETURN jm90speaker9009090h9090cGDDialogueBox(l90box);
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jm90portrait9009090h9090cGDDialogueBox(l90box);
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF ((jm90endsWith9019090hT9090cString(l90function, jr90str(".SelectedItem")) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".LockedItemChoice"))) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".FocusedItem"))) THEN
                GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, jm90indexOf9019090hC9090cString(l90function, 46)), this.f90other);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                    RETURN jr90str("");
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90owner90j2 := GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (jgetf90characterSelector9090cGDGameLayer(l90owner90j2) # GDCharacterSelector9090sget90EMPTY()) THEN
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".LockedItemChoice")) THEN
                        RETURN jm90lockedChoice9009090h9090cGDCharacterSelector(jgetf90characterSelector9090cGDGameLayer(l90owner90j2));
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".FocusedItem")) THEN
                        RETURN jm90focused9009090h9090cGDCharacterSelector(jgetf90characterSelector9090cGDGameLayer(l90owner90j2));
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN jm90selected9009090h9090cGDCharacterSelector(jgetf90characterSelector9090cGDGameLayer(l90owner90j2));
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90owner90j2), jr90str("SelectedItemId"));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF ((jm90endsWith9019090hT9090cString(l90function, jr90str(".ItemIcon")) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".EquippedItem"))) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".FailureReason"))) THEN
                GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, jm90indexOf9019090hC9090cString(l90function, 46)), this.f90other);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                    RETURN jr90str("");
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90shop := jgetf90shop9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90other, 0));
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90endsWith9019090hT9090cString(l90function, jr90str(".FailureReason")) THEN
                    RETURN jm90failure9009090h9090cGDShopDialog(l90shop);
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN jif90N1300199();
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90equals9019090hT9090cString(l90function, jr90str("SettingsDialog::ChoiceValue")) OR jm90equals9019090hT9090cString(l90function, jr90str("SettingsDialog::this.gdUtil.ChoiceValue"))) THEN
                RETURN jm90label9019090hO9090cValues(jgetf90dialogs9090cGDInstructionState(this.f90state), GDInstructionOperands9090u90text9019090hT(this.jself, l90arg));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90contains9019090hT9090cString(l90function, jr90str(".Swipe::")) & jm90endsWith9019090hT9090cString(l90function, jr90str("Average4Direction"))) THEN
                RETURN jm90average9019090hZ9090cSwipe(jgetf90objectSwipe9090cGDInstructionState(this.f90state), FALSE);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90contains9019090hT9090cString(l90function, jr90str(".Swipe::")) & jm90endsWith9019090hT9090cString(l90function, jr90str("Average8Direction"))) THEN
                RETURN jm90average9019090hZ9090cSwipe(jgetf90objectSwipe9090cGDInstructionState(this.f90state), TRUE);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            jswcont90N130450 := FALSE;
            jsw90N130450 := l90function;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N130450 = jr90str("")) THEN
                    RETURN GDInstructionOperands9090u90text9019090hT(this.jself, l90arg);
                ELSIF (jsw90N130450 = jr90str("FileSystem.DesktopPath")) OR (jsw90N130450 = jr90str("FileSystem::DesktopPath")) OR (jsw90N130450 = jr90str("FileSystem::this.gdUtil.DesktopPath")) THEN
                    RETURN jm90desktopPath9009090h9090cGDDirectories(GDDirectories9090s90getInstance9009090h());
                ELSIF (jsw90N130450 = jr90str("FileSystem.DocumentsPath")) OR (jsw90N130450 = jr90str("FileSystem::DocumentsPath")) OR (jsw90N130450 = jr90str("FileSystem::this.gdUtil.DocumentsPath")) THEN
                    RETURN jm90documentsPath9009090h9090cGDDirectories(GDDirectories9090s90getInstance9009090h());
                ELSIF (jsw90N130450 = jr90str("FileSystem.PathDelimiter")) OR (jsw90N130450 = jr90str("FileSystem::PathDelimiter")) OR (jsw90N130450 = jr90str("FileSystem::this.gdUtil.PathDelimiter")) THEN
                    RETURN String9090s90valueOf9019090hC(FileSystem9090s90PathDelimiter9009090h());
                ELSIF (jsw90N130450 = jr90str("LastPressedKey")) THEN
                    RETURN jm90lastPressedKey9009090h9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N130450 = jr90str("Toolbar::SelectedTool")) OR (jsw90N130450 = jr90str("Toolbar::this.gdUtil.SelectedTool")) THEN
                    RETURN jgetf90selectedTool9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N130450 = jr90str("NewLine")) THEN
                    RETURN jr90strx("\n");
                ELSIF (jsw90N130450 = jr90str("GetArgumentAsString")) THEN
                    RETURN GDInstructionOperands9090s90stringValue9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90arguments, GDInstructionOperands9090s90unquote9019090hT(l90arg), jr90str("")));
                ELSIF (jsw90N130450 = jr90str("VariableString")) THEN
                    RETURN GDInstructionOperands9090u90variableText9029090hOO(this.jself, GDInstructionOperands9090u90scope9019090hT(this.jself, l90arg), jif90N1309984());
                ELSIF (jsw90N130450 = jr90str("GlobalVariableString")) THEN
                    l90globalTextPath := jif90N1310997();
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90containsKey9019090hT9090cHashMap(jgetf90implicitStructureStrings9090cGDGlobals(this.f90game), l90globalTextPath) THEN
                        RETURN jm90get9019090hT9090cHashMap(jgetf90implicitStructureStrings9090cGDGlobals(this.f90game), l90globalTextPath);
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, this.f90game, l90globalTextPath);
                ELSIF (jsw90N130450 = jr90str("Choose::RandomString")) OR (jsw90N130450 = jr90str("Choose::this.gdUtil.RandomString")) THEN
                    RETURN GDInstructionOperands9090u90choose9019090hT(this.jself, l90arg);
                ELSIF (jsw90N130450 = jr90str("ArrayTools::Join")) OR (jsw90N130450 = jr90str("ArrayTools::this.gdUtil.Join")) THEN
                    l90comma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90source90j1 := jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90arg, 0, l90comma));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90values := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstructionOperands9090u90scope9019090hT(this.jself, l90source90j1), GDInstructionOperands9090s90path9019090hT(l90source90j1));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (~(jr90isArray(l90values))) THEN
                        RETURN jr90str("");
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN DesktopStringSupport9090s90join9029090hTAT(GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90comma + 1))), jr90toObjArray(l90values));
                ELSIF (jsw90N130450 = jr90str("SubStr")) THEN
                    l90end := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90split := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arg, 0, l90end), jr90str(","));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90original := GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90split));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90begin := Math9090s90min9029090hII(jm90length9009090h9090cString(l90original), Math9090s90max9029090hII(0, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, (l90split + 1), l90end)))));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90length := Math9090s90max9029090hII(0, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90end + 1)))));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN jm90substring9029090hII9090cString(l90original, l90begin, (l90begin + Math9090s90min9029090hII(l90length, (jm90length9009090h9090cString(l90original) - l90begin))));
                ELSIF (jsw90N130450 = jr90str("VoiceRecognition::RetrieveStatus")) OR (jsw90N130450 = jr90str("VoiceRecognition::this.gdUtil.RetrieveStatus")) THEN
                    RETURN jm90status9009090h9090cGDVoiceRecognition(jgetf90voiceRecognition9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N130450 = jr90str("VoiceRecognition::RetrieveError")) OR (jsw90N130450 = jr90str("VoiceRecognition::this.gdUtil.RetrieveError")) THEN
                    RETURN jm90error9009090h9090cGDVoiceRecognition(jgetf90voiceRecognition9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N130450 = jr90str("VoiceRecognition::RetrievetResultText")) OR (jsw90N130450 = jr90str("VoiceRecognition::this.gdUtil.RetrievetResultText")) THEN
                    RETURN jm90result9009090h9090cGDVoiceRecognition(jgetf90voiceRecognition9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N130450 = jr90str("Gamepads::this.gdUtil.GamepadType")) THEN
                    RETURN jm90gamepadType9019090hI9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N130450 = jr90str("Gamepads::this.gdUtil.LastButtonString")) THEN
                    l90layoutComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN jm90lastGamepadButton9029090hIO9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90layoutComma))), GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90layoutComma + 1))));
                ELSIF (jsw90N130450 = jr90str("CommonUtils::this.gdUtil.ToLocaleString")) THEN
                    RETURN jm90format9019090hD(NumberFormat9090s90getNumberInstance9009090h(), GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N130450 = jr90str("TimeFormatter::ClipTime")) OR (jsw90N130450 = jr90str("TimeFormatter::this.gdUtil.ClipTime")) THEN
                    IF TRUE THEN
                        l90seconds := Math9090s90max9029090hJU(jr90long(0), Math9090s90round9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90partial := jr90concat(jr90concat(GDInstructionOperands9090u90digits9029090hJI(this.jself, jr90lrem(jr90ldiv(l90seconds, 60), 60), 2), jr90str(":")), GDInstructionOperands9090u90digits9029090hJI(this.jself, jr90lrem(l90seconds, 60), 2));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jif90N1332099();
                    END;
                ELSIF (jsw90N130450 = jr90str("TimeFormatter::this.gdUtil.SecondsToHHMMSS000")) THEN
                    l90millis := Math9090s90floorMod9029090hJJ(jr90d2l(((GDInstructionOperands9090u90number9019090hT(this.jself, l90arg) * jr90d(1000.0D0)))), jr90long(86400000));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90clock := jr90concat(jr90concat(jr90concat(jr90concat(jr90concat(jr90concat(GDInstructionOperands9090u90digits9029090hJI(this.jself, jr90ldiv(l90millis, 3600000), 2), jr90str(":")), GDInstructionOperands9090u90digits9029090hJI(this.jself, jr90lrem(jr90ldiv(l90millis, 60000), 60), 2)), jr90str(":")), GDInstructionOperands9090u90digits9029090hJI(this.jself, jr90lrem(jr90ldiv(l90millis, 1000), 60), 2)), jr90str(".")), GDInstructionOperands9090u90digits9029090hJI(this.jself, jr90lrem(l90millis, 1000), 3));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN jif90N133647();
                ELSIF (jsw90N130450 = jr90str("PlayerAuthentication::this.gdUtil.Username")) THEN
                    RETURN jr90str("");
                ELSIF (jsw90N130450 = jr90str("SwipeGesture::Layer")) OR (jsw90N130450 = jr90str("SwipeGesture::this.gdUtil.Layer")) THEN
                    RETURN jgetf90layer9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N130450 = jr90str("LargeNumberToString")) OR (jsw90N130450 = jr90str("ToString")) THEN
                    RETURN GDInstructionOperands9090s90stringValue9019090hO(Double9090s90valueOf9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N130450 = jr90str("PlayingCard::Color")) OR (jsw90N130450 = jr90str("PlayingCard::this.gdUtil.Color")) THEN
                    RETURN GDInstructionOperands9090s90cardColor9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N130450 = jr90str("ColorConversion::HslToRgb")) OR (jsw90N130450 = jr90str("ColorConversion::this.gdUtil.HslToRgb")) THEN
                    RETURN GDInstructionOperands9090u90hslToRgb9019090hT(this.jself, l90arg);
                ELSIF (jsw90N130450 = jr90str("ColorConversion::RgbMean")) OR (jsw90N130450 = jr90str("ColorConversion::this.gdUtil.RgbMean")) THEN
                    RETURN GDInstructionOperands9090u90rgbMean9019090hT(this.jself, l90arg);
                ELSE
                    IF (jm90endsWith9019090hT9090cString(l90function, jr90str(".VariableString")) & (this.f90selected < jm90size9009090h9090cArrayList(this.f90selection))) THEN
                        l90anyType := jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF jm90equals9019090hT9090cString(l90function, jr90concat(jgetf90name9090cGDObject(l90anyType), jr90str(".VariableString"))) THEN
                            RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, l90anyType, GDInstructionOperands9090s90path9019090hT(l90arg));
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".AnimationName")) THEN
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, (jm90length9009090h9090cString(l90function) - jm90length9009090h9090cString(jr90str(".AnimationName")))), this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                            RETURN jr90str("");
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90anyType := jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jm90getAnimationFromIndex9019090hI9090cGDObject(l90anyType, jgetf90animation9090cGDObject(l90anyType));
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".ObjectName")) THEN
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, (jm90length9009090h9090cString(l90function) - jm90length9009090h9090cString(jr90str(".ObjectName")))), this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jif90N1346994();
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".String")) THEN
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, (jm90length9009090h9090cString(l90function) - jm90length9009090h9090cString(jr90str(".String")))), this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jif90N134886();
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str("GDGameLayer.Text")) THEN
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, (jm90length9009090h9090cString(l90function) - jm90length9009090h9090cString(jr90str("GDGameLayer.Text")))), this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jif90N135070();
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".VariableString")) THEN
                        RETURN GDInstructionOperands9090u90objectText9029090hTT(this.jself, jm90substring9029090hII9090cString(l90function, 0, jm90indexOf9019090hC9090cString(l90function, 46)), l90arg);
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (jm90endsWith9019090hT9090cString(l90function, jr90str(".Animation::Name")) OR jm90endsWith9019090hT9090cString(l90function, jr90str(".Animation::this.gdUtil.Name"))) THEN
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, jm90indexOf9019090hC9090cString(l90function, 46)), this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                            RETURN jr90str("");
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90animated := jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jm90getAnimationFromIndex9019090hI9090cGDObject(l90animated, jgetf90animation9090cGDObject(l90animated));
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".AnimationName")) THEN
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, (jm90length9009090h9090cString(l90function) - jm90length9009090h9090cString(jr90str(".AnimationName")))), this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                            RETURN jr90str("");
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90anyType := jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jm90getAnimationFromIndex9019090hI9090cGDObject(l90anyType, jgetf90animation9090cGDObject(l90anyType));
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".ObjectName")) THEN
                        IF (~jm90isEmpty9009090h9090cString(jgetf90clickedObject9090cGDInstructionState(this.f90state))) THEN
                            RETURN jgetf90clickedObject9090cGDInstructionState(this.f90state);
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90function, 0, (jm90length9009090h9090cString(l90function) - 11)), this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jif90N1359961();
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF jm90endsWith9019090hT9090cString(l90function, jr90str(".Layer")) THEN
                        l90name := jm90substring9029090hII9090cString(l90function, 0, (jm90length9009090h9090cString(l90function) - 6));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)) THEN
                            RETURN jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer((jcast90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)))));
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF ((this.f90selected < jm90size9009090h9090cArrayList(this.f90selection)) & jm90equals9019090hU9090cString(l90name, jgetf90name(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected))))) THEN
                            RETURN jgetf90gdLayerName(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected)));
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, l90name, this.f90other);
                        IF jr90exc # NIL THEN RETURN NIL END;
                        RETURN jif90N136478();
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    RETURN GDInstructionOperands9090s90stringValue9019090hO(Double9090s90valueOf9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90expression)));
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                EXIT;
            END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90containsKey9019090hT9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90expression) THEN
            RETURN GDInstructionOperands9090s90stringValue9019090hO(jm90get9019090hT9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90expression));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90expression) THEN
            RETURN GDInstructionOperands9090s90stringValue9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, l90expression));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90name := GDInstructionOperands9090s90path9019090hT(l90expression);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90separator := jm90indexOf9019090hC9090cString(l90expression, 46);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((((l90separator > 0) & (~jm90startsWith9019090hT9090cString(l90expression, jr90str("this.")))) & (~jm90startsWith9019090hT9090cString(l90expression, jr90str("globals.")))) & (~jm90startsWith9019090hT9090cString(l90expression, jr90str("gameGlobals.")))) THEN
            GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90expression, 0, l90separator), this.f90other);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (~jm90isEmpty9009090h9090cArrayList(this.f90other)) THEN
                l90data := jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90property := jm90substring9019090hI9090cString(l90expression, (l90separator + 1));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90arrayStart := jm90indexOf9019090hC9090cString(l90property, 91);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (((l90arrayStart > 0) & jm90endsWith9019090hT9090cString(l90property, jr90str("]"))) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90data, jm90substring9029090hII9090cString(l90property, 0, l90arrayStart))) THEN
                    RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, l90data, l90property);
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90data, l90property) THEN
                    RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, l90data, l90property);
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90bracket := jm90indexOf9019090hC9090cString(l90name, 91);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (((l90bracket > 0) & jm90endsWith9019090hT9090cString(l90name, jr90str("]"))) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstructionOperands9090u90owner9019090hT(this.jself, l90name), jm90substring9029090hII9090cString(l90name, 0, l90bracket))) THEN
            RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, GDInstructionOperands9090u90owner9019090hT(this.jself, l90name), l90name);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90close := jm90indexOf9029090hTI9090cString(l90name, jr90str("]."), (l90bracket + 1));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((l90bracket > 0) & (l90close > l90bracket)) THEN
            l90index := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90name, (l90bracket + 1), l90close)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90field90j1 := jr90concat(jr90concat(jm90substring9029090hII9090cString(l90name, 0, (l90bracket + 1)), jr90strI(l90index)), jm90substring9019090hI9090cString(l90name, l90close));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90containsKey9019090hT9090cHashMap(jgetf90structureStrings9090cGDInstructionState(this.f90state), l90field90j1) THEN
                RETURN jm90get9019090hT9090cHashMap(jgetf90structureStrings9090cGDInstructionState(this.f90state), l90field90j1);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90childPath := GDInstructionOperands9090u90structurePath9019090hT(this.jself, l90field90j1);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90childOwner := GDInstructionOperands9090u90scope9019090hT(this.jself, l90expression);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90childOwner, l90childPath) THEN
                RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, l90childOwner, l90childPath);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90scope := GDInstructionOperands9090u90scope9019090hT(this.jself, l90expression);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90scope, l90name) THEN
            RETURN GDInstructionOperands9090u90variableText9029090hOT(this.jself, l90scope, l90name);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90field90j2 := jm90indexOf9019090hC9090cString(l90expression, 46);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF ((l90field90j2 > 0) & Character9090s90isJavaIdentifierStart9019090hC(jm90charAt9019090hI9090cString(l90expression, 0))) THEN
            RETURN GDInstructionOperands9090u90objectText9029090hTT(this.jself, jm90substring9029090hII9090cString(l90expression, 0, l90field90j2), jm90substring9019090hI9090cString(l90expression, (l90field90j2 + 1)));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90expression;
    RETURN NIL;
END m90text9019090pT90rT;
(*jparams GDInstructionOperands__m_numericVariable_2__pOT_rD Object,String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90numericVariable9029090pOT90rD*(l90scope: Object; l90path: Object): LONGREAL;
  VAR
    l90value: Object;
    l90literal: Object;
  PROCEDURE jif90N1399211(): LONGREAL;
  BEGIN
    IF jm90equals9019090hO(TRUE, l90value) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N1399211;
BEGIN
        IF ((l90scope = this.f90scene) & jm90containsKey9019090hT9090cHashMap(jgetf90sliderNumbers9090cGDInstructionState(this.f90state), l90path)) THEN
            RETURN jm90doubleValue9009090h9090cNumber(jm90get9019090hT9090cHashMap(jgetf90sliderNumbers9090cGDInstructionState(this.f90state), l90path));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90scope, l90path)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90value := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90scope, l90path);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90Number(l90value) THEN
            RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(l90value)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90Boolean(l90value) THEN
            RETURN jr90d(jif90N1399211());
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90literal := jm90trim9009090h9090cString(jm90toString9009090h9090cObject(l90value));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90isEmpty9009090h9090cString(l90literal) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Double9090s90parseDouble9019090hT(l90literal);
    RETURN 0.0D0;
END m90numericVariable9029090pOT90rD;
(*jparams GDInstructionOperands__m_behaviorValue_3__pOTT_rD GDGameLayer,String,String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90behaviorValue9039090pOTT90rD*(l90layer: Object; l90function: Object; l90argument: Object): LONGREAL;
  VAR
    l90method: Object;
    l90path90j1: Object;
    l90field90j1: Object;
  PROCEDURE jif90N139999899(): LONGREAL;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90method, jr90str("IntersectionX")) THEN RETURN jgetf90hitX9090cGDFieldPath(l90path90j1) ELSE RETURN jgetf90hitY9090cGDFieldPath(l90path90j1) END;
  END jif90N139999899;
BEGIN
        l90method := jm90replace9029090hTT9090cString(l90function, jr90str("::this.gdUtil."), jr90str("::"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90contains9019090hT9090cString(l90method, jr90str(".PlayingCard::")) THEN
            RETURN GDInstructionOperands9090s90cardNumber9029090hDT(GDInstructionOperands9090u90cardId9029090hOT(this.jself, l90layer, jr90str("PlayingCard")), jm90substring9019090hI9090cString(l90method, (jm90lastIndexOf9019090hT9090cString(l90method, jr90str("::")) + 2)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90endsWith9019090hT9090cString(l90method, jr90str("::AimingAngle")) THEN
            RETURN jm90angle9009090h9090cGDTurret(jm90turret9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jm90substring9029090hII9090cString(l90method, (jm90indexOf9019090hC9090cString(l90method, 46) + 1), jm90indexOf9019090hT9090cString(l90method, jr90str("::")))));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (jm90endsWith9019090hT9090cString(l90method, jr90str(".PathPainter::IntersectionX")) OR jm90endsWith9019090hT9090cString(l90method, jr90str(".PathPainter::IntersectionY"))) THEN
            IF jm90containsKey9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer) THEN
                l90path90j1 := jm90get9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                RETURN jif90N139999899();
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90field90j1 := jr90concat(jr90str("__behavior.PathPainter.MarchingSquare"), jm90substring9019090hI9090cString(l90method, (jm90indexOf9019090hT9090cString(l90method, jr90str("::")) + 2)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90field90j1) THEN
                RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), l90field90j1);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unknown behavior expression "), l90function)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0D0;
END m90behaviorValue9039090pOTT90rD;
(*jparams GDInstructionOperands__m_groupCenter_2__pTZ_rD String,_*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90groupCenter9029090pTZ90rD*(l90group: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90layers: Object;
    l90min: LONGREAL;
    l90max: LONGREAL;
    l90layer: Object;
    jfi90N140568: INTEGER;
    jfit90N140568: Object;
  PROCEDURE ^ jif90N1406799(): Object;
  PROCEDURE ^ jif90N140778(): Object;
  PROCEDURE ^ jif90N140848(): LONGREAL;
  PROCEDURE jif90N1406799(): Object;
  BEGIN
    IF l90horizontal THEN RETURN jr90str("BoundingBoxLeft") ELSE RETURN jr90str("BoundingBoxTop") END;
  END jif90N1406799;
  PROCEDURE jif90N140778(): Object;
  BEGIN
    IF l90horizontal THEN RETURN jr90str("BoundingBoxRight") ELSE RETURN jr90str("BoundingBoxBottom") END;
  END jif90N140778;
  PROCEDURE jif90N140848(): LONGREAL;
  BEGIN
    IF (l90min <= l90max) THEN RETURN (((l90min + l90max)) * 0.5D0) ELSE RETURN 0 END;
  END jif90N140848;
BEGIN
        l90layers := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90trim9009090h9090cString(l90group), l90layers);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90min := Double9090sget90POSITIVE90INFINITY();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90max := Double9090sget90NEGATIVE90INFINITY();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jfit90N140568 := jm90iterator9009090h(l90layers);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jfi90N140568 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N140568) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N140568);
                IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90min := Math9090s90min9029090hDD(l90min, GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90layer), jif90N1406799()));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90max := Math9090s90max9029090hDD(l90max, GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90layer), jif90N140778()));
            IF jr90exc # NIL THEN RETURN 0.0 END;
                EXIT;
            END;
        END;
        RETURN jif90N140848();
    RETURN 0.0D0;
END m90groupCenter9029090pTZ90rD;
(*jparams GDInstructionOperands__m_betweenPositions_2__pTZ_rD String,_*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90betweenPositions9029090pTZ90rD*(l90coordinates: Object; l90distance: BOOLEAN): LONGREAL;
  VAR
    l90third: INTEGER;
    l90second: INTEGER;
    l90first: INTEGER;
    l90x1: LONGREAL;
    l90y1: LONGREAL;
    l90x2: LONGREAL;
    l90y2: LONGREAL;
BEGIN
        l90third := GDInstructionOperands9090s90operator9029090hTT(l90coordinates, jr90str(","));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90second := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90coordinates, 0, l90third), jr90str(","));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90first := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90coordinates, 0, l90second), jr90str(","));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90x1 := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90coordinates, 0, l90first));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90y1 := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90coordinates, (l90first + 1), l90second));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90x2 := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90coordinates, (l90second + 1), l90third));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90y2 := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90coordinates, (l90third + 1)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF l90distance THEN
            RETURN Math9090s90hypot9029090hDD((l90x2 - l90x1), (l90y2 - l90y1));
        END;
        RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD((l90y2 - l90y1), (l90x2 - l90x1)));
    RETURN 0.0D0;
END m90betweenPositions9029090pTZ90rD;
(*jparams GDInstructionOperands__m_number_1__pT_rD String*)
PROCEDURE (VAR this: GDInstructionOperandsDesc) m90number9019090pT90rD*(l90value90j1: Object): LONGREAL;
  VAR
    l90expression: Object;
    l90notLiteral: Object;
    l90split: INTEGER;
    l90left: LONGREAL;
    l90right: LONGREAL;
    l90open: INTEGER;
    l90function: Object;
    l90arg: Object;
    l90separator: INTEGER;
    l90stickComma: INTEGER;
    l90lastComma: INTEGER;
    l90firstComma: INTEGER;
    l90searched: Object;
    l90axes: INTEGER;
    l90horizontal: BOOLEAN;
    l90min90j1: INTEGER;
    l90max90j1: INTEGER;
    l90item: Object;
    l90argument: Object;
    l90centerX: LONGREAL;
    l90mouseLayerX: Object;
    l90centerY: LONGREAL;
    l90mouseLayerY: Object;
    l90divider: INTEGER;
    l90lhs: LONGREAL;
    l90rhs: LONGREAL;
    l90weight: INTEGER;
    l90boundary: INTEGER;
    l90from: LONGREAL;
    l90last: INTEGER;
    l90first: INTEGER;
    l90idExpression: Object;
    l90touchSeparator: INTEGER;
    l90touchId: INTEGER;
    l90invalid: Object;
    l90moduloComma: INTEGER;
    l90divisor: LONGREAL;
    l90powerComma: INTEGER;
    l90pixelComma: INTEGER;
    l90px: INTEGER;
    l90py: INTEGER;
    l90roundSeparator: INTEGER;
    l90precision: LONGREAL;
    l90edgeSeparator: INTEGER;
    l90center: Object;
    l90splitAt: INTEGER;
    l90radians: LONGREAL;
    l90distance90j1: LONGREAL;
    l90stepSeparator: INTEGER;
    l90limitSeparator: INTEGER;
    l90noiseSeparator: INTEGER;
    l90noiseSecondComma: INTEGER;
    l90noiseFirstComma: INTEGER;
    l90generator: Object;
    l90numbers: JDoubleArray;
    l90end: INTEGER;
    l90start: INTEGER;
    l90index: INTEGER;
    l90floatComma: INTEGER;
    l90comma: INTEGER;
    l90angleSeparator: INTEGER;
    l90axis: Object;
    l90volumeChannel: Object;
    l90music: Object;
    l90sourceName: Object;
    l90items: Object;
    l90sought: LONGREAL;
    l90item90j1: Object;
    l90at: INTEGER;
    l90inventoryName: Object;
    l90itemName: Object;
    l90dot: INTEGER;
    l90name: Object;
    l90method: Object;
    l90layer: Object;
    l90behaviorSeparator: INTEGER;
    l90stat: Object;
    l90behavior: Object;
    l90property: Object;
    l90setting: Object;
    l90measurement: Object;
    l90jumpSeparator: INTEGER;
    l90fieldMethod: Object;
    l90normalSeparator: INTEGER;
    l90pointComma: INTEGER;
    l90center90j1: Object;
    l90angleSeparatorForPoint: INTEGER;
    l90distanceComma: INTEGER;
    l90target90j2: Object;
    l90point: Object;
    l90coordinate: INTEGER;
    l90scale: REAL;
    l90offset: INTEGER;
    l90dimension: INTEGER;
    l90arrayStart: INTEGER;
    l90arrayEnd: INTEGER;
    l90arrayName: Object;
    l90item90j2: INTEGER;
    l90key: Object;
    l90valueText: Object;
    l90owner90j1: Object;
    l90path: Object;
    l90bracket: INTEGER;
    l90fieldName: Object;
    l90array: Object;
    l90bracketStart: INTEGER;
    l90container: Object;
    l90parent: Object;
    l90field90j1: Object;
    l90values: Object;
    l90nested: INTEGER;
    l90row: INTEGER;
    l90col: INTEGER;
    l90rows: JObjArray;
    l90entry: Object;
    jfi90N145775: INTEGER;
    jfit90N145775: Object;
    jsw90N142383: INTEGER;
    jswcont90N142383: BOOLEAN;
    jsw90N1430994: Object;
    jswcont90N1430994: BOOLEAN;
    jsw90N1620599: Object;
    jswcont90N1620599: BOOLEAN;
    jres90N14199997: Object;
    jexc90N14199997: Object;
    jtbrk90N14199997: BOOLEAN;
    jtcont90N14199997: BOOLEAN;
    jres90N1499642: Object;
    jexc90N1499642: Object;
    jtbrk90N1499642: BOOLEAN;
    jtcont90N1499642: BOOLEAN;
    jret: BOOLEAN;
    jretv: LONGREAL;
  PROCEDURE ^ jif90N145852(): INTEGER;
  PROCEDURE ^ jif90N1459940(): INTEGER;
  PROCEDURE ^ jif90N146070(): INTEGER;
  PROCEDURE ^ jif90N146367(): LONGREAL;
  PROCEDURE ^ jif90N146434(): Object;
  PROCEDURE ^ jif90N146565(): LONGREAL;
  PROCEDURE ^ jif90N147168(): LONGREAL;
  PROCEDURE ^ jif90N148127(): LONGREAL;
  PROCEDURE ^ jif90N14999965(): LONGREAL;
  PROCEDURE ^ jif90N152425(): LONGREAL;
  PROCEDURE ^ jif90N155318(): LONGREAL;
  PROCEDURE ^ jif90N1567099(): Object;
  PROCEDURE ^ jif90N156836(): LONGREAL;
  PROCEDURE ^ jif90N157021(): LONGREAL;
  PROCEDURE ^ jif90N1599141(): Object;
  PROCEDURE ^ jif90N1599372(): Object;
  PROCEDURE ^ jif90N1699683(): INTEGER;
  PROCEDURE ^ jif90N1699703(): INTEGER;
  PROCEDURE ^ jif90N16997699(): REAL;
  PROCEDURE ^ jif90N16999948(): INTEGER;
  PROCEDURE ^ jif90N170030(): INTEGER;
  PROCEDURE ^ jif90N170078(): INTEGER;
  PROCEDURE ^ jif90N171023(): LONGREAL;
  PROCEDURE ^ jtry90N14199997();
  PROCEDURE ^ jtry90N1499642();
  PROCEDURE jif90N145852(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90getXP9009090h9090cGDGameLayer(l90item) ELSE RETURN jm90getYP9009090h9090cGDGameLayer(l90item) END;
  END jif90N145852;
  PROCEDURE jif90N1459940(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90getX29009090h9090cGDGameLayer(l90item) ELSE RETURN jm90getY29009090h9090cGDGameLayer(l90item) END;
  END jif90N1459940;
  PROCEDURE jif90N146070(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN (jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, jr90str("")) + jr90idiv(jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util), 2)) ELSE RETURN (jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, jr90str("")) + jr90idiv(jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util), 2)) END;
  END jif90N146070;
  PROCEDURE jif90N146367(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN RETURN 0 ELSE RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other)), jif90N146434()) END;
  END jif90N146367;
  PROCEDURE jif90N146434(): Object;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("RoomID")) THEN RETURN jr90str("__DungeonGenerator.RoomID") ELSE RETURN jr90str("__DungeonGenerator.Neighbors") END;
  END jif90N146434;
  PROCEDURE jif90N146565(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN RETURN 0 ELSE RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other)), GDInstructionOperands9090sget90GRID90NEIGHBORS()) END;
  END jif90N146565;
  PROCEDURE jif90N147168(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90argument) THEN RETURN 0.0D0 ELSE RETURN Double9090s90parseDouble9019090hT(l90argument) END;
  END jif90N147168;
  PROCEDURE jif90N148127(): LONGREAL;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("min"), l90function) THEN RETURN Math9090s90min9029090hDD(l90lhs, l90rhs) ELSE RETURN Math9090s90max9029090hDD(l90lhs, l90rhs) END;
  END jif90N148127;
  PROCEDURE jif90N14999965(): LONGREAL;
  BEGIN
    IF (l90divisor = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN jr90drem(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90moduloComma)), l90divisor) END;
  END jif90N14999965;
  PROCEDURE jif90N152425(): LONGREAL;
  BEGIN
    IF jm90startsWith9019090hT9090cString(l90function, jr90str("X")) THEN RETURN Math9090s90cos9019090hD(l90radians) ELSE RETURN Math9090s90sin9019090hD(l90radians) END;
  END jif90N152425;
  PROCEDURE jif90N155318(): LONGREAL;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("MovementX")) THEN RETURN jgetf90dx9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)) ELSE RETURN jgetf90dy9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)) END;
  END jif90N155318;
  PROCEDURE jif90N1567099(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("SoundChannelVolume"), l90function) THEN RETURN jgetf90soundChannels9090cGDGlobals(this.f90game) ELSE RETURN jgetf90musicChannels9090cGDGlobals(this.f90game) END;
  END jif90N1567099;
  PROCEDURE jif90N156836(): LONGREAL;
  BEGIN
    IF (l90volumeChannel = NIL) THEN RETURN 0 ELSE RETURN (jr90d(jr90d(jgetf90volume9090cChannel(l90volumeChannel))) + jgetf90volumeFraction9090cChannel(l90volumeChannel)) END;
  END jif90N156836;
  PROCEDURE jif90N157021(): LONGREAL;
  BEGIN
    IF (l90music = NIL) THEN RETURN 0 ELSE RETURN (jr90d(jr90d(jm90getMediaTime9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90music)))) / 1000000.0D0) END;
  END jif90N157021;
  PROCEDURE jif90N1599141(): Object;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("ItemCapacity")) THEN RETURN jr90str(".Capacity") ELSE RETURN jr90str(".Count") END;
  END jif90N1599141;
  PROCEDURE jif90N1599372(): Object;
  BEGIN
    IF jm90contains9019090hT9090cString(l90arg, jr90str("][")) THEN RETURN GDInstructionOperands9090u90structurePath9019090hT(this.jself, l90arg) ELSE RETURN GDInstructionOperands9090s90path9019090hT(l90arg) END;
  END jif90N1599372;
  PROCEDURE jif90N1699683(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN 0 ELSE RETURN 1 END;
  END jif90N1699683;
  PROCEDURE jif90N1699703(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN this.f90pointOffsetX ELSE RETURN this.f90pointOffsetY END;
  END jif90N1699703;
  PROCEDURE jif90N16997699(): REAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N16997699;
  PROCEDURE jif90N16999948(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N16999948;
  PROCEDURE jif90N170030(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90getXP9009090h9090cGDGameLayer(l90layer) ELSE RETURN jm90getYP9009090h9090cGDGameLayer(l90layer) END;
  END jif90N170030;
  PROCEDURE jif90N170078(): INTEGER;
  BEGIN
    IF (l90scale < jr90d2f(jr90d(0.0E0))) THEN RETURN (l90dimension - l90offset) ELSE RETURN l90offset END;
  END jif90N170078;
  PROCEDURE jif90N171023(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90valueText) THEN RETURN 0 ELSE RETURN Double9090s90parseDouble9019090hT(l90valueText) END;
  END jif90N171023;
  PROCEDURE jtry90N14199997();
  BEGIN
            jretv := Double9090s90parseDouble9019090hT(l90expression); jret := TRUE; RETURN;
  END jtry90N14199997;
  PROCEDURE jtry90N1499642();
  BEGIN
                        jretv := Double9090s90parseDouble9019090hO(GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)); jret := TRUE; RETURN;
  END jtry90N1499642;
BEGIN
        l90expression := GDInstructionOperands9090s90term9019090hT(l90value90j1);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90isEmpty9009090h9090cString(l90expression) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (jm90equals9019090hT9090cString(l90expression, jr90str("gameTickTimeDelayHelper.startTime")) OR jm90equals9019090hT9090cString(l90expression, jr90str("this.gameTickTimeDelayHelper.startTime"))) THEN
            RETURN jr90d(jgetf90startTime9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jtbrk90N14199997 := FALSE; jtcont90N14199997 := FALSE; jres90N14199997 := NIL;
        jtry90N14199997(); jres90N14199997 := jr90takeExc();
        IF jres90N14199997 # NIL THEN
            jexc90N14199997 := jr90excObj(jres90N14199997);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jisa90NumberFormatException(jexc90N14199997) THEN
                l90notLiteral := jexc90N14199997;
            ELSE
                jr90throw(jres90N14199997);
                IF jr90exc # NIL THEN RETURN 0.0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jret THEN RETURN jretv END;
        l90split := GDInstructionOperands9090s90operator9029090hTT(l90expression, jr90str("+-"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90split < 0) THEN
            l90split := GDInstructionOperands9090s90operator9029090hTT(l90expression, jr90str("*/"));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90split > 0) THEN
            l90left := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, 0, l90split));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90right := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90expression, (l90split + 1)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            jswcont90N142383 := FALSE;
            jsw90N142383 := jm90charAt9019090hI9090cString(l90expression, l90split);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N142383 = 43) THEN
                    RETURN (l90left + l90right);
                ELSIF (jsw90N142383 = 45) THEN
                    RETURN (l90left - l90right);
                ELSIF (jsw90N142383 = 42) THEN
                    RETURN (l90left * l90right);
                ELSE
                    RETURN (l90left / l90right);
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                EXIT;
            END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90startsWith9019090hT9090cString(l90expression, jr90str("-")) THEN
            RETURN (-GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90expression, 1)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90open := jm90indexOf9019090hC9090cString(l90expression, 40);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90open >= 0) & jm90endsWith9019090hT9090cString(l90expression, jr90str(")"))) THEN
            l90function := jm90substring9029090hII9090cString(l90expression, 0, l90open);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90arg := jm90substring9029090hII9090cString(l90expression, (l90open + 1), (jm90length9009090h9090cString(l90expression) - 1));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90contains9019090hT9090cString(l90function, jr90str(".Swipe::")) THEN
                RETURN jm90measure9019090hT9090cSwipe(jgetf90objectSwipe9090cGDInstructionState(this.f90state), l90function);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90startsWith9019090hT9090cString(l90function, jr90str("SwipeGesture::")) THEN
                RETURN jm90value9029090hTJ9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state), l90function, jm90sceneTime9009090h9090cGDInstructionState(this.f90state));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            jswcont90N1430994 := FALSE;
            jsw90N1430994 := l90function;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1430994 = jr90str("Gamepads::GamepadCount")) OR (jsw90N1430994 = jr90str("Gamepads::this.gdUtil.GamepadCount")) THEN
                    RETURN jr90d(jm90gamepadCount9009090h9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N1430994 = jr90str("SpriteMultitouchJoystick::StickAngle")) OR (jsw90N1430994 = jr90str("SpriteMultitouchJoystick::this.gdUtil.StickAngle")) OR (jsw90N1430994 = jr90str("SpriteMultitouchJoystick::StickForce")) OR (jsw90N1430994 = jr90str("SpriteMultitouchJoystick::this.gdUtil.StickForce")) THEN
                    IF TRUE THEN
                        l90separator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (l90separator < 0) THEN
                            RETURN 0.0D0;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jm90touchStick9039090hIOU9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90separator))), GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90separator + 1))), jm90endsWith9019090hT9090cString(l90function, jr90str("StickAngle")));
                    END;
                ELSIF (jsw90N1430994 = jr90str("Gamepads::StickAngle")) OR (jsw90N1430994 = jr90str("Gamepads::this.gdUtil.StickAngle")) OR (jsw90N1430994 = jr90str("Gamepads::StickForce")) OR (jsw90N1430994 = jr90str("Gamepads::this.gdUtil.StickForce")) THEN
                    IF TRUE THEN
                        l90stickComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jm90stick9039090hIOU9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90stickComma))), GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90stickComma + 1))), jm90endsWith9019090hT9090cString(l90function, jr90str("StickAngle")));
                    END;
                ELSIF (jsw90N1430994 = jr90str("Gamepads::LastButtonID")) OR (jsw90N1430994 = jr90str("Gamepads::this.gdUtil.LastButtonID")) THEN
                    RETURN jr90d(jm90lastButtonId9019090hI9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg))));
                ELSIF (jsw90N1430994 = jr90str("Gamepads::AxisValue")) OR (jsw90N1430994 = jr90str("Gamepads::this.gdUtil.AxisValue")) THEN
                    IF TRUE THEN
                        l90lastComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90firstComma := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arg, 0, l90lastComma), jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jr90d(jm90axisValue9039090hIOO9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90firstComma))), GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, (l90firstComma + 1), l90lastComma)), GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90lastComma + 1)))));
                    END;
                ELSIF (jsw90N1430994 = jr90str("SettingsDialog::NumberValue")) OR (jsw90N1430994 = jr90str("SettingsDialog::this.gdUtil.NumberValue")) THEN
                    RETURN jm90number9019090hO9090cValues(jgetf90dialogs9090cGDInstructionState(this.f90state), GDInstructionOperands9090u90text9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("StrFind")) THEN
                    IF TRUE THEN
                        l90separator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (l90separator < 0) THEN
                            RETURN jr90d((-1));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90searched := GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90separator));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jr90d(jm90indexOf9019090hO9090cString(l90searched, GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90separator + 1)))));
                    END;
                ELSIF (jsw90N1430994 = jr90str("StrLength")) THEN
                    RETURN jr90d(jm90length9009090h9090cString(GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N1430994 = jr90str("DistanceBetweenPositions")) THEN
                    RETURN GDInstructionOperands9090u90betweenPositions9029090hTZ(this.jself, l90arg, TRUE);
                ELSIF (jsw90N1430994 = jr90str("DeviceSensors::OrientationAlpha")) OR (jsw90N1430994 = jr90str("DeviceSensors::this.gdUtil.OrientationAlpha")) THEN
                    RETURN jm90orientationAlpha9009090h9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N1430994 = jr90str("DeviceSensors::OrientationBeta")) OR (jsw90N1430994 = jr90str("DeviceSensors::this.gdUtil.OrientationBeta")) THEN
                    RETURN jm90orientationBeta9009090h9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N1430994 = jr90str("DeviceSensors::OrientationGamma")) OR (jsw90N1430994 = jr90str("DeviceSensors::this.gdUtil.OrientationGamma")) THEN
                    RETURN jm90orientationGamma9009090h9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N1430994 = jr90str("SaveState::TimeSinceLastSave")) OR (jsw90N1430994 = jr90str("SaveState::this.gdUtil.TimeSinceLastSave")) THEN
                    RETURN jm90elapsed9029090hZJ9090cGDSceneSave(jgetf90saves9090cGDInstructionState(this.f90state), TRUE, jm90sceneTime9009090h9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N1430994 = jr90str("SaveState::TimeSinceLastLoad")) OR (jsw90N1430994 = jr90str("SaveState::this.gdUtil.TimeSinceLastLoad")) THEN
                    RETURN jm90elapsed9029090hZJ9090cGDSceneSave(jgetf90saves9090cGDInstructionState(this.f90state), FALSE, jm90sceneTime9009090h9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N1430994 = jr90str("ToRad")) THEN
                    RETURN Math9090s90toRadians9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("ToDeg")) THEN
                    RETURN Math9090s90toDegrees9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("cos")) THEN
                    RETURN Math9090s90cos9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("sign")) THEN
                    RETURN Math9090s90signum9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("sin")) THEN
                    RETURN Math9090s90sin9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("atan2")) THEN
                    l90axes := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN Math9090s90atan29029090hDD(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90axes)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90axes + 1))));
                ELSIF (jsw90N1430994 = jr90str("AngleBetweenPositions")) THEN
                    RETURN GDInstructionOperands9090u90betweenPositions9029090hTZ(this.jself, l90arg, FALSE);
                ELSIF (jsw90N1430994 = jr90str("FindCenterOfObjects::CenterOfObjectsX")) OR (jsw90N1430994 = jr90str("FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")) OR (jsw90N1430994 = jr90str("FindCenterOfObjects::CenterOfObjectsY")) OR (jsw90N1430994 = jr90str("FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")) THEN
                    IF TRUE THEN
                        GDInstructionOperands9090u90collect9029090hTO(this.jself, GDInstructionOperands9090s90path9019090hT(l90arg), this.f90other);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90horizontal := jm90endsWith9019090hT9090cString(l90function, jr90str("X"));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90min90j1 := Integer9090sget90MAX90VALUE();
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90max90j1 := Integer9090sget90MIN90VALUE();
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        jfit90N145775 := jm90iterator9009090h(this.f90other);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        jfi90N145775 := 0;
                        LOOP
                            IF ~jm90hasNext9009090h9090cIterator(jfit90N145775) THEN EXIT END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90item := jm90next9009090h9090cIterator(jfit90N145775);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90item)) THEN
                                l90min90j1 := Math9090s90min9029090hII(l90min90j1, jif90N145852());
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                                l90max90j1 := Math9090s90max9029090hII(l90max90j1, jif90N1459940());
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF (l90max90j1 < l90min90j1) THEN
                            RETURN jr90d((jif90N146070()));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN (((jr90d(jr90d(l90max90j1)) + jr90d(l90min90j1))) / jr90d(2.0D0));
                    END;
                ELSIF (jsw90N1430994 = jr90str("DungeonGenerator::RoomID")) OR (jsw90N1430994 = jr90str("DungeonGenerator::this.gdUtil.RoomID")) OR (jsw90N1430994 = jr90str("DungeonGenerator::NeighborCount")) OR (jsw90N1430994 = jr90str("DungeonGenerator::this.gdUtil.NeighborCount")) THEN
                    GDInstructionOperands9090u90collect9029090hTO(this.jself, GDInstructionOperands9090s90path9019090hT(l90arg), this.f90other);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jif90N146367();
                ELSIF (jsw90N1430994 = jr90str("MinesweeperFunctions::NeighborCount")) OR (jsw90N1430994 = jr90str("MinesweeperFunctions::this.gdUtil.NeighborCount")) THEN
                    GDInstructionOperands9090u90collect9029090hTO(this.jself, GDInstructionOperands9090s90path9019090hT(l90arg), this.f90other);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jif90N146565();
                ELSIF (jsw90N1430994 = jr90str("Count")) THEN
                    RETURN jr90d(GDInstructionOperands9090u90countInstances9029090hTZ(this.jself, GDInstructionOperands9090s90path9019090hT(l90arg), TRUE));
                ELSIF (jsw90N1430994 = jr90str("")) OR (jsw90N1430994 = jr90str("Variable")) OR (jsw90N1430994 = jr90str("VariableNumber")) THEN
                    IF (((jm90contains9019090hT9090cString(l90arg, jr90str("][")) OR jm90contains9019090hT9090cString(l90arg, jr90str("]."))) OR jm90contains9019090hT9090cString(l90arg, jr90str(".VariableString("))) OR jm90contains9019090hT9090cString(l90arg, jr90strx('[\"'))) THEN
                        RETURN GDInstructionOperands9090u90numericVariable9029090hOO(this.jself, GDInstructionOperands9090u90scope9019090hT(this.jself, l90arg), GDInstructionOperands9090u90structurePath9019090hT(this.jself, l90arg));
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN GDInstructionOperands9090u90number9019090hT(this.jself, l90arg);
                ELSIF (jsw90N1430994 = jr90str("GlobalVariable")) THEN
                    RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, this.f90game, GDInstructionOperands9090s90path9019090hT(l90arg));
                ELSIF (jsw90N1430994 = jr90str("GetArgumentAsNumber")) THEN
                    IF TRUE THEN
                        l90argument := jm90trim9009090h9090cString(jm90toString9009090h(jm90getOrDefault9029090hTI9090cHashMap(this.f90arguments, GDInstructionOperands9090s90unquote9019090hT(l90arg), 0)));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jif90N147168();
                    END;
                ELSIF (jsw90N1430994 = jr90str("SceneWindowWidth")) OR (jsw90N1430994 = jr90str("CameraWidth")) THEN
                    RETURN jr90d(jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util));
                ELSIF (jsw90N1430994 = jr90str("ScreenHeight")) OR (jsw90N1430994 = jr90str("SceneWindowHeight")) OR (jsw90N1430994 = jr90str("CameraHeight")) THEN
                    RETURN jr90d(jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util));
                ELSIF (jsw90N1430994 = jr90str("MouseX")) OR (jsw90N1430994 = jr90str("CursorX")) THEN
                    l90centerX := (jr90d(jr90d(jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util))) / 2.0D0);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90mouseLayerX := GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN ((jr90d(jr90d(jm90projectedOrigin9029090hTZ9090cGDInstructionState(this.f90state, l90mouseLayerX, TRUE))) + l90centerX) + (((jr90d(jr90d(jm90MouseX9009090h9090cGDUtil(this.f90util))) - l90centerX)) / jm90cameraZoom9019090hT9090cGDInstructionState(this.f90state, l90mouseLayerX)));
                ELSIF (jsw90N1430994 = jr90str("MouseY")) OR (jsw90N1430994 = jr90str("CursorY")) THEN
                    l90centerY := (jr90d(jr90d(jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util))) / 2.0D0);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90mouseLayerY := GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN ((jr90d(jr90d(jm90projectedOrigin9029090hTZ9090cGDInstructionState(this.f90state, l90mouseLayerY, FALSE))) + l90centerY) + (((jr90d(jr90d(jm90MouseY9009090h9090cGDUtil(this.f90util))) - l90centerY)) / jm90cameraZoom9019090hT9090cGDInstructionState(this.f90state, l90mouseLayerY)));
                ELSIF (jsw90N1430994 = jr90str("min")) OR (jsw90N1430994 = jr90str("max")) THEN
                    l90divider := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90lhs := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90divider));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90rhs := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90divider + 1)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jif90N148127();
                ELSIF (jsw90N1430994 = jr90str("lerp")) THEN
                    l90weight := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90boundary := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arg, 0, l90weight), jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90from := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90boundary));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN (l90from + (((GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, (l90boundary + 1), l90weight)) - l90from)) * GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90weight + 1)))));
                ELSIF (jsw90N1430994 = jr90str("clamp")) THEN
                    l90last := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90first := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arg, 0, l90last), jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN Math9090s90max9029090hDD(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, (l90first + 1), l90last)), Math9090s90min9029090hDD(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90last + 1))), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90first))));
                ELSIF (jsw90N1430994 = jr90str("PinchGesture::CurrentCenterX")) OR (jsw90N1430994 = jr90str("PinchGesture::this.gdUtil.CurrentCenterX")) THEN
                    RETURN jm90pinchCenter9029090hZO9090cGDInstructionState(this.f90state, TRUE, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("PinchGesture::CurrentCenterY")) OR (jsw90N1430994 = jr90str("PinchGesture::this.gdUtil.CurrentCenterY")) THEN
                    RETURN jm90pinchCenter9029090hZO9090cGDInstructionState(this.f90state, FALSE, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("StartedTouchOrMouseCount")) OR (jsw90N1430994 = jr90str("StartedTouchCount")) THEN
                    RETURN jr90d(jm90startedTouches9009090h9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N1430994 = jr90str("StartedTouchOrMouseId")) OR (jsw90N1430994 = jr90str("StartedTouchId")) THEN
                    RETURN jr90d(jm90startedId9019090hI9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg))));
                ELSIF (jsw90N1430994 = jr90str("TouchX")) OR (jsw90N1430994 = jr90str("TouchY")) THEN
                    l90idExpression := l90arg;
                    l90touchSeparator := GDInstructionOperands9090s90operator9029090hTT(l90idExpression, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    WHILE (l90touchSeparator >= 0) DO
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90idExpression := jm90substring9029090hII9090cString(l90idExpression, 0, l90touchSeparator);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90touchSeparator := GDInstructionOperands9090s90operator9029090hTT(l90idExpression, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90touchId := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90idExpression));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jr90d(jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, l90touchId, jm90equals9019090hT9090cString(jr90str("TouchX"), l90function)));
                ELSIF (jsw90N1430994 = jr90str("ToNumber")) THEN
                    jtbrk90N1499642 := FALSE; jtcont90N1499642 := FALSE; jres90N1499642 := NIL;
                    jtry90N1499642(); jres90N1499642 := jr90takeExc();
                    IF jres90N1499642 # NIL THEN
                        jexc90N1499642 := jr90excObj(jres90N1499642);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jisa90NumberFormatException(jexc90N1499642) THEN
                            l90invalid := jexc90N1499642;
                        RETURN 0.0D0;
                        ELSE
                            jr90throw(jres90N1499642);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                    END;
                    IF jret THEN RETURN jretv END;
                ELSIF (jsw90N1430994 = jr90str("sqrt")) THEN
                    RETURN Math9090s90sqrt9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("mod")) THEN
                    l90moduloComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90divisor := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90moduloComma + 1)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jif90N14999965();
                ELSIF (jsw90N1430994 = jr90str("pow")) THEN
                    l90powerComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN Math9090s90pow9029090hDD(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90powerComma)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90powerComma + 1))));
                ELSIF (jsw90N1430994 = jr90str("floor")) THEN
                    RETURN Math9090s90floor9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("ReadPixels::this.gdUtil.ReadPixelRed")) OR (jsw90N1430994 = jr90str("ReadPixels::this.gdUtil.ReadPixelGreen")) OR (jsw90N1430994 = jr90str("ReadPixels::this.gdUtil.ReadPixelBlue")) OR (jsw90N1430994 = jr90str("ReadPixels::this.gdUtil.ReadPixelAlpha")) OR (jsw90N1430994 = jr90str("ReadPixels::ReadPixelRed")) OR (jsw90N1430994 = jr90str("ReadPixels::ReadPixelGreen")) OR (jsw90N1430994 = jr90str("ReadPixels::ReadPixelBlue")) OR (jsw90N1430994 = jr90str("ReadPixels::ReadPixelAlpha")) THEN
                    l90pixelComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90px := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90pixelComma)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90py := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90pixelComma + 1))));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jm90channel9039090hTII9090cGDInstructionState(this.f90state, l90function, l90px, l90py);
                ELSIF (jsw90N1430994 = jr90str("roundTo")) THEN
                    l90roundSeparator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90precision := Math9090s90pow9029090hID(10, GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90roundSeparator + 1))));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN (Math9090s90floor9019090hD(((GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90roundSeparator)) * l90precision) + 0.5D0)) / l90precision);
                ELSIF (jsw90N1430994 = jr90str("round")) THEN
                    RETURN Math9090s90floor9019090hD((GDInstructionOperands9090u90number9019090hT(this.jself, l90arg) + 0.5D0));
                ELSIF (jsw90N1430994 = jr90str("ceil")) THEN
                    RETURN Math9090s90ceil9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")) OR (jsw90N1430994 = jr90str("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")) OR (jsw90N1430994 = jr90str("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")) OR (jsw90N1430994 = jr90str("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")) THEN
                    RETURN GDInstructionOperands9090u90groupCenter9029090hTU(this.jself, l90arg, jm90endsWith9019090hT9090cString(l90function, jr90str("X")));
                ELSIF (jsw90N1430994 = jr90str("PlayingCard::Value")) OR (jsw90N1430994 = jr90str("PlayingCard::this.gdUtil.Value")) OR (jsw90N1430994 = jr90str("PlayingCard::SuiteId")) OR (jsw90N1430994 = jr90str("PlayingCard::this.gdUtil.SuiteId")) THEN
                    RETURN GDInstructionOperands9090s90cardNumber9029090hDT(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg), jm90replace9029090hTT9090cString(jm90substring9019090hI9090cString(l90function, (jm90lastIndexOf9019090hT9090cString(l90function, jr90str("::")) + 2)), jr90str("this.gdUtil."), jr90str("")));
                ELSIF (jsw90N1430994 = jr90str("PlayingCard::Count")) OR (jsw90N1430994 = jr90str("PlayingCard::this.gdUtil.Count")) THEN
                    RETURN jr90d((GDInstructionOperands9090sget90RANKS90PER90SUIT() * GDInstructionOperands9090sget90SUITS()));
                ELSIF (jsw90N1430994 = jr90str("RectangleMovement::DistanceToClosestEdge")) OR (jsw90N1430994 = jr90str("RectangleMovement::this.gdUtil.DistanceToClosestEdge")) THEN
                    IF TRUE THEN
                        l90edgeSeparator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (l90edgeSeparator < 0) THEN
                            RETURN 0.0D0;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        GDInstructionOperands9090u90rectangleObjects9019090hT(this.jself, jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90arg, 0, l90edgeSeparator)));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                            RETURN 0.0D0;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90center := GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        GDInstructionOperands9090u90rectangleObjects9019090hT(this.jself, jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90arg, (l90edgeSeparator + 1))));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                            RETURN 0.0D0;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN GDInstructionOperands9090s90distanceToClosestEdge9029090hOO(l90center, GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                    END;
                ELSIF (jsw90N1430994 = jr90str("PlayingCard::MaxValue")) OR (jsw90N1430994 = jr90str("PlayingCard::this.gdUtil.MaxValue")) THEN
                    RETURN jr90d((GDInstructionOperands9090sget90RANKS90PER90SUIT() - 1));
                ELSIF (jsw90N1430994 = jr90str("CurvedMovement::PathEndX")) OR (jsw90N1430994 = jr90str("CurvedMovement::PathEndY")) OR (jsw90N1430994 = jr90str("CurvedMovement::this.gdUtil.PathEndX")) OR (jsw90N1430994 = jr90str("CurvedMovement::this.gdUtil.PathEndY")) THEN
                    RETURN jm90endpoint9029090hOU9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), GDInstructionOperands9090u90text9019090hT(this.jself, l90arg), jm90endsWith9019090hT9090cString(l90function, jr90str("X")));
                ELSIF (jsw90N1430994 = jr90str("XFromAngleAndDistance")) OR (jsw90N1430994 = jr90str("YFromAngleAndDistance")) THEN
                    IF TRUE THEN
                        l90splitAt := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (l90splitAt < 0) THEN
                            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Expected angle and distance")));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90radians := Math9090s90toRadians9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90splitAt)));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90distance90j1 := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90splitAt + 1)));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN (l90distance90j1 * (jif90N152425()));
                    END;
                ELSIF (jsw90N1430994 = jr90str("Choose::RandomNumber")) OR (jsw90N1430994 = jr90str("Choose::this.gdUtil.RandomNumber")) THEN
                    RETURN GDInstructionOperands9090s90parseChoice9019090hO(GDInstructionOperands9090u90choose9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("RandomWithStep")) THEN
                    l90stepSeparator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90limitSeparator := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arg, 0, l90stepSeparator), jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jm90RandomWithStep9039090hIII9090cGDUtil(this.f90util, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90limitSeparator))), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, (l90limitSeparator + 1), l90stepSeparator))), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90stepSeparator + 1)))));
                ELSIF (jsw90N1430994 = jr90str("Noise::Seed")) OR (jsw90N1430994 = jr90str("Noise::this.gdUtil.Seed")) THEN
                    RETURN jr90d(jm90seed9009090h9090cGDNoise2D(jgetf90noise9090cGDInstructionState(this.f90state)));
                ELSIF (jsw90N1430994 = jr90str("Noise::Simplex2")) OR (jsw90N1430994 = jr90str("Noise::this.gdUtil.Simplex2")) THEN
                    IF TRUE THEN
                        l90noiseSeparator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jm90noise2d9039090hTDD9090cGDInstructionState(this.f90state, jr90str(""), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90noiseSeparator)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90noiseSeparator + 1))));
                    END;
                ELSIF (jsw90N1430994 = jr90str("Noise::Noise2d")) OR (jsw90N1430994 = jr90str("Noise::this.gdUtil.Noise2d")) THEN
                    IF TRUE THEN
                        l90noiseSecondComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90noiseFirstComma := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arg, 0, l90noiseSecondComma), jr90str(","));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90generator := GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90noiseFirstComma));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jm90noise2d9039090hTDD9090cGDInstructionState(this.f90state, l90generator, GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, (l90noiseFirstComma + 1), l90noiseSecondComma)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90noiseSecondComma + 1))));
                    END;
                ELSIF (jsw90N1430994 = jr90str("ExtendedMath::Map")) OR (jsw90N1430994 = jr90str("ExtendedMath::this.gdUtil.Map")) THEN
                    IF TRUE THEN
                        l90numbers := jr90newDoubleArray(5);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90end := jm90length9009090h9090cString(l90arg);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90index := 4;
                        WHILE (l90index >= 0) DO
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90start := GDInstructionOperands9090s90operator9029090hTT(jm90substring9029090hII9090cString(l90arg, 0, l90end), jr90str(","));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90numbers.a[l90index] := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, (l90start + 1), l90end));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90end := l90start;
                            l90index := l90index - 1;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (l90numbers.a[2] = l90numbers.a[1]) THEN
                            RETURN l90numbers.a[3];
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN (l90numbers.a[3] + ((((l90numbers.a[0] - l90numbers.a[1])) * ((l90numbers.a[4] - l90numbers.a[3]))) / ((l90numbers.a[2] - l90numbers.a[1]))));
                    END;
                ELSIF (jsw90N1430994 = jr90str("RandomFloat")) THEN
                    RETURN jr90d(jm90RandomFloat9019090hD9090cGDUtil(this.f90util, GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N1430994 = jr90str("RandomFloatInRange")) THEN
                    l90floatComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jr90d(jm90RandomFloatInRange9029090hDD9090cGDUtil(this.f90util, GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90floatComma)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90floatComma + 1)))));
                ELSIF (jsw90N1430994 = jr90str("RandomInRange")) THEN
                    l90comma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jr90d(jm90RandomInRange9029090hII9090cGDUtil(this.f90util, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90comma))), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90comma + 1))))));
                ELSIF (jsw90N1430994 = jr90str("Random")) THEN
                    RETURN jm90Random9019090hI9090cGDUtil(this.f90util, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N1430994 = jr90str("DialogueTree::OptionsCount")) OR (jsw90N1430994 = jr90str("DialogueTree::this.gdUtil.OptionsCount")) THEN
                    RETURN jr90d(jm90optionCount9009090h9090cGDDialogueTree(jgetf90dialogue9090cGDInstructionState(this.f90state)));
                ELSIF (jsw90N1430994 = jr90str("AngleDifference")) THEN
                    l90angleSeparator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN Math9090s90IEEEremainder9029090hDD((GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90angleSeparator)) - GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90angleSeparator + 1)))), 360.0D0);
                ELSIF (jsw90N1430994 = jr90str("exp")) THEN
                    RETURN Math9090s90exp9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("abs")) THEN
                    RETURN Math9090s90abs9019090hD(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("MousePointerLock::MovementX")) OR (jsw90N1430994 = jr90str("MousePointerLock::this.gdUtil.MovementX")) OR (jsw90N1430994 = jr90str("MousePointerLock::MovementY")) OR (jsw90N1430994 = jr90str("MousePointerLock::this.gdUtil.MovementY")) THEN
                    jm90hover9029090hII9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state), jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jif90N155318();
                ELSIF (jsw90N1430994 = jr90str("MousePointerLock::TouchSpeedFactor")) OR (jsw90N1430994 = jr90str("MousePointerLock::this.gdUtil.TouchSpeedFactor")) THEN
                    RETURN jgetf90touchSpeed9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state));
                ELSIF (jsw90N1430994 = jr90str("MousePointerLock::TouchX")) OR (jsw90N1430994 = jr90str("MousePointerLock::this.gdUtil.TouchX")) OR (jsw90N1430994 = jr90str("MousePointerLock::TouchY")) OR (jsw90N1430994 = jr90str("MousePointerLock::this.gdUtil.TouchY")) THEN
                    RETURN jr90d(jm90touchCoordinate9029090hIU9090cGDInstructionState(this.f90state, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)), jm90endsWith9019090hT9090cString(l90function, jr90str("TouchX"))));
                ELSIF (jsw90N1430994 = jr90str("WithThreeJS::this.gdUtil.CameraAngle")) THEN
                    l90axis := GDInstructionOperands9090u90text9019090hT(this.jself, l90arg);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF jm90equals9019090hT9090cString(jr90str("X"), l90axis) THEN
                        RETURN (-Math9090s90IEEEremainder9029090hDI(jgetf90cameraPitch9090cGDInstructionState(this.f90state), 360));
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF jm90equals9019090hT9090cString(jr90str("Y"), l90axis) THEN
                        RETURN Math9090s90IEEEremainder9029090hDI(jgetf90cameraYaw9090cGDInstructionState(this.f90state), 360);
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    jr90throw(UnsupportedOperationException9090new9019090hT(jr90concat(jr90str("Camera axis "), l90axis)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                ELSIF (jsw90N1430994 = jr90str("TimerElapsedTime")) THEN
                    RETURN jm90timerSeconds9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("Raycaster3D::IntersectionX")) OR (jsw90N1430994 = jr90str("Raycaster3D::this.gdUtil.IntersectionX")) THEN
                    RETURN jgetf90intersectionX9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N1430994 = jr90str("Raycaster3D::IntersectionY")) OR (jsw90N1430994 = jr90str("Raycaster3D::this.gdUtil.IntersectionY")) THEN
                    RETURN jgetf90intersectionY9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N1430994 = jr90str("ColorConversion::Hue")) OR (jsw90N1430994 = jr90str("ColorConversion::this.gdUtil.Hue")) THEN
                    RETURN (jgetf90hue9090cHsl(Hsl9090new9019090hI(GDInstruction9090s90tintColor9019090hO(GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)))) * jr90d(360.0D0));
                ELSIF (jsw90N1430994 = jr90str("ColorConversion::Saturation")) OR (jsw90N1430994 = jr90str("ColorConversion::this.gdUtil.Saturation")) THEN
                    RETURN (jgetf90saturation9090cHsl(Hsl9090new9019090hI(GDInstruction9090s90tintColor9019090hO(GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)))) * jr90d(100.0D0));
                ELSIF (jsw90N1430994 = jr90str("ColorConversion::Lightness")) OR (jsw90N1430994 = jr90str("ColorConversion::this.gdUtil.Lightness")) THEN
                    RETURN (jgetf90lightness9090cHsl(Hsl9090new9019090hI(GDInstruction9090s90tintColor9019090hO(GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)))) * jr90d(100.0D0));
                ELSIF (jsw90N1430994 = jr90str("LinkTools::CostSum")) OR (jsw90N1430994 = jr90str("LinkTools::this.gdUtil.CostSum")) THEN
                    GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90trim9009090h9090cString(l90arg), this.f90other);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                        RETURN 0.0D0;
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other)), GDLinkedGrid9090sget90DISTANCE());
                ELSIF (jsw90N1430994 = jr90str("FPS::FPS")) OR (jsw90N1430994 = jr90str("FPS::PreciseFPS")) THEN
                    RETURN jm90frameRate9009090h9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N1430994 = jr90str("TimeDelta")) THEN
                    RETURN jm90TimeDelta9009090h9090cGDUtil(this.f90util);
                ELSIF (jsw90N1430994 = jr90str("SoundChannelVolume")) OR (jsw90N1430994 = jr90str("MusicChannelVolume")) THEN
                    IF TRUE THEN
                        l90volumeChannel := jm90get9019090hI((jif90N1567099()), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN jif90N156836();
                    END;
                ELSIF (jsw90N1430994 = jr90str("MusicChannelPlayingOffset")) THEN
                    l90music := jm90get9019090hI9090cHashMap(jgetf90musicChannels9090cGDGlobals(this.f90game), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jif90N157021();
                ELSIF (jsw90N1430994 = jr90str("TimeFromStart")) THEN
                    RETURN (jr90d(jr90d(jm90sceneTime9009090h9090cGDInstructionState(this.f90state))) * 0.001D0);
                ELSIF (jsw90N1430994 = jr90str("TimeScale")) THEN
                    RETURN jgetf90timeScale9090cGDInstructionState(this.f90state);
                ELSIF (jsw90N1430994 = jr90str("LayerTimeScale")) THEN
                    RETURN jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cHashMap(jgetf90layerTimeScale9090cGDInstructionState(this.f90state), GDInstructionOperands9090u90text9019090hT(this.jself, l90arg), 1.0D0));
                ELSIF (jsw90N1430994 = jr90str("Time")) THEN
                    RETURN jr90d(jm90Time9019090hO9090cGDUtil(this.f90util, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N1430994 = jr90str("CameraZoom")) THEN
                    RETURN jm90cameraZoom9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg));
                ELSIF (jsw90N1430994 = jr90str("CameraX")) OR (jsw90N1430994 = jr90str("CameraCenterX")) THEN
                    RETURN (jr90d(jr90d(jm90cameraLeft9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg)))) + (jr90d(jr90d(jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util))) / 2.0D0));
                ELSIF (jsw90N1430994 = jr90str("CameraY")) OR (jsw90N1430994 = jr90str("CameraCenterY")) THEN
                    RETURN (jr90d(jr90d(jm90cameraTop9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg)))) + (jr90d(jr90d(jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util))) / 2.0D0));
                ELSIF (jsw90N1430994 = jr90str("CameraRotation")) OR (jsw90N1430994 = jr90str("VueRotation")) OR (jsw90N1430994 = jr90str("CameraAngle")) THEN
                    RETURN jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cHashMap(jgetf90cameraAngles9090cGDInstructionState(this.f90state), GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg), 0.0D0));
                ELSIF (jsw90N1430994 = jr90str("CameraBorderLeft")) THEN
                    RETURN jr90d(jm90cameraLeft9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N1430994 = jr90str("CameraBorderTop")) THEN
                    RETURN jr90d(jm90cameraTop9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg)));
                ELSIF (jsw90N1430994 = jr90str("CameraBorderRight")) THEN
                    RETURN jr90d((jm90cameraLeft9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg)) + jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util)));
                ELSIF (jsw90N1430994 = jr90str("CameraBorderBottom")) THEN
                    RETURN jr90d((jm90cameraTop9019090hO9090cGDInstructionState(this.f90state, GDInstructionOperands9090u90cameraLayer9019090hT(this.jself, l90arg)) + jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util)));
                ELSIF (jsw90N1430994 = jr90str("ArrayTools::IndexOf")) OR (jsw90N1430994 = jr90str("ArrayTools::this.gdUtil.IndexOf")) THEN
                    l90splitAt := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF (l90splitAt < 0) THEN
                        RETURN jr90d((-1));
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90sourceName := GDInstructionOperands9090s90path9019090hT(jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90arg, 0, l90splitAt)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90items := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstructionOperands9090u90scope9019090hT(this.jself, l90sourceName), l90sourceName);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF (~jm90isArray9009090h(jr90classOf(l90items))) THEN
                        RETURN jr90d((-1));
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90sought := GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90splitAt + 1)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90at := 0;
                    WHILE (l90at < Array9090s90getLength9019090hO(l90items)) DO
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90item90j1 := Array9090s90get9029090hOI(l90items, l90at);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jisa90Number(l90item90j1) & (jm90doubleValue9009090h9090cNumber((jcast90Number(l90item90j1))) = l90sought)) THEN
                            RETURN jr90d(l90at);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90at := l90at + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN jr90d((-1));
                ELSIF (jsw90N1430994 = jr90str("Inventory::Count")) OR (jsw90N1430994 = jr90str("Inventories::ItemCount")) OR (jsw90N1430994 = jr90str("Inventories::this.gdUtil.ItemCount")) OR (jsw90N1430994 = jr90str("Inventories::ItemCapacity")) OR (jsw90N1430994 = jr90str("Inventories::this.gdUtil.ItemCapacity")) THEN
                    l90separator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF (l90separator < 0) THEN
                        RETURN 0.0D0;
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90inventoryName := GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90separator));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90itemName := GDInstructionOperands9090u90text9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90separator + 1)));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF jm90isEmpty9009090h9090cString(l90itemName) THEN
                        RETURN 0.0D0;
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, this.f90scene, jr90concat(jr90concat(jr90concat(jr90concat(jr90str("Inventories."), l90inventoryName), jr90str(".")), l90itemName), (jif90N1599141())));
                ELSIF (jsw90N1430994 = jr90str("SceneInstancesCount")) THEN
                    RETURN jr90d(GDInstructionOperands9090u90countInstances9029090hTZ(this.jself, GDInstructionOperands9090s90path9019090hT(l90arg), FALSE));
                ELSIF (jsw90N1430994 = jr90str("PickedInstancesCount")) THEN
                    RETURN jr90d(GDInstructionOperands9090u90countInstances9029090hTZ(this.jself, GDInstructionOperands9090s90path9019090hT(l90arg), TRUE));
                ELSIF (jsw90N1430994 = jr90str("VariableChildCount")) THEN
                    RETURN jr90d(jm90count9029090hOO9090cGDInstructionVariables(this.f90variables, GDInstructionOperands9090u90scope9019090hT(this.jself, l90arg), jif90N1599372()));
                ELSIF (jsw90N1430994 = jr90str("GlobalVariableChildCount")) THEN
                    RETURN jr90d(jm90count9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, GDInstructionOperands9090s90path9019090hT(l90arg)));
                ELSE
                    l90dot := jm90indexOf9019090hC9090cString(l90function, 46);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF (l90dot > 0) THEN
                        l90name := jm90substring9029090hII9090cString(l90function, 0, l90dot);
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90method := jm90substring9019090hI9090cString(l90function, (l90dot + 1));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        
                        IF ((this.f90selected < jm90size9009090h9090cArrayList(this.f90selection)) & jm90equals9019090hU9090cString(l90name, jgetf90name(jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected))))) THEN
                            l90layer := jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        ELSE
                            GDInstructionOperands9090u90collect9029090hTO(this.jself, l90name, this.f90other);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                                RETURN 0.0D0;
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90layer := GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        l90behaviorSeparator := jm90indexOf9019090hT9090cString(l90method, jr90str("::"));
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jgetf90dialogueBox9090cGDGameLayer(l90layer) # GDDialogueBox9090sget90EMPTY()) THEN
                            IF jm90equals9019090hT9090cString(l90method, jr90str("LineCount")) THEN
                                RETURN jr90d(jm90lineCount9009090h9090cGDDialogueBox(jgetf90dialogueBox9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(l90method, jr90str("CurrentLineIndex")) THEN
                                RETURN jr90d(jm90lineIndex9009090h9090cGDDialogueBox(jgetf90dialogueBox9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF ((jgetf90weaponHud9090cGDGameLayer(l90layer) # GDWeaponHud9090sget90EMPTY()) & jm90equals9019090hT9090cString(l90method, jr90str("ActiveSlot"))) THEN
                            RETURN jm90selected9009090h9090cGDWeaponHud(jgetf90weaponHud9090cGDGameLayer(l90layer));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90startsWith9019090hT9090cString(l90method, jr90str("FireBullet::")) THEN
                            l90stat := GDInstructionOperands9090s90term9019090hT(jm90substring9019090hI9090cString(l90method, jm90length9009090h9090cString(jr90str("FireBullet::"))));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(l90stat, jr90str("ReloadTimeLeft")) THEN
                                RETURN Math9090s90max9029090hID(0, (GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), jr90str("__behavior.FireBullet.ReloadDuration")) - jm90readObjectTimer9029090hOT9090cGDInstructionState(this.f90state, l90layer, jr90str("__FireBullet.ReloadingTimer"))));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (((jm90equals9019090hT9090cString(l90stat, jr90str("ShotsPerReload")) OR jm90equals9019090hT9090cString(l90stat, jr90str("ShotsBeforeNextReload"))) OR jm90equals9019090hT9090cString(l90stat, jr90str("AmmoQuantity"))) OR jm90equals9019090hT9090cString(l90stat, jr90str("ReloadDuration"))) THEN
                                RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), jr90concat(jr90str("__behavior.FireBullet."), l90stat));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jgetf90upgradePicker9090cGDGameLayer(l90layer) # GDUpgradePicker9090sget90EMPTY()) THEN
                            IF (jm90equals9019090hT9090cString(l90method, jr90str("RerollCount")) OR jm90equals9019090hT9090cString(l90method, jr90str("this.gdUtil.RerollCount"))) THEN
                                RETURN jr90d(jgetf90rerolls9090cGDUpgradePicker(jgetf90upgradePicker9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (jm90equals9019090hT9090cString(l90method, jr90str("CardCount")) OR jm90equals9019090hT9090cString(l90method, jr90str("this.gdUtil.CardCount"))) THEN
                                RETURN jr90d(jm90count9009090h9090cGDUpgradePicker(jgetf90upgradePicker9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90startsWith9019090hT9090cString(l90method, jr90str("PlayingCard::")) THEN
                            RETURN GDInstructionOperands9090u90behaviorValue9039090hOTT(this.jself, l90layer, l90function, l90arg);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (((l90behaviorSeparator > 0) & jm90endsWith9019090hT9090cString(l90method, jr90str("Id"))) & jm90isEmpty9009090h9090cString(l90arg)) THEN
                            l90behavior := jm90substring9029090hII9090cString(l90method, 0, (l90behaviorSeparator + 2));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90property := GDInstructionOperands9090s90term9019090hT(jm90substring9019090hI9090cString(l90method, (l90behaviorSeparator + 2)));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), jr90concat(l90behavior, l90property));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(l90method, jr90str("TweenBehavior::Progress")) OR jm90equals9019090hT9090cString(l90method, jr90str("TweenBehavior::this.gdUtil.Progress"))) THEN
                            RETURN jm90progress9039090hOOJ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg), jm90sceneTime9009090h9090cGDInstructionState(this.f90state));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF ((jm90equals9019090hT9090cString(jr90str("JoystickAngle"), l90method) OR jm90equals9019090hT9090cString(jr90str("JoystickForce"), l90method)) OR jm90equals9019090hT9090cString(jr90str("StickAngle"), l90method)) THEN
                            RETURN jm90joystick9029090hOZ9090cGDInstructionState(this.f90state, l90layer, (~jm90equals9019090hT9090cString(jr90str("JoystickForce"), l90method)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(jr90str("StickForce"), l90method) & jisa90SoftJoystickInterface(jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
                            RETURN jm90joystick9029090hOZ9090cGDInstructionState(this.f90state, l90layer, FALSE);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(l90method, jr90str("PlatformerObject::MaxSpeed")) OR jm90equals9019090hT9090cString(l90method, jr90str("PlatformerObject::this.gdUtil.MaxSpeed"))) THEN
                            RETURN jm90maximumSpeed9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90startsWith9019090hT9090cString(l90method, jr90str("PlatformerObject::")) THEN
                            l90setting := jm90replace9029090hTT9090cString(jm90substring9019090hI9090cString(l90method, (l90behaviorSeparator + 2)), jr90str("this.gdUtil."), jr90str(""));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            jswcont90N1620599 := FALSE;
                            jsw90N1620599 := l90setting;
                            LOOP
                                IF FALSE THEN
                                ELSIF (jsw90N1620599 = jr90str("Gravity")) THEN
                                    RETURN jm90gravity9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                                ELSIF (jsw90N1620599 = jr90str("MaxFallingSpeed")) THEN
                                    RETURN jm90maxFall9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                                ELSIF (jsw90N1620599 = jr90str("JumpSustainTime")) THEN
                                    RETURN jm90sustain9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                                ELSIF (jsw90N1620599 = jr90str("JumpSpeed")) THEN
                                    RETURN jm90jumpSpeed9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                                END;
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                                EXIT;
                            END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90startsWith9019090hT9090cString(l90method, jr90str("PlatformerEvaluator::")) THEN
                            l90measurement := jm90replace9029090hTT9090cString(jm90substring9019090hI9090cString(l90method, (l90behaviorSeparator + 2)), jr90str("this.gdUtil."), jr90str(""));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90jumpSeparator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (jm90equals9019090hT9090cString(l90measurement, jr90str("JumpPeakY")) OR jm90equals9019090hT9090cString(l90measurement, jr90str("JumpPeakTime"))) THEN
                                RETURN jm90evaluateJump9049090hOTID9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, l90measurement, 0, GDInstructionOperands9090u90number9019090hT(this.jself, l90arg));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF ((l90jumpSeparator >= 0) & (((jm90equals9019090hT9090cString(l90measurement, jr90str("JumpY")) OR jm90equals9019090hT9090cString(l90measurement, jr90str("JumpUpTime"))) OR jm90equals9019090hT9090cString(l90measurement, jr90str("JumpDownTime"))))) THEN
                                RETURN jm90evaluateJump9049090hOTDD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, l90measurement, GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90jumpSeparator)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90jumpSeparator + 1))));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90endsWith9019090hT9090cString(l90method, jr90str("::CurrentSpeed")) OR jm90endsWith9019090hT9090cString(l90method, jr90str("::this.gdUtil.CurrentSpeed"))) THEN
                            RETURN jm90horizontalSpeed9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90startsWith9019090hT9090cString(l90method, jr90str("Physics2::")) OR jm90startsWith9019090hT9090cString(l90method, jr90str("Physics2Behavior::"))) THEN
                            l90property := jm90replace9029090hTT9090cString(jm90substring9019090hI9090cString(l90method, (jm90indexOf9019090hT9090cString(l90method, jr90str("::")) + 2)), jr90str("this.gdUtil."), jr90str(""));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(l90property, jr90str("TimeScale")) THEN
                                RETURN jm90timeScale9009090h9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (jm90contains9019090hT9090cString(l90property, jr90str("Joint")) & (~jm90equals9019090hT9090cString(l90property, jr90str("JointReactionForce")))) THEN
                                RETURN jm90jointValue9029090hTI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90property, jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(l90property, jr90str("Mass")) THEN
                                RETURN jm90mass9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer);
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(l90property, jr90str("MassCenterX")) THEN
                                RETURN jm90massCenter9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, TRUE);
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(l90property, jr90str("MassCenterY")) THEN
                                RETURN jm90massCenter9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, FALSE);
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(l90property, jr90str("LinearVelocityAngle")) THEN
                                IF (~jm90ready9009090h9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state))) THEN
                                    RETURN 0.0D0;
                                END;
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                                RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(jm90velocity9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, FALSE), jm90velocity9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, TRUE)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (jm90equals9019090hT9090cString(l90property, jr90str("LinearVelocity")) OR jm90equals9019090hT9090cString(l90property, jr90str("LinearVelocityLength"))) THEN
                                IF (~jm90ready9009090h9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state))) THEN
                                    RETURN 0.0D0;
                                END;
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                                RETURN Math9090s90hypot9029090hDD(jm90velocity9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, TRUE), jm90velocity9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, FALSE));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (jm90equals9019090hT9090cString(l90property, jr90str("LinearVelocityX")) OR jm90equals9019090hT9090cString(l90property, jr90str("LinearVelocityY"))) THEN
                                IF jm90ready9009090h9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state)) THEN
                                    RETURN jm90velocity9029090hOU9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, jm90endsWith9019090hT9090cString(l90property, jr90str("X")));
                                END;
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90endsWith9019090hT9090cString(l90method, jr90str("::JointReactionForce")) OR jm90endsWith9019090hT9090cString(l90method, jr90str("::this.gdUtil.JointReactionForce"))) THEN
                            RETURN jm90reactionForce9019090hI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, l90arg)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90startsWith9019090hT9090cString(l90method, jr90str("RectangleMovement::")) THEN
                            RETURN jm90value9019090hT9090cGDRectanglePath(jgetf90rectanglePath9090cGDGameLayer(l90layer), jm90replace9029090hTT9090cString(jm90substring9019090hI9090cString(l90method, (jm90lastIndexOf9019090hC9090cString(l90method, 58) + 1)), jr90str("this.gdUtil."), jr90str("")));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90startsWith9019090hT9090cString(l90method, jr90str("SpeedPathMovement::")) & jm90endsWith9019090hT9090cString(l90method, jr90str("MovementAngle"))) THEN
                            RETURN jm90angle9019090hO9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90startsWith9019090hT9090cString(l90method, jr90str("SpeedPathMovement::")) & jm90endsWith9019090hT9090cString(l90method, jr90str("Speed"))) THEN
                            RETURN jm90speed9019090hO9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(jr90str("TopDownMovement::Angle"), l90method) OR jm90equals9019090hT9090cString(jr90str("TopDownMovement::this.gdUtil.Angle"), l90method)) THEN
                            RETURN jm90angle9019090hO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(l90method, jr90str("Territory::Completion")) OR jm90equals9019090hT9090cString(l90method, jr90str("Territory::this.gdUtil.Completion"))) THEN
                            RETURN jr90d(jm90completion9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90startsWith9019090hT9090cString(l90method, jr90str("MarchingSquaresBehavior::")) THEN
                            l90fieldMethod := GDInstructionOperands9090s90term9019090hT(jm90substring9019090hI9090cString(l90method, (jm90indexOf9019090hT9090cString(l90method, jr90str("::")) + 2)));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("CellWidth"), l90fieldMethod) THEN
                                RETURN jm90cellWidth9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("CellHeight"), l90fieldMethod) THEN
                                RETURN jm90cellHeight9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("ContourThreshold"), l90fieldMethod) THEN
                                RETURN jm90threshold9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("DimensionX"), l90fieldMethod) THEN
                                RETURN jr90d(jm90columns9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("DimensionY"), l90fieldMethod) THEN
                                RETURN jr90d(jm90rows9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (jm90equals9019090hT9090cString(jr90str("AreaLeft"), l90fieldMethod) OR jm90equals9019090hT9090cString(jr90str("AreaTop"), l90fieldMethod)) THEN
                                RETURN 0.0D0;
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("AreaRight"), l90fieldMethod) THEN
                                RETURN jr90d(jm90width9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("AreaBottom"), l90fieldMethod) THEN
                                RETURN jr90d(jm90height9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF ((jm90equals9019090hT9090cString(jr90str("NormalX"), l90fieldMethod) OR jm90equals9019090hT9090cString(jr90str("NormalY"), l90fieldMethod)) OR jm90equals9019090hT9090cString(jr90str("NormalZ"), l90fieldMethod)) THEN
                                l90normalSeparator := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                                RETURN jm90normal9039090hDDI9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90normalSeparator)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90normalSeparator + 1))), (jm90charAt9019090hI9090cString(l90fieldMethod, 6) - 88));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90equals9019090hT9090cString(jr90str("FieldValue"), l90fieldMethod) THEN
                                l90pointComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                                IF jr90exc # NIL THEN RETURN 0.0 END;
                                RETURN jm90valueAt9029090hDD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90pointComma)), GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90pointComma + 1))));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF ((jm90contains9019090hT9090cString(l90method, jr90str("::")) & (~jm90startsWith9019090hT9090cString(l90method, jr90str("DraggableSliderControl::")))) & (~jm90startsWith9019090hT9090cString(l90method, jr90str("Physics2::this.gdUtil.LinearVelocity")))) THEN
                            RETURN GDInstructionOperands9090u90behaviorValue9039090hOTT(this.jself, l90layer, l90function, l90arg);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(l90method, jr90str("Charges")) OR jm90equals9019090hT9090cString(l90method, jr90str("this.gdUtil.Charges"))) THEN
                            RETURN jr90d(jm90charges9019090hO9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer), GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("ForceLength")) THEN
                            RETURN jm90speed9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(l90method, jr90str("ForceX")) OR jm90equals9019090hT9090cString(l90method, jr90str("ForceY"))) THEN
                            RETURN jm90component9039090hOZJ9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, jm90equals9019090hT9090cString(l90method, jr90str("ForceX")), jm90frameIndex9009090h9090cGDInstructionState(this.f90state));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("ForceAngle")) THEN
                            RETURN jm90angle9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("ObjectTimerElapsedTime")) THEN
                            RETURN jm90readObjectTimer9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstructionOperands9090u90text9019090hT(this.jself, l90arg));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("AngleToObject")) THEN
                            GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90trim9009090h9090cString(l90arg), this.f90other);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                                RETURN 0.0D0;
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90center90j1 := jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hII((jm90CenterY9009090h9090cGDObject(l90center90j1) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))), (jm90CenterX9009090h9090cGDObject(l90center90j1) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("AngleToPosition")) THEN
                            l90angleSeparatorForPoint := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD((GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90angleSeparatorForPoint + 1))) - jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))), (GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90angleSeparatorForPoint)) - jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))))));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("VariableChildCount")) THEN
                            RETURN jr90d(jm90count9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstructionOperands9090s90path9019090hT(l90arg)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("Sprite")) THEN
                            RETURN jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDGameLayer(l90layer));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("XOffset")) THEN
                            RETURN jgetf90textureOffsetX9090cGDGameLayer(l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("YOffset")) THEN
                            RETURN jgetf90textureOffsetY9090cGDGameLayer(l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("ClaimedReward")) THEN
                            RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), jr90str("ClaimedAmount"));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("ActiveSlot")) THEN
                            RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), jr90str("ActiveSlotNum"));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(l90method, jr90str("Variable")) THEN
                            RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), l90arg);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(jr90str("Physics2::this.gdUtil.LinearVelocityX"), l90method) THEN
                            RETURN jr90d(jm90isMovingX9009090h9090cGDGameLayer(l90layer));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(jr90str("Physics2::this.gdUtil.LinearVelocityY"), l90method) THEN
                            RETURN jr90d(jm90isMovingY9009090h9090cGDGameLayer(l90layer));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(jr90str("DistanceToPosition"), l90method) THEN
                            l90distanceComma := GDInstructionOperands9090s90operator9029090hTT(l90arg, jr90str(","));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            RETURN Math9090s90hypot9029090hDD((GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90arg, 0, l90distanceComma)) - jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))), (GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9019090hI9090cString(l90arg, (l90distanceComma + 1))) - jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(jr90str("Distance"), l90method) THEN
                            GDInstructionOperands9090u90collect9029090hTO(this.jself, l90arg, this.f90other);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF jm90isEmpty9009090h9090cArrayList(this.f90other) THEN
                                RETURN 0.0D0;
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90target90j2 := jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(this.f90other, 0));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            RETURN Math9090s90hypot9029090hII((jm90CenterX9009090h9090cGDObject(l90target90j2) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))), (jm90CenterY9009090h9090cGDObject(l90target90j2) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(jr90str("ChosenLevel"), l90method) THEN
                            RETURN jr90d(jgetf90chosen9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(jr90str("ItemLevel"), l90method) THEN
                            RETURN jr90d(jm90level9019090hO9090cGDShopDialog(jgetf90shop9090cGDGameLayer(l90layer), GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF jm90equals9019090hT9090cString(jr90str("Money"), l90method) THEN
                            RETURN jr90d(jm90money9019090hO9090cGDShopDialog(jgetf90shop9090cGDGameLayer(l90layer), GDInstructionOperands9090u90text9019090hT(this.jself, l90arg)));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(jr90str("Scale::Value"), l90method) OR jm90equals9019090hT9090cString(jr90str("Scale::this.gdUtil.Value"), l90method)) THEN
                            RETURN jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(jr90str("Value"), l90method) OR jm90equals9019090hT9090cString(jr90str("this.gdUtil.Value"), l90method)) THEN
                            RETURN jm90get9019090hO9090cGDPanelControls(jgetf90panelControls9090cGDInstructionState(this.f90state), l90layer);
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(jr90str("DraggableSliderControl::this.gdUtil.Value"), l90method) OR jm90equals9019090hT9090cString(jr90str("DraggableSliderControl::Value"), l90method)) THEN
                            RETURN jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cWeakHashMap(jgetf90sliderValues9090cGDInstructionState(this.f90state), l90layer, 0.0D0));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF ((((jm90equals9019090hT9090cString(jr90str("PointX"), l90method) OR jm90equals9019090hT9090cString(jr90str("PointY"), l90method))) & jm90hasPhysics9009090h9090cGDInstructionState(this.f90state)) & jm90hasAnchor9029090hOT9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstructionOperands9090s90path9019090hT(GDInstructionOperands9090s90unquote9019090hT(l90arg)))) THEN
                            RETURN jm90anchorValue9039090hOTZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstructionOperands9090s90path9019090hT(GDInstructionOperands9090s90unquote9019090hT(l90arg)), jm90equals9019090hT9090cString(jr90str("PointX"), l90method));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        IF (jm90equals9019090hT9090cString(jr90str("PointX"), l90method) OR jm90equals9019090hT9090cString(jr90str("PointY"), l90method)) THEN
                            l90horizontal := jm90equals9019090hT9090cString(jr90str("PointX"), l90method);
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90point := GDInstructionOperands9090s90path9019090hT(GDInstructionOperands9090s90unquote9019090hT(l90arg));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            IF (jm90hasOffsetOrigin9029090hOT9090cGDInstructionState(this.f90state, jgetf90gdObject9090cGDGameLayer(l90layer), l90point) & (~jm90usesLayerBounds9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer))) THEN
                                RETURN jr90d(jm90spriteWorldPoint9039090hOTZ9090cGDInstructionState(this.f90state, jgetf90gdObject9090cGDGameLayer(l90layer), l90point, l90horizontal));
                            END;
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90coordinate := jm90pointOffset9049090hOTII9090cGDInstructionState(this.f90state, l90layer, l90point, jif90N1699683(), jif90N1699703());
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90scale := jif90N16997699();
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90offset := Math9090s90round9019090hF((Math9090s90abs9019090hF(l90scale) * jr90d2f(jr90d(l90coordinate))));
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            l90dimension := jif90N16999948();
                            IF jr90exc # NIL THEN RETURN 0.0 END;
                            RETURN jr90d(((jif90N170030()) + (jif90N170078())));
                        END;
                        IF jr90exc # NIL THEN RETURN 0.0 END;
                        RETURN GDInstructionOperands9090u90expressionProperty9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), l90method);
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                EXIT;
            END;
            jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unsupported numeric expression "), l90expression)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90expression) THEN
            RETURN Double9090s90parseDouble9019090hT(jm90toString9009090h9090cObject(jm90get9019090hT9090cHashMap(this.f90arguments, l90expression)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90containsKey9019090hT9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90expression) THEN
            RETURN jm90doubleValue9009090h9090cNumber(jm90get9019090hT9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90expression));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90arrayStart := jm90indexOf9019090hC9090cString(l90expression, 91);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90arrayEnd := jm90indexOf9029090hTI9090cString(l90expression, jr90str("]."), (l90arrayStart + 1));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (((l90arrayStart > 0) & (l90arrayEnd > l90arrayStart)) & (~jm90isEmpty9009090h9090cHashMap(jgetf90structureStrings9090cGDInstructionState(this.f90state)))) THEN
            l90arrayName := GDInstructionOperands9090s90path9019090hT(jm90substring9029090hII9090cString(l90expression, 0, l90arrayStart));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90item90j2 := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, (l90arrayStart + 1), l90arrayEnd)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90key := jr90concat(jr90concat(jr90concat(l90arrayName, jr90strC(91)), jr90strI(l90item90j2)), jm90substring9019090hI9090cString(l90expression, l90arrayEnd));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90containsKey9019090hT9090cHashMap(jgetf90structureStrings9090cGDInstructionState(this.f90state), l90key) THEN
                l90valueText := jm90get9019090hT9090cHashMap(jgetf90structureStrings9090cGDInstructionState(this.f90state), l90key);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                RETURN jif90N171023();
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90dot := jm90indexOf9019090hC9090cString(l90expression, 46);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90dot > 0) & (~jm90startsWith9019090hT9090cString(l90expression, jr90str("this.")))) THEN
            GDInstructionOperands9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90expression, 0, l90dot), this.f90other);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (~jm90isEmpty9009090h9090cArrayList(this.f90other)) THEN
                l90owner90j1 := jgetf90gdObject9090cGDGameLayer(GDInstructionOperands9090u90sourceLayer9019090hO(this.jself, this.f90other));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90path := jm90substring9019090hI9090cString(l90expression, (l90dot + 1));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90bracket := jm90indexOf9019090hC9090cString(l90path, 91);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF ((l90bracket > 0) & jm90endsWith9019090hT9090cString(l90path, jr90str("]"))) THEN
                    l90fieldName := jm90substring9029090hII9090cString(l90path, 0, l90bracket);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner90j1, l90fieldName)) THEN
                        RETURN 0.0D0;
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90array := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner90j1, l90fieldName);
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90index := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90path, (l90bracket + 1), (jm90length9009090h9090cString(l90path) - 1))));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    IF (((~jm90isArray9009090h(jr90classOf(l90array))) OR (l90index < 0)) OR (l90index >= Array9090s90getLength9019090hO(l90array))) THEN
                        RETURN 0.0D0;
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    RETURN Double9090s90parseDouble9019090hT(jm90toString9009090h(Array9090s90get9029090hOI(l90array, l90index)));
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, l90owner90j1, l90path);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90bracketStart := jm90indexOf9019090hC9090cString(l90expression, 91);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90bracketStart > 0) & jm90endsWith9019090hT9090cString(l90expression, jr90str("]"))) THEN
            l90container := jm90substring9029090hII9090cString(l90expression, 0, l90bracketStart);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90parent := GDInstructionOperands9090u90scope9019090hT(this.jself, l90container);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90field90j1 := GDInstructionOperands9090s90path9019090hT(l90container);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90parent, l90field90j1)) THEN
                RETURN 0.0D0;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90values := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90parent, l90field90j1);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF ((~jm90isArray9009090h(jr90classOf(l90values))) & jm90contains9019090hT9090cString(jm90substring9019090hI9090cString(l90expression, l90bracketStart), jr90str("."))) THEN
                RETURN GDInstructionOperands9090u90numericVariable9029090hOO(this.jself, l90parent, GDInstructionOperands9090u90structurePath9019090hT(this.jself, l90expression));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90nested := jm90indexOf9029090hTI9090cString(l90expression, jr90str("]["), (l90bracketStart + 1));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF ((l90nested > 0) & jr90isArray(l90values)) THEN
                l90row := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, (l90bracketStart + 1), l90nested)));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90col := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, (l90nested + 2), (jm90length9009090h9090cString(l90expression) - 1))));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90rows := jr90toObjArray(l90values);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF ((((l90row < 0) OR (l90row >= jr90alen(l90rows))) OR (l90col < 0)) OR (l90col >= jr90alen(jr90toObjArray(l90rows.a[l90row])))) THEN
                    RETURN 0.0D0;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                RETURN Double9090s90parseDouble9019090hT(l90rows.a[l90row](JObjArray).a[l90col]);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90index := jr90d2i(GDInstructionOperands9090u90number9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, (l90bracketStart + 1), (jm90length9009090h9090cString(l90expression) - 1))));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (((~jm90isArray9009090h(jr90classOf(l90values))) OR (l90index < 0)) OR (l90index >= Array9090s90getLength9019090hO(l90values))) THEN
                RETURN 0.0D0;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90entry := Array9090s90get9029090hOI(l90values, l90index);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (l90entry = NIL) THEN
                RETURN 0.0D0;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jisa90Number(l90entry) THEN
                RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(l90entry)));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN Double9090s90parseDouble9019090hT(jm90toString9009090h9090cObject(l90entry));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN GDInstructionOperands9090u90numericVariable9029090hOT(this.jself, GDInstructionOperands9090u90scope9019090hT(this.jself, l90expression), GDInstructionOperands9090s90path9019090hT(l90expression));
    RETURN 0.0D0;
END m90number9019090pT90rD;

(*jclass PositionFilter extends Object*)
(*jouter PositionFilter GDInstructionOperands static*)
TYPE
  PositionFilter* = POINTER TO PositionFilterDesc;
  PositionFilterDesc* = RECORD (ObjectDesc)
    f90target*: Object;
    f90horizontal*: BOOLEAN;
    f90op*: Object;
    f90threshold*: Object;
    f90inverted*: BOOLEAN;
  END;
VAR
  PositionFilter9090sinit: BOOLEAN;
PROCEDURE PositionFilter9090clinit*();
BEGIN
    IF PositionFilter9090sinit THEN RETURN END;
    PositionFilter9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END PositionFilter9090clinit;
PROCEDURE PositionFilter9090initFields*(this: PositionFilter);
BEGIN
END PositionFilter9090initFields;
PROCEDURE PositionFilter9090init9059090pTZTTZ*(this: PositionFilter; l90target: Object; l90horizontal: BOOLEAN; l90op: Object; l90threshold: Object; l90inverted: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    PositionFilter9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90target := l90target;
            this.f90horizontal := l90horizontal;
            this.f90op := l90op;
            this.f90threshold := l90threshold;
            this.f90inverted := l90inverted;
END PositionFilter9090init9059090pTZTTZ;
PROCEDURE PositionFilter9090new9059090pTZTTZ*(l90target: Object; l90horizontal: BOOLEAN; l90op: Object; l90threshold: Object; l90inverted: BOOLEAN): Object;
  VAR this: PositionFilter;
BEGIN
    PositionFilter9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    PositionFilter9090init9059090pTZTTZ(this, l90target, l90horizontal, l90op, l90threshold, l90inverted);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END PositionFilter9090new9059090pTZTTZ;

