(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDSwtPointer extends GDPointer*)
TYPE
  GDSwtPointer* = POINTER TO GDSwtPointerDesc;
  GDSwtPointerDesc* = RECORD (GDPointerDesc)
    f90tracking*: BOOLEAN;
  END;
VAR
  GDSwtPointer9090sinit: BOOLEAN;
PROCEDURE GDSwtPointer9090clinit*();
BEGIN
    IF GDSwtPointer9090sinit THEN RETURN END;
    GDSwtPointer9090sinit := TRUE;
    GDPointer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSwtPointer9090clinit;
PROCEDURE GDSwtPointer9090initFields*(this: GDSwtPointer);
BEGIN
END GDSwtPointer9090initFields;
PROCEDURE GDSwtPointer9090init9009090p*(this: GDSwtPointer);
BEGIN
    GDPointer9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSwtPointer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSwtPointer9090init9009090p;
PROCEDURE GDSwtPointer9090new9009090p*(): Object;
  VAR this: GDSwtPointer;
BEGIN
    GDSwtPointer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSwtPointer9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtPointer9090new9009090p;
PROCEDURE (VAR this: GDSwtPointerDesc) m90watchButtons9009090p90rV*();
  VAR
    l90display: Object;
BEGIN
        l90display := EclipseDisplay9090s90getDefault9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isDisposed9009090h9090cEclipseDisplay(l90display) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90asyncExec9019090hO9090cEclipseDisplay(l90display, GDSwtPointer9019090anew(this.jself, l90display));
        IF jr90exc # NIL THEN RETURN END;
END m90watchButtons9009090p90rV;
PROCEDURE (VAR this: GDSwtPointerDesc) m90updateCursor9019090pZ90rV*(l90show: BOOLEAN);
  VAR
    l90display: Object;
BEGIN
        l90display := EclipseDisplay9090s90getDefault9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isDisposed9009090h9090cEclipseDisplay(l90display) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90asyncExec9019090hO9090cEclipseDisplay(l90display, GDSwtPointer9039090anew(this.jself, l90show, l90display));
        IF jr90exc # NIL THEN RETURN END;
END m90updateCursor9019090pZ90rV;

(*jclass GDSwtPointer_1 extends Runnable*)
(*jouter GDSwtPointer_1 GDSwtPointer inner*)
TYPE
  GDSwtPointer901* = POINTER TO GDSwtPointer901Desc;
  GDSwtPointer901Desc* = RECORD (RunnableDesc)
    f90jouter90GDSwtPointer901*: Object;
    f90c90display*: Object;
  END;
VAR
  GDSwtPointer9019090sinit: BOOLEAN;
PROCEDURE GDSwtPointer9019090clinit*(); BEGIN END GDSwtPointer9019090clinit;
PROCEDURE GDSwtPointer9019090initFields*(this: GDSwtPointer901);
BEGIN
END GDSwtPointer9019090initFields;
PROCEDURE GDSwtPointer9019090anew*(l90jouter: Object; c90display: Object): Object;
  VAR this: GDSwtPointer901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDSwtPointer901 := l90jouter;
    this.f90c90display := c90display;
    Runnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDSwtPointer9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtPointer9019090anew;
PROCEDURE (VAR this: GDSwtPointer901Desc) m90run9009090p90rV*();
BEGIN
                IF (jgetf90tracking(this.f90jouter90GDSwtPointer901) OR jm90isDisposed9009090h9090cEclipseDisplay(this.f90c90display)) THEN
                    RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90tracking(this.f90jouter90GDSwtPointer901), TRUE);
                IF jr90exc # NIL THEN RETURN END;
                jm90addFilter9029090hIO9090cEclipseDisplay(this.f90c90display, SWT9090sget90MouseDown(), GDSwtPointer9029090anew(this.jself));
                IF jr90exc # NIL THEN RETURN END;
END m90run9009090p90rV;

(*jclass GDSwtPointer_2 extends Listener*)
(*jouter GDSwtPointer_2 GDSwtPointer_1 inner*)
TYPE
  GDSwtPointer902* = POINTER TO GDSwtPointer902Desc;
  GDSwtPointer902Desc* = RECORD (ListenerDesc)
    f90jouter90GDSwtPointer902*: Object;
  END;
VAR
  GDSwtPointer9029090sinit: BOOLEAN;
PROCEDURE GDSwtPointer9029090clinit*(); BEGIN END GDSwtPointer9029090clinit;
PROCEDURE GDSwtPointer9029090initFields*(this: GDSwtPointer902);
BEGIN
END GDSwtPointer9029090initFields;
PROCEDURE GDSwtPointer9029090anew*(l90jouter: Object): Object;
  VAR this: GDSwtPointer902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDSwtPointer902 := l90jouter;
    Listener9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDSwtPointer9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtPointer9029090anew;
(*jparams GDSwtPointer_2__m_handleEvent_1__pO_rV Event*)
PROCEDURE (VAR this: GDSwtPointer902Desc) m90handleEvent9019090pO90rV*(l90event: Object);
BEGIN
                        jm90recordButton9019090hI(this.f90jouter90GDSwtPointer902, jgetf90button9090cEvent(l90event));
                        IF jr90exc # NIL THEN RETURN END;
END m90handleEvent9019090pO90rV;

