(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDFlashTransition extends Object*)
TYPE
  GDFlashTransition* = POINTER TO GDFlashTransitionDesc;
  GDFlashTransitionDesc* = RECORD (ObjectDesc)
    f90clock*: Object;
    f90start*: LONGINT;
    f90duration*: LONGINT;
    f90color*: INTEGER;
    f90opacity*: INTEGER;
    f90type*: Object;
    f90direction*: Object;
    f90row*: JIntArray;
  END;
VAR
  GDFlashTransition9090sinit: BOOLEAN;
  GDFlashTransition9090sv90NONE*: JObjArray;
PROCEDURE GDFlashTransition9090sget90NONE*(): JObjArray; BEGIN GDFlashTransition9090clinit(); RETURN GDFlashTransition9090sv90NONE END GDFlashTransition9090sget90NONE;
PROCEDURE GDFlashTransition9090sset90NONE*(v: JObjArray): JObjArray; BEGIN GDFlashTransition9090clinit(); GDFlashTransition9090sv90NONE := v; RETURN v END GDFlashTransition9090sset90NONE;
PROCEDURE GDFlashTransition9090clinit*();
BEGIN
    IF GDFlashTransition9090sinit THEN RETURN END;
    GDFlashTransition9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDFlashTransition9090sv90NONE := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDFlashTransition9090clinit;
PROCEDURE GDFlashTransition9090initFields*(this: GDFlashTransition);
BEGIN
    this.f90row := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDFlashTransition9090initFields;
