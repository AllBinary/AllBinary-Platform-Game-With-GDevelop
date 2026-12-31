(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameInputProcessor extends Object*)
TYPE
  GDGameInputProcessor* = POINTER TO GDGameInputProcessorDesc;
  GDGameInputProcessorDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90gameInputStrings*: Object;
    f90heldLetters*: JBoolArray;
    f90currentLetters*: Object;
    f90digitEvents*: JObjArray;
    f90physicalSpace*: Object;
    f90physicalControl*: Object;
    f90gameKeyEventList*: Object;
    f90removalGameKeyEventList*: Object;
    f90keyEventList*: Object;
    f90removalKeyEventList*: Object;
    f90playerGameInput*: Object;
  END;
VAR
  GDGameInputProcessor9090sinit: BOOLEAN;
  GDGameInputProcessor9090sv90LETTER90SCENES*: Object;
  GDGameInputProcessor9090sv90NO90LETTERS*: Object;
  GDGameInputProcessor9090sv90activeLetters*: Object;
  GDGameInputProcessor9090sv90boundLetters*: INTEGER;
  GDGameInputProcessor9090sv90SPACE*: Object;
  GDGameInputProcessor9090sv90CONTROL*: Object;
  GDGameInputProcessor9090sv90RETURN*: Object;
  GDGameInputProcessor9090sv90DIGITS*: JObjArray;
PROCEDURE GDGameInputProcessor9090sget90LETTER90SCENES*(): Object; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90LETTER90SCENES END GDGameInputProcessor9090sget90LETTER90SCENES;
PROCEDURE GDGameInputProcessor9090sset90LETTER90SCENES*(v: Object): Object; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90LETTER90SCENES := v; RETURN v END GDGameInputProcessor9090sset90LETTER90SCENES;
PROCEDURE GDGameInputProcessor9090sget90NO90LETTERS*(): Object; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90NO90LETTERS END GDGameInputProcessor9090sget90NO90LETTERS;
PROCEDURE GDGameInputProcessor9090sset90NO90LETTERS*(v: Object): Object; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90NO90LETTERS := v; RETURN v END GDGameInputProcessor9090sset90NO90LETTERS;
PROCEDURE GDGameInputProcessor9090sget90activeLetters*(): Object; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90activeLetters END GDGameInputProcessor9090sget90activeLetters;
PROCEDURE GDGameInputProcessor9090sset90activeLetters*(v: Object): Object; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90activeLetters := v; RETURN v END GDGameInputProcessor9090sset90activeLetters;
PROCEDURE GDGameInputProcessor9090sget90boundLetters*(): INTEGER; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90boundLetters END GDGameInputProcessor9090sget90boundLetters;
PROCEDURE GDGameInputProcessor9090sset90boundLetters*(v: INTEGER): INTEGER; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90boundLetters := v; RETURN v END GDGameInputProcessor9090sset90boundLetters;
PROCEDURE GDGameInputProcessor9090sget90SPACE*(): Object; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90SPACE END GDGameInputProcessor9090sget90SPACE;
PROCEDURE GDGameInputProcessor9090sset90SPACE*(v: Object): Object; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90SPACE := v; RETURN v END GDGameInputProcessor9090sset90SPACE;
PROCEDURE GDGameInputProcessor9090sget90CONTROL*(): Object; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90CONTROL END GDGameInputProcessor9090sget90CONTROL;
PROCEDURE GDGameInputProcessor9090sset90CONTROL*(v: Object): Object; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90CONTROL := v; RETURN v END GDGameInputProcessor9090sset90CONTROL;
PROCEDURE GDGameInputProcessor9090sget90RETURN*(): Object; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90RETURN END GDGameInputProcessor9090sget90RETURN;
PROCEDURE GDGameInputProcessor9090sset90RETURN*(v: Object): Object; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90RETURN := v; RETURN v END GDGameInputProcessor9090sset90RETURN;
PROCEDURE GDGameInputProcessor9090sget90DIGITS*(): JObjArray; BEGIN GDGameInputProcessor9090clinit(); RETURN GDGameInputProcessor9090sv90DIGITS END GDGameInputProcessor9090sget90DIGITS;
PROCEDURE GDGameInputProcessor9090sset90DIGITS*(v: JObjArray): JObjArray; BEGIN GDGameInputProcessor9090clinit(); GDGameInputProcessor9090sv90DIGITS := v; RETURN v END GDGameInputProcessor9090sset90DIGITS;
PROCEDURE GDGameInputProcessor9090clinit*();
BEGIN
    IF GDGameInputProcessor9090sinit THEN RETURN END;
    GDGameInputProcessor9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090sv90LETTER90SCENES := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090sv90NO90LETTERS := ConcurrentLinkedQueue9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090sv90activeLetters := GDGameInputProcessor9090sget90NO90LETTERS();
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090sv90SPACE := PhysicalKey9090new9019090hI(32);
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090sv90CONTROL := PhysicalKey9090new9019090hI(17);
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090sv90RETURN := PhysicalKey9090new9019090hI(Canvas9090sget90KEY90NUM0());
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090sv90DIGITS := GDGameInputProcessor9090s90createDigitKeys9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameInputProcessor9090clinit;
PROCEDURE GDGameInputProcessor9090initFields*(this: GDGameInputProcessor);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameInputStrings := GameInputStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90heldLetters := jr90newBoolArray(26);
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentLetters := GDGameInputProcessor9090sget90NO90LETTERS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90digitEvents := GDGameInputProcessor9090u90createDigitEvents9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90physicalSpace := GameKeyEvent9090s90createEvent9039090hOII(this, 0, jgetf90code9090cPhysicalKey(GDGameInputProcessor9090sget90SPACE()));
    IF jr90exc # NIL THEN RETURN END;
    this.f90physicalControl := GameKeyEvent9090s90createEvent9039090hOII(this, 0, jgetf90code9090cPhysicalKey(GDGameInputProcessor9090sget90CONTROL()));
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameKeyEventList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90removalGameKeyEventList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90keyEventList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90removalKeyEventList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90playerGameInput := PlayerInput9090new9059090hOOOOI(this.f90keyEventList, this.f90removalKeyEventList, this.f90gameKeyEventList, this.f90removalGameKeyEventList, 0);
    IF jr90exc # NIL THEN RETURN END;
