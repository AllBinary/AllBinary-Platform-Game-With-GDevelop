(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDTitleMenu extends Object*)
TYPE
  GDTitleMenu* = POINTER TO GDTitleMenuDesc;
  GDTitleMenuDesc* = RECORD (ObjectDesc)
    f90horizontal*: BOOLEAN;
    f90keyboard*: BOOLEAN;
    f90names*: JObjArray;
    f90disabled*: JBoolArray;
    f90bounds*: JIntArray;
    f90selected*: INTEGER;
    f90clicked*: Object;
    f90lastFrame*: LONGINT;
    f90focused*: BOOLEAN;
    f90initialized*: BOOLEAN;
    f90initialVisibility*: BOOLEAN;
  END;
VAR
  GDTitleMenu9090sinit: BOOLEAN;
  GDTitleMenu9090sv90EMPTY*: Object;
PROCEDURE GDTitleMenu9090sget90EMPTY*(): Object; BEGIN GDTitleMenu9090clinit(); RETURN GDTitleMenu9090sv90EMPTY END GDTitleMenu9090sget90EMPTY;
PROCEDURE GDTitleMenu9090sset90EMPTY*(v: Object): Object; BEGIN GDTitleMenu9090clinit(); GDTitleMenu9090sv90EMPTY := v; RETURN v END GDTitleMenu9090sset90EMPTY;
PROCEDURE GDTitleMenu9090clinit*();
BEGIN
    IF GDTitleMenu9090sinit THEN RETURN END;
    GDTitleMenu9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDTitleMenu9090sv90EMPTY := GDTitleMenu9090new9049090hZZATAI(FALSE, FALSE, jr90newObjArray(0), jr90newIntArray(0));
    IF jr90exc # NIL THEN RETURN END;
END GDTitleMenu9090clinit;
PROCEDURE GDTitleMenu9090initFields*(this: GDTitleMenu);
BEGIN
    this.f90clicked := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDTitleMenu9090initFields;
