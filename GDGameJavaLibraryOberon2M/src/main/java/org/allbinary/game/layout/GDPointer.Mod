(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDPointer extends Object*)
TYPE
  GDPointer* = POINTER TO GDPointerDesc;
  GDPointerDesc* = RECORD (ObjectDesc)
    f90visible*: BOOLEAN;
    f90latestButton*: INTEGER;
  END;
VAR
  GDPointer9090sinit: BOOLEAN;
  GDPointer9090sv90instance*: Object;
PROCEDURE GDPointer9090sget90instance*(): Object; BEGIN GDPointer9090clinit(); RETURN GDPointer9090sv90instance END GDPointer9090sget90instance;
PROCEDURE GDPointer9090sset90instance*(v: Object): Object; BEGIN GDPointer9090clinit(); GDPointer9090sv90instance := v; RETURN v END GDPointer9090sset90instance;
PROCEDURE GDPointer9090clinit*();
BEGIN
    IF GDPointer9090sinit THEN RETURN END;
    GDPointer9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDPointer9090sv90instance := GDPointer9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPointer9090clinit;
PROCEDURE GDPointer9090initFields*(this: GDPointer);
BEGIN
    this.f90visible := TRUE;
    this.f90latestButton := 1;
END GDPointer9090initFields;
PROCEDURE GDPointer9090init9009090p*(this: GDPointer);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPointer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPointer9090init9009090p;
PROCEDURE GDPointer9090new9009090p*(): Object;
  VAR this: GDPointer;
BEGIN
    GDPointer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPointer9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPointer9090new9009090p;
PROCEDURE (VAR this: GDPointerDesc) m90watchButtons9009090p90rV*();
BEGIN
END m90watchButtons9009090p90rV;
PROCEDURE (VAR this: GDPointerDesc) m90recordButton9019090pI90rV*(l90button: INTEGER);
BEGIN
        this.f90latestButton := l90button;
END m90recordButton9019090pI90rV;
PROCEDURE (VAR this: GDPointerDesc) m90latestButton9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90latestButton;
    RETURN 0;
END m90latestButton9009090p90rI;
PROCEDURE GDPointer9090s90getInstance9009090p*(): Object;
BEGIN
    GDPointer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDPointer9090sget90instance();
    RETURN NIL;
END GDPointer9090s90getInstance9009090p;
(*jparams GDPointer__s_install_1__pO GDPointer*)
PROCEDURE GDPointer9090s90install9019090pO*(l90pointer: Object);
BEGIN
    GDPointer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDPointer9090sget90instance(), l90pointer);
        IF jr90exc # NIL THEN RETURN END;
END GDPointer9090s90install9019090pO;
PROCEDURE (VAR this: GDPointerDesc) m90setVisible9019090pZ90rV*(l90show: BOOLEAN);
BEGIN
        IF (this.f90visible # l90show) THEN
            this.f90visible := l90show;
            GDPointer9090u90updateCursor9019090hZ(this.jself, l90show);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setVisible9019090pZ90rV;
PROCEDURE (VAR this: GDPointerDesc) m90updateCursor9019090pZ90rV*(l90show: BOOLEAN);
BEGIN
END m90updateCursor9019090pZ90rV;

