(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDLinkedGrid extends Object*)
TYPE
  GDLinkedGrid* = POINTER TO GDLinkedGridDesc;
  GDLinkedGridDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDLinkedGrid9090sinit: BOOLEAN;
  GDLinkedGrid9090sv90DISTANCE*: Object;
PROCEDURE GDLinkedGrid9090sget90DISTANCE*(): Object; BEGIN GDLinkedGrid9090clinit(); RETURN GDLinkedGrid9090sv90DISTANCE END GDLinkedGrid9090sget90DISTANCE;
PROCEDURE GDLinkedGrid9090sset90DISTANCE*(v: Object): Object; BEGIN GDLinkedGrid9090clinit(); GDLinkedGrid9090sv90DISTANCE := v; RETURN v END GDLinkedGrid9090sset90DISTANCE;
PROCEDURE GDLinkedGrid9090clinit*();
BEGIN
    IF GDLinkedGrid9090sinit THEN RETURN END;
    GDLinkedGrid9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDLinkedGrid9090sv90DISTANCE := jr90str("__linkTools.weightSum");
    IF jr90exc # NIL THEN RETURN END;
END GDLinkedGrid9090clinit;
PROCEDURE GDLinkedGrid9090initFields*(this: GDLinkedGrid);
BEGIN
END GDLinkedGrid9090initFields;
PROCEDURE GDLinkedGrid9090init9009090p*(this: GDLinkedGrid);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLinkedGrid9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDLinkedGrid9090init9009090p;
PROCEDURE GDLinkedGrid9090new9009090p*(): Object;
  VAR this: GDLinkedGrid;
BEGIN
    GDLinkedGrid9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLinkedGrid9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLinkedGrid9090new9009090p;
(*jparams GDLinkedGrid__s_enqueue_2__pOO ArrayList,GDLinkedGrid_Node*)
PROCEDURE GDLinkedGrid9090s90enqueue9029090pOO*(l90open: Object; l90node: Object);
  VAR
    l90left: INTEGER;
    l90right: INTEGER;
    l90middle: INTEGER;
    l90current: Object;