PROCEDURE GDFlashTransition9090init9069090pOIDTTI*(this: GDFlashTransition; l90clock: Object; l90color: INTEGER; l90seconds: LONGREAL; l90type: Object; l90direction: Object; l90opacity: INTEGER);
  PROCEDURE ^ jif90N78254(): INTEGER;
  PROCEDURE ^ jif90N78330(): Object;
  PROCEDURE jif90N78254(): INTEGER;
  BEGIN
    IF (l90opacity <= 0) THEN RETURN 255 ELSE RETURN Math9090s90min9029090hII(255, l90opacity) END;
  END jif90N78254;
  PROCEDURE jif90N78330(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90type) THEN RETURN jr90str("Flash") ELSE RETURN l90type END;
  END jif90N78330;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFlashTransition9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90clock := l90clock;
        this.f90start := jm90sceneTime9009090h9090cGDInstructionState(l90clock);
        IF jr90exc # NIL THEN RETURN END;
        this.f90duration := Math9090s90max9029090hJU(jr90long(0), Math9090s90round9019090hD((l90seconds * jr90d(1000.0D0))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90color := jr90bandI(l90color, 16777215);
        IF jr90exc # NIL THEN RETURN END;
        this.f90opacity := jif90N78254();
        IF jr90exc # NIL THEN RETURN END;
        this.f90type := jif90N78330();
        IF jr90exc # NIL THEN RETURN END;
        this.f90direction := l90direction;
END GDFlashTransition9090init9069090pOIDTTI;
PROCEDURE GDFlashTransition9090new9069090pOIDTTI*(l90clock: Object; l90color: INTEGER; l90seconds: LONGREAL; l90type: Object; l90direction: Object; l90opacity: INTEGER): Object;
  VAR this: GDFlashTransition;
BEGIN
    GDFlashTransition9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFlashTransition9090init9069090pOIDTTI(this, l90clock, l90color, l90seconds, l90type, l90direction, l90opacity);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFlashTransition9090new9069090pOIDTTI;
PROCEDURE (VAR this: GDFlashTransitionDesc) m90ended9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN ((jm90sceneTime9009090h9090cGDInstructionState(this.f90clock) - this.f90start) >= this.f90duration);
    RETURN FALSE;
END m90ended9009090p90rZ;
PROCEDURE (VAR this: GDFlashTransitionDesc) m90progress9009090p90rD*(): LONGREAL;
  VAR
    l90elapsed: LONGINT;
    l90t: LONGREAL;
  PROCEDURE jif90N78722(): LONGREAL;
  BEGIN
    IF (this.f90duration = 0) THEN RETURN 1 ELSE RETURN Math9090s90min9029090hDD(1.0D0, (jr90d(l90elapsed) / jr90d(jr90d(this.f90duration)))) END;
  END jif90N78722;
BEGIN
        l90elapsed := Math9090s90max9029090hJJ(jr90long(0), (jm90sceneTime9009090h9090cGDInstructionState(this.f90clock) - this.f90start));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90t := jif90N78722();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(this.f90direction, jr90str("Backward")) THEN
            RETURN (jr90d(1.0D0) - l90t);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(this.f90direction, jr90str("Both")) THEN
            RETURN Math9090s90min9029090hDD((jr90d(2.0D0) * l90t), (jr90d(2.0D0) * ((jr90d(1.0D0) - l90t))));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90t;
    RETURN 0.0D0;
END m90progress9009090p90rD;
(*jparams GDFlashTransition__m_paint_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDFlashTransitionDesc) m90paint9019090pO90rV*(l90graphics: Object);
  VAR
    l90progress: LONGREAL;
    l90left: INTEGER;
    l90top: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90alpha: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    l90circle: BOOLEAN;
    l90radius: INTEGER;
    l90original: INTEGER;
    l90inset: INTEGER;
    l90dy: INTEGER;
    l90half: INTEGER;
    l90y: INTEGER;
    jres90N80036: Object;
    jexc90N80036: Object;
    jtbrk90N80036: BOOLEAN;
    jtcont90N80036: BOOLEAN;
  PROCEDURE ^ jif90N799340(): INTEGER;
  PROCEDURE ^ jif90N7994993(): INTEGER;
  PROCEDURE ^ jif90N7996099(): INTEGER;
  PROCEDURE ^ jtry90N80036();
  PROCEDURE jif90N799340(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("Flash")) THEN RETURN jr90l2i(Math9090s90round9019090hD((l90progress * jr90d(jr90d(this.f90opacity))))) ELSE RETURN this.f90opacity END;
  END jif90N799340;
  PROCEDURE jif90N7994993(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("Horizontal")) THEN RETURN jr90l2i(Math9090s90round9019090hD((l90progress * jr90d(jr90d(l90width))))) ELSE RETURN l90width END;
  END jif90N7994993;
  PROCEDURE jif90N7996099(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("Vertical")) THEN RETURN jr90l2i(Math9090s90round9019090hD((l90progress * jr90d(jr90d(l90height))))) ELSE RETURN l90height END;
  END jif90N7996099;
  PROCEDURE jtry90N80036();
  BEGIN
                jm90setColor9019090hI9090cGraphics(l90graphics, jr90borI((-16777216), this.f90color));
                IF jr90exc # NIL THEN RETURN END;
                IF l90circle THEN
                    jm90fillArc9069090hIIIIII9090cGraphics(l90graphics, ((l90left + jr90idiv(l90width, 2)) - l90radius), ((l90top + jr90idiv(l90height, 2)) - l90radius), (l90radius * 2), (l90radius * 2), 0, 360);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90fillRect9049090hIIII9090cGraphics(l90graphics, l90left, l90top, l90w, l90h);
                    IF jr90exc # NIL THEN RETURN END;
                END;
  END jtry90N80036;
BEGIN
        l90progress := GDFlashTransition9090u90progress9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90progress <= jr90d(0.0D0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90left := jm90getClipX9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90top := jm90getClipY9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90width := jm90getClipWidth9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90height := jm90getClipHeight9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90width <= 0) OR (l90height <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90alpha := jif90N799340();
        IF jr90exc # NIL THEN RETURN END;
        IF (l90alpha = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90w := jif90N7994993();
        IF jr90exc # NIL THEN RETURN END;
        l90h := jif90N7996099();
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90w = 0) OR (l90h = 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90circle := (jm90equals9019090hT9090cString(this.f90type, jr90str("Circular")) & (l90progress < jr90d(1.0D0)));
        IF jr90exc # NIL THEN RETURN END;
        l90radius := jr90d2i(Math9090s90ceil9019090hD(((((Math9090s90hypot9029090hII(l90width, l90height) * 0.5D0) + jr90d(1.0D0))) * l90progress)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90alpha = 255) THEN
            l90original := jm90getColor9009090h9090cGraphics(l90graphics);
            IF jr90exc # NIL THEN RETURN END;
            jtbrk90N80036 := FALSE; jtcont90N80036 := FALSE; jres90N80036 := NIL;
            jtry90N80036(); jres90N80036 := jr90takeExc();
            IF jres90N80036 # NIL THEN
                jexc90N80036 := jr90excObj(jres90N80036);
                IF jr90exc # NIL THEN RETURN END;
                IF TRUE THEN
                jm90setColor9019090hI9090cGraphics(l90graphics, l90original);
                IF jr90exc # NIL THEN RETURN END;
                    jr90throw(jres90N80036);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
                jm90setColor9019090hI9090cGraphics(l90graphics, l90original);
                IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90row) < l90w) THEN
            this.f90row := jr90newIntArray(l90w);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        Arrays9090s90fill9029090hAII(this.f90row, jr90borI((jr90ishl(l90alpha, 24)), this.f90color));
        IF jr90exc # NIL THEN RETURN END;
        l90y := 0;
        LOOP
            IF ~((l90y < l90h)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90inset := 0;
            IF l90circle THEN
                l90dy := (l90y - jr90idiv(l90height, 2));
                IF jr90exc # NIL THEN RETURN END;
                IF (Math9090s90abs9019090hI(l90dy) >= l90radius) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90half := jr90d2i(Math9090s90sqrt9019090hD(((jr90d(l90radius) * jr90d(jr90d(l90radius))) - (jr90d(l90dy) * jr90d(jr90d(l90dy))))));
                IF jr90exc # NIL THEN RETURN END;
                l90inset := Math9090s90max9029090hII(0, (jr90idiv(l90width, 2) - l90half));
                IF jr90exc # NIL THEN RETURN END;
            END;
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90row, 0, l90w, (l90left + l90inset), (l90top + l90y), (l90w - (2 * l90inset)), 1, TRUE);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90y := l90y + 1;
        END;
END m90paint9019090pO90rV;