(*jclass GDSwtPointer_3 extends Runnable*)
(*jouter GDSwtPointer_3 GDSwtPointer inner*)
TYPE
  GDSwtPointer903* = POINTER TO GDSwtPointer903Desc;
  GDSwtPointer903Desc* = RECORD (RunnableDesc)
    f90jouter90GDSwtPointer903*: Object;
    f90c90show*: BOOLEAN;
    f90c90display*: Object;
  END;
VAR
  GDSwtPointer9039090sinit: BOOLEAN;
PROCEDURE GDSwtPointer9039090clinit*(); BEGIN END GDSwtPointer9039090clinit;
PROCEDURE GDSwtPointer9039090initFields*(this: GDSwtPointer903);
BEGIN
END GDSwtPointer9039090initFields;
PROCEDURE GDSwtPointer9039090anew*(l90jouter: Object; c90show: BOOLEAN; c90display: Object): Object;
  VAR this: GDSwtPointer903;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDSwtPointer903 := l90jouter;
    this.f90c90show := c90show;
    this.f90c90display := c90display;
    Runnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDSwtPointer9039090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtPointer9039090anew;
PROCEDURE (VAR this: GDSwtPointer903Desc) m90run9009090p90rV*();
  VAR
    l90key: Object;
    l90image: Object;
    l90hidden: Object;
    l90shell: Object;
    jfi90N990337: INTEGER;
    jfit90N990337: JObjArray;
BEGIN
                jfit90N990337 := jm90getShells9009090h9090cEclipseDisplay(this.f90c90display);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N990337 := 0;
                LOOP
                    IF jfi90N990337 >= jfit90N990337.jlen THEN EXIT END;
                    LOOP
                        l90shell := jfit90N990337.a[jfi90N990337]; jfi90N990337 := jfi90N990337 + 1;
                    IF (jm90isDisposed9009090h9090cShell(l90shell) OR (jm90getParent9009090h9090cShell(l90shell) # NIL)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90key := jm90getName9009090h(jr90classNamed(jr90str("GDSwtPointer")));
                    IF jr90exc # NIL THEN RETURN END;
                    IF this.f90c90show THEN
                        IF jisa90Cursor(jm90getData9019090hT9090cShell(l90shell, l90key)) THEN
                            jm90setCursor9019090hO9090cShell(l90shell, jcast90Cursor(jm90getData9019090hT9090cShell(l90shell, jr90concat(l90key, jr90str(".original")))));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        IF (~(jisa90Cursor(jm90getData9019090hT9090cShell(l90shell, l90key)))) THEN
                            l90image := ImageData9090new9049090hIIIO(16, 16, 24, PaletteData9090new9039090hIII(16711680, 65280, 255));
                            IF jr90exc # NIL THEN RETURN END;
                            jr90setget(jgetf90alphaData9090cImageData(l90image), jr90newIntArray(256));
                            IF jr90exc # NIL THEN RETURN END;
                            l90hidden := Cursor9090new9049090hOOII(this.f90c90display, l90image, 0, 0);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90setData9029090hTO9090cShell(l90shell, l90key, l90hidden);
                            IF jr90exc # NIL THEN RETURN END;
                            jm90addListener9029090hIO9090cShell(l90shell, SWT9090sget90Dispose(), GDSwtPointer9049090anew(this.jself, l90hidden));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90getCursor9009090h9090cShell(l90shell) # jm90getData9019090hT9090cShell(l90shell, l90key)) THEN
                            jm90setData9029090hTU9090cShell(l90shell, jr90concat(l90key, jr90str(".original")), jm90getCursor9009090h9090cShell(l90shell));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90setCursor9019090hO9090cShell(l90shell, jcast90Cursor(jm90getData9019090hT9090cShell(l90shell, l90key)));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                        EXIT;
                    END;
                END;
END m90run9009090p90rV;

(*jclass GDSwtPointer_4 extends Listener*)
(*jouter GDSwtPointer_4 GDSwtPointer_3 inner*)
TYPE
  GDSwtPointer904* = POINTER TO GDSwtPointer904Desc;
  GDSwtPointer904Desc* = RECORD (ListenerDesc)
    f90jouter90GDSwtPointer904*: Object;
    f90c90hidden*: Object;
  END;
VAR
  GDSwtPointer9049090sinit: BOOLEAN;
PROCEDURE GDSwtPointer9049090clinit*(); BEGIN END GDSwtPointer9049090clinit;
PROCEDURE GDSwtPointer9049090initFields*(this: GDSwtPointer904);
BEGIN
END GDSwtPointer9049090initFields;
PROCEDURE GDSwtPointer9049090anew*(l90jouter: Object; c90hidden: Object): Object;
  VAR this: GDSwtPointer904;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDSwtPointer904 := l90jouter;
    this.f90c90hidden := c90hidden;
    Listener9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDSwtPointer9049090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtPointer9049090anew;
(*jparams GDSwtPointer_4__m_handleEvent_1__pO_rV Event*)
PROCEDURE (VAR this: GDSwtPointer904Desc) m90handleEvent9019090pO90rV*(l90event: Object);
BEGIN
                                    jm90dispose9009090h9090cCursor(this.f90c90hidden);
                                    IF jr90exc # NIL THEN RETURN END;
END m90handleEvent9019090pO90rV;