BEGIN
    GDLinkedGrid9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90left := 0;
        l90right := jm90size9009090h9090cArrayList(l90open);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90left < l90right) DO
            IF jr90exc # NIL THEN RETURN END;
            l90middle := jr90idiv(((l90left + l90right)), 2);
            IF jr90exc # NIL THEN RETURN END;
            l90current := jm90get9019090hI9090cArrayList(l90open, l90middle);
            IF jr90exc # NIL THEN RETURN END;
            IF ((jgetf90cost9090cGDLinkedGrid90Node(l90current) < jgetf90cost9090cGDLinkedGrid90Node(l90node)) OR (((jgetf90cost9090cGDLinkedGrid90Node(l90current) = jgetf90cost9090cGDLinkedGrid90Node(l90node)) & (jgetf90depth9090cGDLinkedGrid90Node(l90current) < jgetf90depth9090cGDLinkedGrid90Node(l90node))))) THEN
                l90right := l90middle;
            ELSE
                l90left := (l90middle + 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9029090hIO9090cArrayList(l90open, l90left, l90node);
        IF jr90exc # NIL THEN RETURN END;
END GDLinkedGrid9090s90enqueue9029090pOO;
(*jparams GDLinkedGrid__s_pathAction_2__pOT GDInstruction,String*)
PROCEDURE GDLinkedGrid9090s90pathAction9029090pOT*(l90data: Object; l90operation: Object): BOOLEAN;
  VAR
    l90terrain: Object;
    l90destinations: Object;
    l90result: BOOLEAN;
    l90actor: Object;
    l90motion: Object;
BEGIN
    GDLinkedGrid9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 0), jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90terrain := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90destinations := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(l90operation, jr90str("MoveTo")) THEN
            jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2), l90terrain);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 3), l90destinations);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90result := FALSE;
        jr90setget(jgetf90selected9090cGDInstruction(l90data), 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        LOOP
            IF ~((jgetf90selected9090cGDInstruction(l90data) < jm90size9009090h9090cArrayList(jgetf90selection9090cGDInstruction(l90data)))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90actor := jm90get9019090hI9090cArrayList(jgetf90selection9090cGDInstruction(l90data), jgetf90selected9090cGDInstruction(l90data));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90actor) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(l90operation, jr90str("MoveTo")) THEN
                l90motion := GDLinkedGrid90Motion9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90route9059090hOOOOT9090cGDLinkedGrid90Motion(l90motion, l90data, l90actor, l90terrain, l90destinations, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 4))) THEN
                    jm90put9029090hOO9090cWeakHashMap(jgetf90linkMotion9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data)), l90actor, l90motion);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90result := TRUE;
                ELSE
                    jm90remove9019090hO9090cWeakHashMap(jgetf90linkMotion9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data)), l90actor);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90motion := jm90get9019090hO9090cWeakHashMap(jgetf90linkMotion9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data)), l90actor);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90motion = NIL) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(l90operation, jr90str("ForgetPath")) THEN
                jm90remove9019090hO9090cWeakHashMap(jgetf90linkMotion9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data)), l90actor);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90result := TRUE;
            ELSIF (((jm90equals9019090hT9090cString(l90operation, jr90str("HasReachedNode")) & jgetf90atNode9090cGDLinkedGrid90Motion(l90motion)) OR (jm90equals9019090hT9090cString(l90operation, jr90str("HasReachedDestination")) & jm90arrived9009090h9090cGDLinkedGrid90Motion(l90motion))) OR (jm90equals9019090hT9090cString(l90operation, jr90str("IsMoving")) & jm90moving9009090h9090cGDLinkedGrid90Motion(l90motion))) THEN
                l90result := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            jr90setget(jgetf90selected9090cGDInstruction(l90data), jgetf90selected9090cGDInstruction(l90data) + 1);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN l90result;
    RETURN FALSE;
END GDLinkedGrid9090s90pathAction9029090pOT;
(*jparams GDLinkedGrid__s_reach_3__pOIZ GDInstruction,_,_*)
PROCEDURE GDLinkedGrid9090s90reach9039090pOIZ*(l90data: Object; l90node90j1: INTEGER; l90weighted: BOOLEAN): BOOLEAN;
  VAR
    l90matches: Object;
    l90candidates: Object;
    l90layer: Object;
    l90available: Object;
    l90targets: Object;
    l90initial: Object;
    l90limit: LONGREAL;
    l90costClass: Object;
    l90maxDepth: LONGREAL;
    l90skipFirst: BOOLEAN;
    l90path90j1: Object;
    l90open: Object;
    l90start: LONGREAL;
    l90target90j1: Object;
    l90found: BOOLEAN;
    l90current: Object;
    l90links: Object;
    l90next90j1: Object;
    l90terrain90j1: LONGREAL;
    l90cost: LONGREAL;
    l90sum: LONGREAL;
    l90i: INTEGER;
    jfi90N996442: INTEGER;
    jfit90N996442: Object;
    jfi90N996643: INTEGER;
    jfit90N996643: Object;
    jfi90N997512: INTEGER;
    jfit90N997512: Object;
  PROCEDURE ^ jif90N9969958(): Object;
  PROCEDURE ^ jif90N997067(): INTEGER;
  PROCEDURE ^ jif90N997153(): INTEGER;
  PROCEDURE ^ jif90N997211(): LONGREAL;
  PROCEDURE ^ jif90N997568(): LONGREAL;
  PROCEDURE ^ jif90N998280(): LONGREAL;
  PROCEDURE ^ jif90N998377(): LONGREAL;
  PROCEDURE ^ jif90N998513(): LONGREAL;
  PROCEDURE jif90N9969958(): Object;
  BEGIN
    IF l90weighted THEN RETURN jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 3)) ELSE RETURN jr90str("") END;
  END jif90N9969958;
  PROCEDURE jif90N997067(): INTEGER;
  BEGIN
    IF l90weighted THEN RETURN 4 ELSE RETURN 3 END;
  END jif90N997067;
  PROCEDURE jif90N997153(): INTEGER;
  BEGIN
    IF l90weighted THEN RETURN 5 ELSE RETURN 4 END;
  END jif90N997153;
  PROCEDURE jif90N997211(): LONGREAL;
  BEGIN
    IF l90weighted THEN RETURN jm90n9019090hI9090cGDInstruction(l90data, 6) ELSE RETURN Integer9090sget90MAX90VALUE() END;
  END jif90N997211;
  PROCEDURE jif90N997568(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90initial) THEN RETURN 0 ELSE RETURN jm90numericVariable9029090hOT9090cGDInstruction(l90data, jgetf90gdObject9090cGDGameLayer(l90target90j1), l90initial) END;
  END jif90N997568;
  PROCEDURE jif90N998280(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90costClass) THEN RETURN 1 ELSE RETURN jm90numericVariable9029090hOT9090cGDInstruction(l90data, jgetf90gdObject9090cGDGameLayer(l90next90j1), l90path90j1) END;
  END jif90N998280;
  PROCEDURE jif90N998377(): LONGREAL;
  BEGIN
    IF ((l90terrain90j1 = jr90d(0.0D0)) OR l90weighted) THEN RETURN l90terrain90j1 ELSE RETURN 1 END;
  END jif90N998377;
  PROCEDURE jif90N998513(): LONGREAL;
  BEGIN
    IF (l90skipFirst & (jgetf90depth9090cGDLinkedGrid90Node(l90current) = 0)) THEN RETURN jgetf90cost9090cGDLinkedGrid90Node(l90current) ELSE RETURN (jgetf90cost9090cGDLinkedGrid90Node(l90current) + l90cost) END;
  END jif90N998513;