END GDGameInputProcessor9090initFields;
PROCEDURE GDGameInputProcessor9090init9009090p*(this: GDGameInputProcessor);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputProcessor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameInputProcessor9090init9009090p;
PROCEDURE GDGameInputProcessor9090new9009090p*(): Object;
  VAR this: GDGameInputProcessor;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameInputProcessor9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameInputProcessor9090new9009090p;
PROCEDURE GDGameInputProcessor9090s90enqueueBoundLetter9029090pIZ*(l90letter: INTEGER; l90down: BOOLEAN): BOOLEAN;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((l90letter < 65) OR (l90letter > 90)) OR ((jr90bandI(GDGameInputProcessor9090sget90boundLetters(), (jr90ishl(1, ((l90letter - 65)))))) = 0)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN GDGameInputProcessor9090s90enqueueLetter9029090hIZ(l90letter, l90down);
    RETURN FALSE;
END GDGameInputProcessor9090s90enqueueBoundLetter9029090pIZ;
(*jparams GDGameInputProcessor__s_registerLetterInput_1__pO GDSceneGlobals*)
PROCEDURE GDGameInputProcessor9090s90registerLetterInput9019090pO*(l90scene: Object);
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        IF TRUE THEN
            IF (~jm90containsKey9019090hO9090cWeakHashMap(GDGameInputProcessor9090sget90LETTER90SCENES(), l90scene)) THEN
                jm90put9029090hOO9090cWeakHashMap(GDGameInputProcessor9090sget90LETTER90SCENES(), l90scene, ConcurrentLinkedQueue9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GDGameInputProcessor9090s90registerLetterInput9019090pO;
PROCEDURE GDGameInputProcessor9090s90enqueueLetter9029090pIZ*(l90letter: INTEGER; l90down: BOOLEAN): BOOLEAN;
  VAR
    l90events: Object;
  PROCEDURE jif90N779982(): INTEGER;
  BEGIN
    IF l90down THEN RETURN l90letter ELSE RETURN (-l90letter) END;
  END jif90N779982;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90events := GDGameInputProcessor9090sget90activeLetters();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((l90events = GDGameInputProcessor9090sget90NO90LETTERS()) OR (l90letter < 65)) OR (l90letter > 90)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90offer9019090hI9090cConcurrentLinkedQueue(l90events, jif90N779982());
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END GDGameInputProcessor9090s90enqueueLetter9029090pIZ;
(*jparams GDGameInputProcessor__m_processLetters_2__pOO_rV GDSceneGlobals,AllBinaryLayerManager*)
PROCEDURE (VAR this: GDGameInputProcessorDesc) m90processLetters9029090pOO90rV*(l90globals: Object; l90manager: Object);
  VAR
    l90events: Object;
    l90polled: INTEGER;
    l90key: INTEGER;
    l90i: INTEGER;
    l90edge: Object;
    l90letter: INTEGER;
    l90bindings: INTEGER;
    l90code: INTEGER;
    l90released: BOOLEAN;
    l90key90j1: Object;
BEGIN
        
        l90polled := jm90polledLetterMask9009090h9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(l90globals));
        IF jr90exc # NIL THEN RETURN END;
        IF TRUE THEN
            IF ((l90polled # 0) & (~jm90containsKey9019090hO9090cWeakHashMap(GDGameInputProcessor9090sget90LETTER90SCENES(), l90globals))) THEN
                GDGameInputProcessor9090s90registerLetterInput9019090hO(l90globals);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90containsKey9019090hO9090cWeakHashMap(GDGameInputProcessor9090sget90LETTER90SCENES(), l90globals)) THEN
                l90key := 97;
                LOOP
                    IF ~(((l90key <= 122) & (l90key < jr90alen(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals))))) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    IF jisa90GDRGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), l90key)) THEN
                        GDGameInputProcessor9090s90registerLetterInput9019090hO(l90globals);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90key := l90key + 1;
                END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90events := jm90getOrDefault9029090hOO9090cWeakHashMap(GDGameInputProcessor9090sget90LETTER90SCENES(), l90globals, GDGameInputProcessor9090sget90NO90LETTERS());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF (this.f90currentLetters # l90events) THEN
            l90i := 0;
            WHILE (l90i < jr90alen(this.f90heldLetters)) DO
                IF jr90exc # NIL THEN RETURN END;
                this.f90heldLetters.a[l90i] := FALSE;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90currentLetters := l90events;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDGameInputProcessor9090sget90activeLetters(), l90events);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90events = GDGameInputProcessor9090sget90NO90LETTERS()) THEN
            jr90setget(GDGameInputProcessor9090sget90boundLetters(), 0);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90edge := jm90poll9009090h9090cConcurrentLinkedQueue(l90events);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90edge # NIL) THEN
            l90letter := Math9090s90abs9019090hI(jm90intValue9009090h9090cNumber(l90edge));
            IF jr90exc # NIL THEN RETURN END;
            jm90key9029090hIZ9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(l90globals), l90letter, (l90edge > 0));
            IF jr90exc # NIL THEN RETURN END;
            this.f90heldLetters.a[(l90letter - 65)] := (l90edge > 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90bindings := l90polled;
        l90i := 0;
        LOOP
            IF ~((l90i < jr90alen(this.f90heldLetters))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90code := (97 + l90i);
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90code >= jr90alen(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals))) OR (~(jisa90GDRGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), l90code))))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90bindings := jr90borI(l90bindings, jr90ishl(1, l90i));
            IF jr90exc # NIL THEN RETURN END;
            l90released := ((l90edge # NIL) & (l90edge = (-((65 + l90i)))));
            IF jr90exc # NIL THEN RETURN END;
            IF ((~this.f90heldLetters.a[l90i]) & (~l90released)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90key90j1 := GameKeyEvent9090s90createEvent9039090hOII(this.jself, 0, l90code);
            IF jr90exc # NIL THEN RETURN END;
            IF l90released THEN
                jm90processReleasedEvent9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), l90code), l90manager, l90key90j1);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90processEvent9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), l90code), l90manager, l90key90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        jr90setget(GDGameInputProcessor9090sget90boundLetters(), l90bindings);
        IF jr90exc # NIL THEN RETURN END;
