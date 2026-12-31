(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDRelativePointer extends Object*)
TYPE
  GDRelativePointer* = POINTER TO GDRelativePointerDesc;
  GDRelativePointerDesc* = RECORD (ObjectDesc)
    f90active*: BOOLEAN;
    f90contact*: BOOLEAN;
    f90releaseWithContact*: BOOLEAN;
    f90contactId*: INTEGER;
    f90x*: INTEGER;
    f90y*: INTEGER;
    f90sampled*: BOOLEAN;
    f90dx*: LONGREAL;
    f90dy*: LONGREAL;
    f90touchSpeed*: LONGREAL;
  END;
VAR
  GDRelativePointer9090sinit: BOOLEAN;
  GDRelativePointer9090sv90DEFAULT90TOUCH90SPEED*: LONGREAL;
PROCEDURE GDRelativePointer9090sget90DEFAULT90TOUCH90SPEED*(): LONGREAL; BEGIN GDRelativePointer9090clinit(); RETURN GDRelativePointer9090sv90DEFAULT90TOUCH90SPEED END GDRelativePointer9090sget90DEFAULT90TOUCH90SPEED;
PROCEDURE GDRelativePointer9090sset90DEFAULT90TOUCH90SPEED*(v: LONGREAL): LONGREAL; BEGIN GDRelativePointer9090clinit(); GDRelativePointer9090sv90DEFAULT90TOUCH90SPEED := v; RETURN v END GDRelativePointer9090sset90DEFAULT90TOUCH90SPEED;
PROCEDURE GDRelativePointer9090clinit*();
BEGIN
    IF GDRelativePointer9090sinit THEN RETURN END;
    GDRelativePointer9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRelativePointer9090sv90DEFAULT90TOUCH90SPEED := 2.0D0;
END GDRelativePointer9090clinit;
PROCEDURE GDRelativePointer9090initFields*(this: GDRelativePointer);
BEGIN
    this.f90touchSpeed := GDRelativePointer9090sget90DEFAULT90TOUCH90SPEED();
    IF jr90exc # NIL THEN RETURN END;
END GDRelativePointer9090initFields;
PROCEDURE GDRelativePointer9090init9009090p*(this: GDRelativePointer);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRelativePointer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRelativePointer9090init9009090p;
PROCEDURE GDRelativePointer9090new9009090p*(): Object;
  VAR this: GDRelativePointer;
BEGIN
    GDRelativePointer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRelativePointer9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRelativePointer9090new9009090p;
PROCEDURE (VAR this: GDRelativePointerDesc) m90active9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90active;
    RETURN FALSE;
END m90active9009090p90rZ;
PROCEDURE (VAR this: GDRelativePointerDesc) m90request9029090pII90rV*(l90mouseX: INTEGER; l90mouseY: INTEGER);
BEGIN
        IF this.f90active THEN
            RETURN;
        END;
        this.f90active := TRUE;
        this.f90releaseWithContact := this.f90contact;
        IF (~this.f90contact) THEN
            this.f90x := l90mouseX;
            this.f90y := l90mouseY;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90sampled := TRUE;
        this.f90dx := 0.0D0;
        this.f90dy := 0.0D0;
END m90request9029090pII90rV;
PROCEDURE (VAR this: GDRelativePointerDesc) m90exit9009090p90rV*();
BEGIN
        this.f90active := FALSE;
        this.f90releaseWithContact := FALSE;
        this.f90dx := 0.0D0;
        this.f90dy := 0.0D0;
END m90exit9009090p90rV;
PROCEDURE (VAR this: GDRelativePointerDesc) m90reset9009090p90rV*();
BEGIN
        GDRelativePointer9090u90exit9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        this.f90contact := FALSE;
        this.f90sampled := FALSE;
        this.f90touchSpeed := GDRelativePointer9090sget90DEFAULT90TOUCH90SPEED();
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
(*jparams GDRelativePointer__m_pressed_2__pIO_rV _,GPoint*)
PROCEDURE (VAR this: GDRelativePointerDesc) m90pressed9029090pIO90rV*(l90id: INTEGER; l90point: Object);
BEGIN
        IF (this.f90contact & (this.f90contactId # l90id)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90contact := TRUE;
        this.f90contactId := l90id;
        this.f90x := jm90getX9009090h9090cGPoint(l90point);
        IF jr90exc # NIL THEN RETURN END;
        this.f90y := jm90getY9009090h9090cGPoint(l90point);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sampled := TRUE;
END m90pressed9029090pIO90rV;
(*jparams GDRelativePointer__m_moved_3__pIOZ_rV _,GPoint,_*)
PROCEDURE (VAR this: GDRelativePointerDesc) m90moved9039090pIOZ90rV*(l90id: INTEGER; l90point: Object; l90ended: BOOLEAN);
BEGIN
        IF ((~this.f90contact) OR (l90id # this.f90contactId)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90active THEN
            this.f90dx := (this.f90dx + (jr90d(jr90d(((jm90getX9009090h9090cGPoint(l90point) - this.f90x)))) * this.f90touchSpeed));
            IF jr90exc # NIL THEN RETURN END;
            this.f90dy := (this.f90dy + (jr90d(jr90d(((jm90getY9009090h9090cGPoint(l90point) - this.f90y)))) * this.f90touchSpeed));
            IF jr90exc # NIL THEN RETURN END;
        END;
        this.f90x := jm90getX9009090h9090cGPoint(l90point);
        IF jr90exc # NIL THEN RETURN END;
        this.f90y := jm90getY9009090h9090cGPoint(l90point);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sampled := TRUE;
        IF l90ended THEN
            this.f90contact := FALSE;
            IF this.f90releaseWithContact THEN
                GDRelativePointer9090u90exit9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
END m90moved9039090pIOZ90rV;
PROCEDURE (VAR this: GDRelativePointerDesc) m90hover9029090pII90rV*(l90mouseX: INTEGER; l90mouseY: INTEGER);
BEGIN
        IF (((~this.f90active) OR this.f90contact) OR this.f90sampled) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90dx := (this.f90dx + jr90d(jr90d((l90mouseX - this.f90x))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90dy := (this.f90dy + jr90d(jr90d((l90mouseY - this.f90y))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90x := l90mouseX;
        this.f90y := l90mouseY;
        this.f90sampled := TRUE;
END m90hover9029090pII90rV;
PROCEDURE (VAR this: GDRelativePointerDesc) m90finishFrame9009090p90rV*();
BEGIN
        this.f90sampled := FALSE;
        this.f90dx := 0.0D0;
        this.f90dy := 0.0D0;
END m90finishFrame9009090p90rV;