BEGIN
    GDLinkedGrid9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90matches := jm90picks9019090hI9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data), l90node90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90reset9009090h9090cGDInstanceSelection(l90matches);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90candidates := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collectScene9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1), l90candidates);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N996442 := jm90iterator9009090h(l90candidates);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N996442 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N996442) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N996442);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90consider9019090hO9090cGDInstanceSelection(l90matches, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1), l90candidates);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90available := IdentityHashMap9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N996643 := jm90iterator9009090h(l90candidates);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N996643 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N996643) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N996643);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) THEN
                jm90put9029090hOU9090cIdentityHashMap(l90available, l90layer, Boolean9090s90valueOf9019090hZ(TRUE));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        l90targets := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2), l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90isEmpty9009090h9090cArrayList(l90targets) OR jm90isEmpty9009090h9090cIdentityHashMap(l90available)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90initial := jif90N9969958();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90limit := jm90n9019090hI9090cGDInstruction(l90data, jif90N997067());
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90costClass := jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, jif90N997153()));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90maxDepth := jif90N997211();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90skipFirst := (l90weighted & ((jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), jm90p9019090hI9090cGDInstruction(l90data, 7)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("true"), jm90p9019090hI9090cGDInstruction(l90data, 7)))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90path90j1 := jr90concat(jr90str("linktools_Cost."), l90costClass);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90open := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N997512 := jm90iterator9009090h(l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N997512 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N997512) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90target90j1 := jm90next9009090h9090cIterator(jfit90N997512);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90target90j1) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90start := jif90N997568();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTD9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90data), jgetf90gdObject9090cGDGameLayer(l90target90j1), GDLinkedGrid9090sget90DISTANCE(), l90start);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDLinkedGrid9090s90enqueue9029090hOO(l90open, GDLinkedGrid90Node9090new9039090hODI(l90target90j1, l90start, 0));
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        l90found := FALSE;
        LOOP
            IF ~((~jm90isEmpty9009090h9090cArrayList(l90open))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90current := jm90remove9019090hI9090cArrayList(l90open, (jm90size9009090h9090cArrayList(l90open) - 1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jr90d(jgetf90depth9090cGDLinkedGrid90Node(l90current)) >= l90maxDepth) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90links := jgetf90linkedGDGameLayerList9090cGDGameLayer(jgetf90layer9090cGDLinkedGrid90Node(l90current));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := 0;
            LOOP
                IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90links))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                l90next90j1 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90links, l90i));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90containsKey9019090hO9090cIdentityHashMap(l90available, l90next90j1)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((~jm90isEmpty9009090h9090cString(l90costClass)) & (~jm90has9029090hOT9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90data), jgetf90gdObject9090cGDGameLayer(l90next90j1), l90path90j1))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90terrain90j1 := jif90N998280();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90cost := jif90N998377();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((jgetf90cost9090cGDLinkedGrid90Node(l90current) + l90cost) > l90limit) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90sum := jif90N998513();
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90remove9019090hO9090cIdentityHashMap(l90available, l90next90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90include9019090hO9090cGDInstanceSelection(l90matches, l90next90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90found := TRUE;
                jm90set9039090hOTD9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90data), jgetf90gdObject9090cGDGameLayer(l90next90j1), GDLinkedGrid9090sget90DISTANCE(), l90sum);
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDLinkedGrid9090s90enqueue9029090hOO(l90open, GDLinkedGrid90Node9090new9039090hODI(l90next90j1, l90sum, (jgetf90depth9090cGDLinkedGrid90Node(l90current) + 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
                EXIT;
            END;
        END;
        RETURN l90found;
    RETURN FALSE;
END GDLinkedGrid9090s90reach9039090pOIZ;
(*jparams GDLinkedGrid__s_snap_1__pO GDInstruction*)
PROCEDURE GDLinkedGrid9090s90snap9019090pO*(l90data: Object): BOOLEAN;
  VAR
    l90width: LONGREAL;
    l90height: LONGREAL;
    l90offsetX: LONGREAL;
    l90offsetY: LONGREAL;
    l90x: LONGREAL;
    l90y: LONGREAL;
    l90col: LONGINT;
    l90row: LONGINT;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90layer: Object;
    jfi90N9999408: INTEGER;
    jfit90N9999408: Object;
  PROCEDURE ^ jif90N99999985(): LONGINT;
  PROCEDURE ^ jif90N100043(): LONGINT;
  PROCEDURE jif90N99999985(): LONGINT;
  BEGIN
    IF (l90dy > jr90d(0.0D0)) THEN RETURN 1 ELSE RETURN (-1) END;
  END jif90N99999985;
  PROCEDURE jif90N100043(): LONGINT;
  BEGIN
    IF (l90dx > jr90d(0.0D0)) THEN RETURN 1 ELSE RETURN (-1) END;
  END jif90N100043;
BEGIN
    GDLinkedGrid9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90width := jm90n9019090hI9090cGDInstruction(l90data, 2);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90height := jm90n9019090hI9090cGDInstruction(l90data, 3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~(((l90width > jr90d(0.0D0)) & (l90height > jr90d(0.0D0))))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90offsetX := jm90n9019090hI9090cGDInstruction(l90data, 4);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90offsetY := jm90n9019090hI9090cGDInstruction(l90data, 5);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1), jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N9999408 := jm90iterator9009090h(jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N9999408 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N9999408) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N9999408);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90x := (((jr90d(jr90d(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) - l90offsetX)) / l90width);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90y := (((jr90d(jr90d(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) - l90offsetY)) / l90height);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90col := Math9090s90round9019090hD((jr90d(2.0D0) * l90x));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90row := Math9090s90round9019090hD((jr90d(2.0D0) * l90y));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jr90lrem(((l90col + l90row)), 2) # 0) THEN
                l90dx := (l90x - (jr90d(jr90d(l90col)) * 0.5D0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90dy := (l90y - (jr90d(jr90d(l90row)) * 0.5D0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (Math9090s90abs9019090hD(l90dx) > Math9090s90abs9019090hD(l90dy)) THEN
                    l90col := (l90col + jif90N100043());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSE
                    l90row := (l90row + jif90N99999985());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90layer, jr90l2i(Math9090s90round9019090hD((l90offsetX + ((jr90d(jr90d(l90col)) * 0.5D0) * l90width)))), jr90l2i(Math9090s90round9019090hD((l90offsetY + ((jr90d(jr90d(l90row)) * 0.5D0) * l90height)))), jm90getZP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END GDLinkedGrid9090s90snap9019090pO;
(*jparams GDLinkedGrid__s_linkIsometric_1__pO GDInstruction*)
PROCEDURE GDLinkedGrid9090s90linkIsometric9019090pO*(l90data: Object): BOOLEAN;
  VAR
    l90width: LONGREAL;
    l90height: LONGREAL;
    l90diagonal: BOOLEAN;
    l90neighbors: Object;
    l90x: LONGREAL;
    l90y: LONGREAL;
    l90neighbor: Object;
    l90source: Object;
    jfi90N100871: INTEGER;
    jfit90N100871: Object;
    jfi90N10099099: INTEGER;
    jfit90N10099099: Object;
BEGIN
    GDLinkedGrid9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90width := jm90n9019090hI9090cGDInstruction(l90data, 3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90height := jm90n9019090hI9090cGDInstruction(l90data, 4);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~(((l90width > jr90d(0.0D0)) & (l90height > jr90d(0.0D0))))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90diagonal := (jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), jm90p9019090hI9090cGDInstruction(l90data, 5)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("true"), jm90p9019090hI9090cGDInstruction(l90data, 5)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90neighbors := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1), jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9029090hTO9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2), l90neighbors);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N100871 := jm90iterator9009090h(jgetf90selection9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N100871 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N100871) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90source := jm90next9009090h9090cIterator(jfit90N100871);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90source) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N10099099 := jm90iterator9009090h(l90neighbors);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N10099099 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N10099099) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90neighbor := jm90next9009090h9090cIterator(jfit90N10099099);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90source = l90neighbor) OR jm90isDestroyed9009090h9090cGDGameLayer(l90neighbor)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90x := Math9090s90abs9019090hI((jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)) - jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90neighbor))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90y := Math9090s90abs9019090hI((jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)) - jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90neighbor))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (GDLinkedGrid9090s90inCell9049090hDDDD((l90x - (l90width * 0.5D0)), (l90y - (l90height * 0.5D0)), l90width, l90height) OR ((l90diagonal & ((GDLinkedGrid9090s90inCell9049090hDDDD((l90x - l90width), l90y, l90width, l90height) OR GDLinkedGrid9090s90inCell9049090hDDDD(l90x, (l90y - l90height), l90width, l90height)))))) THEN
                    GDInstruction9090s90link9029090hOO(l90source, l90neighbor);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
                EXIT;
            END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END GDLinkedGrid9090s90linkIsometric9019090pO;