END m90processLetters9029090pOO90rV;
PROCEDURE GDGameInputProcessor9090s90createDigitKeys9009090p*(): JObjArray;
  VAR
    l90keys: JObjArray;
    l90digit: INTEGER;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90keys := jr90newObjArray(10);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90keys.a[0] := GDGameInputProcessor9090sget90RETURN();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90digit := 1;
        WHILE (l90digit < jr90alen(l90keys)) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            l90keys.a[l90digit] := PhysicalKey9090new9019090hI((Canvas9090sget90KEY90NUM0() + l90digit));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90digit := l90digit + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90keys;
    RETURN NIL;
END GDGameInputProcessor9090s90createDigitKeys9009090p;
PROCEDURE (VAR this: GDGameInputProcessorDesc) m90createDigitEvents9009090p90rAO*(): JObjArray;
  VAR
    l90events90j1: JObjArray;
    l90digit: INTEGER;
BEGIN
        l90events90j1 := jr90newObjArray(jr90alen(GDGameInputProcessor9090sget90DIGITS()));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90digit := 0;
        WHILE (l90digit < jr90alen(l90events90j1)) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            l90events90j1.a[l90digit] := GameKeyEvent9090s90createEvent9039090hOII(this.jself, 0, jgetf90code9090cPhysicalKey(jr90elemObjArray(GDGameInputProcessor9090sget90DIGITS(), l90digit)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90digit := l90digit + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90events90j1;
    RETURN NIL;
END m90createDigitEvents9009090p90rAO;
PROCEDURE GDGameInputProcessor9090s90enqueueDigit9029090pIZ*(l90digit: INTEGER; l90down: BOOLEAN): BOOLEAN;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90enqueue9019090hZ9090cPhysicalKey(jr90elemObjArray(GDGameInputProcessor9090sget90DIGITS(), l90digit), l90down);
    RETURN FALSE;
END GDGameInputProcessor9090s90enqueueDigit9029090pIZ;
PROCEDURE GDGameInputProcessor9090s90enqueueControl9019090pZ*(l90down: BOOLEAN): BOOLEAN;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90enqueue9019090hZ9090cPhysicalKey(GDGameInputProcessor9090sget90CONTROL(), l90down);
    RETURN FALSE;
END GDGameInputProcessor9090s90enqueueControl9019090pZ;
PROCEDURE GDGameInputProcessor9090s90enqueueSpace9019090pZ*(l90down: BOOLEAN): BOOLEAN;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90enqueue9019090hZ9090cPhysicalKey(GDGameInputProcessor9090sget90SPACE(), l90down);
    RETURN FALSE;
END GDGameInputProcessor9090s90enqueueSpace9019090pZ;
PROCEDURE GDGameInputProcessor9090s90enqueueReturn9019090pZ*(l90down: BOOLEAN): BOOLEAN;
BEGIN
    GDGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90enqueue9019090hZ9090cPhysicalKey(GDGameInputProcessor9090sget90RETURN(), l90down);
    RETURN FALSE;
END GDGameInputProcessor9090s90enqueueReturn9019090pZ;
(*jparams GDGameInputProcessor__m_process_2__pOO_rV AllBinaryLayerManager,Animation*)
PROCEDURE (VAR this: GDGameInputProcessorDesc) m90process9029090pOO90rV*(l90allbinaryLayerManager: Object; l90specialAnimation: Object);
  VAR
    l90globals: Object;
    l90digit: INTEGER;
    l90gameKeyEvent: Object;
    l90size: INTEGER;
    l90index: INTEGER;
    l90size2: INTEGER;
    l90keyAsInteger: Object;
    l90size3: INTEGER;
    l90size4: INTEGER;
BEGIN
        IF (l90specialAnimation = SpecialAnimation9090s90getInstance9009090h()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90globals := jm90getGlobals9009090h9090cGDSpecialAnimation((jcast90GDSpecialAnimation(l90specialAnimation)));
        IF jr90exc # NIL THEN RETURN END;
        GDGameInputProcessor9090u90processLetters9029090hOO(this.jself, l90globals, l90allbinaryLayerManager);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9039090hOOO9090cPhysicalKey(GDGameInputProcessor9090sget90SPACE(), l90globals, l90allbinaryLayerManager, this.f90physicalSpace);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9039090hOOO9090cPhysicalKey(GDGameInputProcessor9090sget90CONTROL(), l90globals, l90allbinaryLayerManager, this.f90physicalControl);
        IF jr90exc # NIL THEN RETURN END;
        l90digit := 0;
        WHILE (l90digit < jr90alen(GDGameInputProcessor9090sget90DIGITS())) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90process9039090hOOO9090cPhysicalKey(jr90elemObjArray(GDGameInputProcessor9090sget90DIGITS(), l90digit), l90globals, l90allbinaryLayerManager, this.f90digitEvents.a[l90digit]);
            IF jr90exc # NIL THEN RETURN END;
            l90digit := l90digit + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        
        l90size := jm90size9009090h9090cBasicArrayList(this.f90gameKeyEventList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameKeyEvent := jcast90GameKeyEvent(jm90get9019090hI9090cBasicArrayList(this.f90gameKeyEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90key9029090hIZ9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(l90globals), jm90getKey9009090h9090cGameKeyEvent(l90gameKeyEvent), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            jm90processEvent9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), jm90getKey9009090h9090cGameKeyEvent(l90gameKeyEvent)), l90allbinaryLayerManager, l90gameKeyEvent);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size2 := jm90size9009090h9090cBasicArrayList(this.f90removalGameKeyEventList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size2) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gameKeyEvent := jcast90GameKeyEvent(jm90get9019090hI9090cBasicArrayList(this.f90removalGameKeyEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90key9029090hIZ9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(l90globals), jm90getKey9009090h9090cGameKeyEvent(l90gameKeyEvent), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jm90processReleasedEvent9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), jm90getKey9009090h9090cGameKeyEvent(l90gameKeyEvent)), l90allbinaryLayerManager, l90gameKeyEvent);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        
        l90size3 := jm90size9009090h9090cBasicArrayList(this.f90keyEventList);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90size3 > 0) THEN
            l90keyAsInteger := jcast90Integer(jm90get9019090hI9090cBasicArrayList(this.f90keyEventList, 0));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90anyKeyProcessorArray9090cGDSceneGlobals(l90globals), 0), l90allbinaryLayerManager, l90keyAsInteger);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size3) DO
            IF jr90exc # NIL THEN RETURN END;
            l90keyAsInteger := jcast90Integer(jm90get9019090hI9090cBasicArrayList(this.f90keyEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90unmappedInputProcessorArray9090cGDSceneGlobals(l90globals), jm90intValue9009090h9090cInteger(l90keyAsInteger)), l90allbinaryLayerManager, l90keyAsInteger);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size4 := jm90size9009090h9090cBasicArrayList(this.f90removalKeyEventList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size4) DO
            IF jr90exc # NIL THEN RETURN END;
            l90keyAsInteger := jcast90Integer(jm90get9019090hI9090cBasicArrayList(this.f90removalKeyEventList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90processReleased9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90unmappedInputProcessorArray9090cGDSceneGlobals(l90globals), jm90intValue9009090h9090cInteger(l90keyAsInteger)), l90allbinaryLayerManager, l90keyAsInteger);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameInputProcessor9090u90processInput9019090hO(this.jself, l90allbinaryLayerManager);
        IF jr90exc # NIL THEN RETURN END;