PROCEDURE GDTitleMenu9090init9049090pZZATAI*(this: GDTitleMenu; l90horizontal: BOOLEAN; l90keyboard: BOOLEAN; l90names: JObjArray; l90bounds: JIntArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTitleMenu9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90horizontal := l90horizontal;
        this.f90keyboard := l90keyboard;
        this.f90names := l90names;
        this.f90disabled := jr90newBoolArray(jr90alen(l90names));
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds := l90bounds;
END GDTitleMenu9090init9049090pZZATAI;
PROCEDURE GDTitleMenu9090new9049090pZZATAI*(l90horizontal: BOOLEAN; l90keyboard: BOOLEAN; l90names: JObjArray; l90bounds: JIntArray): Object;
  VAR this: GDTitleMenu;
BEGIN
    GDTitleMenu9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTitleMenu9090init9049090pZZATAI(this, l90horizontal, l90keyboard, l90names, l90bounds);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTitleMenu9090new9049090pZZATAI;
PROCEDURE (VAR this: GDTitleMenuDesc) m90clicked9009090p90rT*(): Object;
BEGIN
        RETURN this.f90clicked;
    RETURN NIL;
END m90clicked9009090p90rT;
PROCEDURE (VAR this: GDTitleMenuDesc) m90move9019090pI90rV*(l90step: INTEGER);
  VAR
    l90i: INTEGER;
BEGIN
        l90i := 0;
        LOOP
            IF ~((l90i < jr90alen(this.f90names))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90selected := jr90irem((((this.f90selected + l90step) + jr90alen(this.f90names))), jr90alen(this.f90names));
            IF jr90exc # NIL THEN RETURN END;
            IF (~this.f90disabled.a[this.f90selected]) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
END m90move9019090pI90rV;
(*jparams GDTitleMenu__m_enable_2__pTZ_rV String,_*)
PROCEDURE (VAR this: GDTitleMenuDesc) m90enable9029090pTZ90rV*(l90name: Object; l90enabled: BOOLEAN);
  VAR
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jr90alen(this.f90names)) DO
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(this.f90names.a[l90i], l90name) THEN
                this.f90disabled.a[l90i] := (~l90enabled);
                IF jr90exc # NIL THEN RETURN END;
                IF ((~l90enabled) & (this.f90selected = l90i)) THEN
                    GDTitleMenu9090u90move9019090hI(this.jself, 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90enable9029090pTZ90rV;
(*jparams GDTitleMenu__m_show_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDTitleMenuDesc) m90show9029090pOZ90rV*(l90layer: Object; l90visible: BOOLEAN);
BEGIN
        IF (~this.f90initialized) THEN
            this.f90initialVisibility := l90visible;
            this.f90initialized := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setVisible9019090hZ9090cGDGameLayer(l90layer, l90visible);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clicked := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90focused := FALSE;
        this.f90selected := 0;
        IF ((jr90alen(this.f90disabled) > 0) & this.f90disabled.a[0]) THEN
            GDTitleMenu9090u90move9019090hI(this.jself, 1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90show9029090pOZ90rV;
(*jparams GDTitleMenu__m_reset_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDTitleMenuDesc) m90reset9019090pO90rV*(l90layer: Object);
  VAR
    l90i: INTEGER;
BEGIN
        this.f90lastFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jr90alen(this.f90disabled)) DO
            IF jr90exc # NIL THEN RETURN END;
            this.f90disabled.a[l90i] := FALSE;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDTitleMenu9090u90show9029090hOZ(this.jself, l90layer, this.f90initialVisibility);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9019090pO90rV;
(*jparams GDTitleMenu__m_input_2__pOO_rZ GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDTitleMenuDesc) m90input9029090pOO90rZ*(l90state: Object; l90layer: Object): BOOLEAN;
  VAR
    l90hit: INTEGER;
    l90next: BOOLEAN;
    l90previous: BOOLEAN;
  PROCEDURE ^ jif90N88232(): Object;
  PROCEDURE ^ jif90N88274(): Object;
  PROCEDURE ^ jif90N88351(): Object;
  PROCEDURE ^ jif90N883993(): Object;
  PROCEDURE ^ jif90N88475(): INTEGER;
  PROCEDURE jif90N88232(): Object;
  BEGIN
    IF this.f90horizontal THEN RETURN jr90str("Right") ELSE RETURN jr90str("Down") END;
  END jif90N88232;
  PROCEDURE jif90N88274(): Object;
  BEGIN
    IF this.f90horizontal THEN RETURN jr90str("d") ELSE RETURN jr90str("s") END;
  END jif90N88274;
  PROCEDURE jif90N88351(): Object;
  BEGIN
    IF this.f90horizontal THEN RETURN jr90str("Left") ELSE RETURN jr90str("Up") END;
  END jif90N88351;
  PROCEDURE jif90N883993(): Object;
  BEGIN
    IF this.f90horizontal THEN RETURN jr90str("a") ELSE RETURN jr90str("w") END;
  END jif90N883993;
  PROCEDURE jif90N88475(): INTEGER;
  BEGIN
    IF l90next THEN RETURN 1 ELSE RETURN (-1) END;
  END jif90N88475;
BEGIN
        IF ((~jm90isVisible9009090h9090cGDGameLayer(l90layer)) OR (jr90alen(this.f90names) = 0)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (this.f90lastFrame = jm90frameIndex9009090h9090cGDInstructionState(l90state)) THEN
            RETURN (~jm90isEmpty9009090h9090cString(this.f90clicked));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90lastFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90clicked := jr90str("");
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90hit := jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, this.f90bounds);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((l90hit >= 0) & (~this.f90disabled.a[l90hit])) THEN
            this.f90selected := l90hit;
            this.f90focused := TRUE;
            this.f90clicked := this.f90names.a[l90hit];
        ELSIF this.f90keyboard THEN
            l90next := (jm90justPressed9019090hT9090cGDInstructionState(l90state, jif90N88232()) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jif90N88274()));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90previous := (jm90justPressed9019090hT9090cGDInstructionState(l90state, jif90N88351()) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jif90N883993()));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90next OR l90previous) THEN
                GDTitleMenu9090u90move9019090hI(this.jself, jif90N88475());
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90focused := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((~this.f90disabled.a[this.f90selected]) & ((jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Return")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Space"))))) THEN
                this.f90clicked := this.f90names.a[this.f90selected];
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (~jm90isEmpty9009090h9090cString(this.f90clicked));
    RETURN FALSE;
END m90input9029090pOO90rZ;
(*jparams GDTitleMenu__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDTitleMenuDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90index: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90row: INTEGER;
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jr90alen(this.f90names)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90index := (2 + (4 * l90i));
            IF jr90exc # NIL THEN RETURN END;
            l90left := (l90x + this.f90bounds.a[l90index]);
            IF jr90exc # NIL THEN RETURN END;
            l90top := (l90y + this.f90bounds.a[(l90index + 1)]);
            IF jr90exc # NIL THEN RETURN END;
            l90width := this.f90bounds.a[(l90index + 2)];
            IF jr90exc # NIL THEN RETURN END;
            l90height := this.f90bounds.a[(l90index + 3)];
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90disabled.a[l90i] THEN
                jm90setColor9019090hI9090cGraphics(l90graphics, 3750201);
                IF jr90exc # NIL THEN RETURN END;
                l90row := 0;
        WHILE (l90row < l90height) DO
            IF jr90exc # NIL THEN RETURN END;
                    jm90fillRect9049090hIIII9090cGraphics(l90graphics, l90left, (l90top + l90row), l90width, 1);
                    IF jr90exc # NIL THEN RETURN END;
            l90row := (l90row + 3);
            IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (this.f90focused & (l90i = this.f90selected)) THEN
                jm90setColor9019090hI9090cGraphics(l90graphics, 16777215);
                IF jr90exc # NIL THEN RETURN END;
                jm90drawRect9049090hIIII9090cGraphics(l90graphics, (l90left - 2), (l90top - 2), (l90width + 3), (l90height + 3));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