PROCEDURE GDLinkedGrid9090s90inCell9049090pDDDD*(l90x: LONGREAL; l90y: LONGREAL; l90width: LONGREAL; l90height: LONGREAL): BOOLEAN;
BEGIN
    GDLinkedGrid9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((Math9090s90abs9019090hD(l90x) / l90width) + (Math9090s90abs9019090hD(l90y) / l90height)) < 0.5D0);
    RETURN FALSE;
END GDLinkedGrid9090s90inCell9049090pDDDD;

(*jclass GDLinkedGrid_Node extends Object*)
(*jouter GDLinkedGrid_Node GDLinkedGrid static*)
TYPE
  GDLinkedGrid90Node* = POINTER TO GDLinkedGrid90NodeDesc;
  GDLinkedGrid90NodeDesc* = RECORD (ObjectDesc)
    f90layer*: Object;
    f90cost*: LONGREAL;
    f90depth*: INTEGER;
  END;
VAR
  GDLinkedGrid90Node9090sinit: BOOLEAN;
PROCEDURE GDLinkedGrid90Node9090clinit*();
BEGIN
    IF GDLinkedGrid90Node9090sinit THEN RETURN END;
    GDLinkedGrid90Node9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDLinkedGrid90Node9090clinit;
PROCEDURE GDLinkedGrid90Node9090initFields*(this: GDLinkedGrid90Node);
BEGIN
END GDLinkedGrid90Node9090initFields;
PROCEDURE GDLinkedGrid90Node9090init9039090pODI*(this: GDLinkedGrid90Node; l90layer: Object; l90cost: LONGREAL; l90depth: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLinkedGrid90Node9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90layer := l90layer;
            this.f90cost := l90cost;
            this.f90depth := l90depth;
END GDLinkedGrid90Node9090init9039090pODI;
PROCEDURE GDLinkedGrid90Node9090new9039090pODI*(l90layer: Object; l90cost: LONGREAL; l90depth: INTEGER): Object;
  VAR this: GDLinkedGrid90Node;
BEGIN
    GDLinkedGrid90Node9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLinkedGrid90Node9090init9039090pODI(this, l90layer, l90cost, l90depth);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLinkedGrid90Node9090new9039090pODI;

(*jclass GDLinkedGrid_Motion extends Object*)
(*jouter GDLinkedGrid_Motion GDLinkedGrid static*)
TYPE
  GDLinkedGrid90Motion* = POINTER TO GDLinkedGrid90MotionDesc;
  GDLinkedGrid90MotionDesc* = RECORD (ObjectDesc)
    f90path*: Object;
    f90next*: INTEGER;
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90speed*: LONGREAL;
    f90atNode*: BOOLEAN;
  END;
VAR
  GDLinkedGrid90Motion9090sinit: BOOLEAN;
PROCEDURE GDLinkedGrid90Motion9090clinit*();
BEGIN
    IF GDLinkedGrid90Motion9090sinit THEN RETURN END;
    GDLinkedGrid90Motion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDLinkedGrid90Motion9090clinit;
PROCEDURE GDLinkedGrid90Motion9090initFields*(this: GDLinkedGrid90Motion);
BEGIN
    this.f90path := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLinkedGrid90Motion9090initFields;
PROCEDURE GDLinkedGrid90Motion9090init9009090p*(this: GDLinkedGrid90Motion);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLinkedGrid90Motion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDLinkedGrid90Motion9090init9009090p;
PROCEDURE GDLinkedGrid90Motion9090new9009090p*(): Object;
  VAR this: GDLinkedGrid90Motion;
BEGIN
    GDLinkedGrid90Motion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLinkedGrid90Motion9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLinkedGrid90Motion9090new9009090p;
PROCEDURE (VAR this: GDLinkedGrid90MotionDesc) m90moving9009090p90rZ*(): BOOLEAN;
BEGIN
            RETURN (this.f90next < jm90size9009090h9090cArrayList(this.f90path));
    RETURN FALSE;
END m90moving9009090p90rZ;
PROCEDURE (VAR this: GDLinkedGrid90MotionDesc) m90arrived9009090p90rZ*(): BOOLEAN;
BEGIN
            RETURN (this.f90atNode & (~GDLinkedGrid90Motion9090u90moving9009090h(this.jself)));
    RETURN FALSE;
END m90arrived9009090p90rZ;
(*jparams GDLinkedGrid_Motion__m_route_5__pOOOOT_rZ GDInstruction,GDGameLayer,ArrayList,ArrayList,String*)
PROCEDURE (VAR this: GDLinkedGrid90MotionDesc) m90route9059090pOOOOT90rZ*(l90data: Object; l90actor: Object; l90terrain: Object; l90destinations: Object; l90costClass: Object): BOOLEAN;
  VAR
    l90toward: Object;
    l90available: Object;
    l90cell: Object;
    l90open: Object;
    l90destination: Object;
    l90field: Object;
    l90current: Object;
    l90linked: Object;
    l90adjacent: Object;
    l90weight: LONGREAL;
    l90i: INTEGER;
    l90step: Object;
    jfi90N991502: INTEGER;
    jfit90N991502: Object;
    jfi90N9916899: INTEGER;
    jfit90N9916899: Object;
    jbrk90N992050: BOOLEAN;
  PROCEDURE jif90N992376(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90costClass) THEN RETURN 1 ELSE RETURN jm90numericVariable9029090hOT9090cGDInstruction(l90data, jgetf90gdObject9090cGDGameLayer(l90adjacent), l90field) END;
  END jif90N992376;
BEGIN
            jm90clear9009090h9090cArrayList(this.f90path);
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90next := 0;
            this.f90atNode := FALSE;
            this.f90speed := 0.0D0;
            this.f90x := jr90d(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90actor)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90y := jr90d(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90actor)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90toward := IdentityHashMap9090new9009090h();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90available := IdentityHashMap9090new9009090h();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N991502 := jm90iterator9009090h(l90terrain);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N991502 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N991502) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90cell := jm90next9009090h9090cIterator(jfit90N991502);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90cell)) THEN
                    jm90put9029090hOU9090cIdentityHashMap(l90available, l90cell, Boolean9090s90valueOf9019090hZ(TRUE));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            l90open := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N9916899 := jm90iterator9009090h(l90destinations);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N9916899 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N9916899) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90destination := jm90next9009090h9090cIterator(jfit90N9916899);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90destination)) THEN
                    jm90add9019090hO9090cArrayList(l90open, GDLinkedGrid90Node9090new9039090hOII(l90destination, 0, 0));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90remove9019090hO9090cIdentityHashMap(l90available, l90destination);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            l90field := jr90concat(jr90str("linktools_Cost."), l90costClass);
            IF jr90exc # NIL THEN RETURN FALSE END;
            WHILE ((~jm90isEmpty9009090h9090cArrayList(l90open)) & (~jm90containsKey9019090hO9090cIdentityHashMap(l90toward, l90actor))) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90current := jm90remove9019090hI9090cArrayList(l90open, (jm90size9009090h9090cArrayList(l90open) - 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90linked := jgetf90linkedGDGameLayerList9090cGDGameLayer(jgetf90layer9090cGDLinkedGrid90Node(l90current));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90i := 0;
                jbrk90N992050 := FALSE;
                LOOP
                    IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90linked))) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    LOOP
                    l90adjacent := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90linked, l90i));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90adjacent = l90actor) THEN
                        jm90put9029090hOO9090cIdentityHashMap(l90toward, l90actor, jgetf90layer9090cGDLinkedGrid90Node(l90current));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jbrk90N992050 := TRUE; EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jm90remove9019090hO9090cIdentityHashMap(l90available, l90adjacent) = NIL) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF ((~jm90isEmpty9009090h9090cString(l90costClass)) & (~jm90has9029090hOT9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90data), jgetf90gdObject9090cGDGameLayer(l90adjacent), l90field))) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90weight := jif90N992376();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90put9029090hOO9090cIdentityHashMap(l90toward, l90adjacent, jgetf90layer9090cGDLinkedGrid90Node(l90current));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDLinkedGrid9090s90enqueue9029090hOO(l90open, GDLinkedGrid90Node9090new9039090hODI(l90adjacent, (jgetf90cost9090cGDLinkedGrid90Node(l90current) + l90weight), (jgetf90depth9090cGDLinkedGrid90Node(l90current) + 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    END;
                    IF jbrk90N992050 THEN EXIT END;
                    l90i := l90i + 1;
                END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90step := l90actor;
            WHILE jm90containsKey9019090hO9090cIdentityHashMap(l90toward, l90step) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90destination := jm90get9019090hO9090cIdentityHashMap(l90toward, l90step);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90destination)) # jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90step))) OR (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90destination)) # jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90step)))) THEN
                    jm90add9019090hAI9090cArrayList(this.f90path, jr90putInt(jr90putInt(jr90newIntArray(2), 0, jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90destination))), 1, jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90destination))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90step := l90destination;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GDLinkedGrid90Motion9090u90moving9009090h(this.jself);
    RETURN FALSE;