END m90process9029090pOO90rV;
(*jparams GDGameInputProcessor__m_processInput_1__pO_rV AllBinaryLayerManager*)
PROCEDURE (VAR this: GDGameInputProcessorDesc) m90processInput9019090pO90rV*(l90allbinaryLayerManager: Object);
  VAR
    l90commonStrings: Object;
    l90e: Object;
    jres90N84835: Object;
    jexc90N84835: Object;
    jtbrk90N84835: BOOLEAN;
    jtcont90N84835: BOOLEAN;
  PROCEDURE jtry90N84835();
  BEGIN
            jm90update9009090h9090cPlayerGameInput(this.f90playerGameInput);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N84835;
BEGIN
        jtbrk90N84835 := FALSE; jtcont90N84835 := FALSE; jres90N84835 := NIL;
        jtry90N84835(); jres90N84835 := jr90takeExc();
        IF jres90N84835 # NIL THEN
            jexc90N84835 := jr90excObj(jres90N84835);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N84835) THEN
                l90e := jexc90N84835;
            l90commonStrings := CommonStrings9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this.jself, jgetf90PROCESS90INPUT9090cGameInputStrings(this.f90gameInputStrings));
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N84835);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90processInput9019090pO90rV;
PROCEDURE (VAR this: GDGameInputProcessorDesc) m90getPlayerGameInput9009090p90rO*(): Object;
BEGIN
        RETURN this.f90playerGameInput;
    RETURN NIL;
END m90getPlayerGameInput9009090p90rO;
PROCEDURE (VAR this: GDGameInputProcessorDesc) m90getGameKeyEventList9009090p90rO*(): Object;
BEGIN
        RETURN this.f90gameKeyEventList;
    RETURN NIL;
END m90getGameKeyEventList9009090p90rO;

(*jclass PhysicalKey extends Object*)
(*jouter PhysicalKey GDGameInputProcessor static*)
TYPE
  PhysicalKey* = POINTER TO PhysicalKeyDesc;
  PhysicalKeyDesc* = RECORD (ObjectDesc)
    f90code*: INTEGER;
    f90edges*: Object;
    f90bound*: BOOLEAN;
    f90held*: BOOLEAN;
  END;
VAR
  PhysicalKey9090sinit: BOOLEAN;
PROCEDURE PhysicalKey9090clinit*();
BEGIN
    IF PhysicalKey9090sinit THEN RETURN END;
    PhysicalKey9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END PhysicalKey9090clinit;
PROCEDURE PhysicalKey9090initFields*(this: PhysicalKey);
BEGIN
    this.f90edges := ConcurrentLinkedQueue9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END PhysicalKey9090initFields;
PROCEDURE PhysicalKey9090init9019090pI*(this: PhysicalKey; l90code: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    PhysicalKey9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90code := l90code;
END PhysicalKey9090init9019090pI;
PROCEDURE PhysicalKey9090new9019090pI*(l90code: INTEGER): Object;
  VAR this: PhysicalKey;
BEGIN
    PhysicalKey9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    PhysicalKey9090init9019090pI(this, l90code);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END PhysicalKey9090new9019090pI;
PROCEDURE (VAR this: PhysicalKeyDesc) m90enqueue9019090pZ90rZ*(l90down: BOOLEAN): BOOLEAN;
BEGIN
            IF (~this.f90bound) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90offer9019090hZ9090cConcurrentLinkedQueue(this.f90edges, l90down);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90enqueue9019090pZ90rZ;
(*jparams PhysicalKey__m_process_3__pOOO_rV GDSceneGlobals,AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: PhysicalKeyDesc) m90process9039090pOOO90rV*(l90globals: Object; l90manager: Object; l90key90j1: Object);
  VAR
    l90hasHandler: BOOLEAN;
    l90edge90j1: Object;
BEGIN
            l90hasHandler := jisa90GDRGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), this.f90code));
            IF jr90exc # NIL THEN RETURN END;
            IF ((~l90hasHandler) & (~jm90pollsPhysicalKey9019090hI9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(l90globals), this.f90code))) THEN
                IF this.f90bound THEN
                    this.f90bound := FALSE;
                    jm90clear9009090h9090cConcurrentLinkedQueue(this.f90edges);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                this.f90held := FALSE;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90bound := TRUE;
            l90edge90j1 := jm90poll9009090h9090cConcurrentLinkedQueue(this.f90edges);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90edge90j1 # NIL) THEN
                this.f90held := jm90booleanValue9009090h9090cBoolean(l90edge90j1);
                IF jr90exc # NIL THEN RETURN END;
                jm90key9029090hIZ9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(l90globals), this.f90code, this.f90held);
                IF jr90exc # NIL THEN RETURN END;
                IF ((~this.f90held) & l90hasHandler) THEN
                    jm90processReleasedEvent9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), this.f90code), l90manager, l90key90j1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90held & l90hasHandler) THEN
                jm90processEvent9029090hOO9090cGameInputProcessor(jr90elemObjArray(jgetf90inputProcessorArray9090cGDSceneGlobals(l90globals), this.f90code), l90manager, l90key90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90process9039090pOOO90rV;