END m90route9059090pOOOOT90rZ;
(*jparams GDLinkedGrid_Motion__m_step_7__pOJDDZDD_rV GDGameLayer,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDLinkedGrid90MotionDesc) m90step9079090pOJDDZDD90rV*(l90actor: Object; l90millis: LONGINT; l90acceleration: LONGREAL; l90maximum: LONGREAL; l90rotate: BOOLEAN; l90rotationSpeed: LONGREAL; l90offset: LONGREAL);
  VAR
    l90dt: LONGREAL;
    l90target: JIntArray;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90remaining: LONGREAL;
    l90travel: LONGREAL;
    l90heading: LONGREAL;
    l90angle: LONGREAL;
    l90turn: LONGREAL;
    l90maxTurn: LONGREAL;
BEGIN
            IF (~GDLinkedGrid90Motion9090u90moving9009090h(this.jself)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90dt := (jr90d(jr90d(l90millis)) / 1000.0D0);
            IF jr90exc # NIL THEN RETURN END;
            this.f90speed := Math9090s90min9029090hDD(l90maximum, (this.f90speed + (l90acceleration * l90dt)));
            IF jr90exc # NIL THEN RETURN END;
            l90target := jr90toIntArray(jm90get9019090hI9090cArrayList(this.f90path, this.f90next));
            IF jr90exc # NIL THEN RETURN END;
            l90dx := (jr90d(jr90d(l90target.a[0])) - this.f90x);
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (jr90d(jr90d(l90target.a[1])) - this.f90y);
            IF jr90exc # NIL THEN RETURN END;
            l90remaining := Math9090s90hypot9029090hDD(l90dx, l90dy);
            IF jr90exc # NIL THEN RETURN END;
            l90travel := (this.f90speed * l90dt);
            IF jr90exc # NIL THEN RETURN END;
            this.f90atNode := (l90remaining <= l90travel);
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90atNode THEN
                this.f90x := jr90d(l90target.a[0]);
                IF jr90exc # NIL THEN RETURN END;
                this.f90y := jr90d(l90target.a[1]);
                IF jr90exc # NIL THEN RETURN END;
                this.f90next := this.f90next + 1;
                IF (~GDLinkedGrid90Motion9090u90moving9009090h(this.jself)) THEN
                    this.f90speed := 0.0D0;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                this.f90x := (this.f90x + ((l90dx * l90travel) / l90remaining));
                IF jr90exc # NIL THEN RETURN END;
                this.f90y := (this.f90y + ((l90dy * l90travel) / l90remaining));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF l90rotate THEN
                l90heading := (Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90dy, l90dx)) + l90offset);
                IF jr90exc # NIL THEN RETURN END;
                l90angle := jr90d(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90actor)));
                IF jr90exc # NIL THEN RETURN END;
                l90turn := Math9090s90IEEEremainder9029090hDI((l90heading - l90angle), 360);
                IF jr90exc # NIL THEN RETURN END;
                l90maxTurn := (l90rotationSpeed * l90dt);
                IF jr90exc # NIL THEN RETURN END;
                jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90actor), jr90i16(jr90l2i(Math9090s90round9019090hD((l90angle + Math9090s90max9029090hDD((-l90maxTurn), Math9090s90min9029090hDD(l90maxTurn, l90turn)))))), l90actor);
                IF jr90exc # NIL THEN RETURN END;
            END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90actor, jr90l2i(Math9090s90round9019090hD(this.f90x)), jr90l2i(Math9090s90round9019090hD(this.f90y)), jm90getZP9009090h9090cGDGameLayer(l90actor));
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90actor, 0);
            IF jr90exc # NIL THEN RETURN END;
END m90step9079090pOJDDZDD90rV;

