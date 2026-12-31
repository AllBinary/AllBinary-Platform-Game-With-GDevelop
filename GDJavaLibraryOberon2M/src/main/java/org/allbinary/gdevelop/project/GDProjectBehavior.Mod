(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.project*)

(*jclass GDProjectBehavior extends Object*)
TYPE
  GDProjectBehavior* = POINTER TO GDProjectBehaviorDesc;
  GDProjectBehaviorDesc* = RECORD (ObjectDesc)
    f90type*: Object;
  END;
VAR
  GDProjectBehavior9090sinit: BOOLEAN;
  GDProjectBehavior9090sv90NULL90GDBEHAVIOR*: Object;
PROCEDURE GDProjectBehavior9090sget90NULL90GDBEHAVIOR*(): Object; BEGIN GDProjectBehavior9090clinit(); RETURN GDProjectBehavior9090sv90NULL90GDBEHAVIOR END GDProjectBehavior9090sget90NULL90GDBEHAVIOR;
PROCEDURE GDProjectBehavior9090sset90NULL90GDBEHAVIOR*(v: Object): Object; BEGIN GDProjectBehavior9090clinit(); GDProjectBehavior9090sv90NULL90GDBEHAVIOR := v; RETURN v END GDProjectBehavior9090sset90NULL90GDBEHAVIOR;
PROCEDURE GDProjectBehavior9090clinit*();
BEGIN
    IF GDProjectBehavior9090sinit THEN RETURN END;
    GDProjectBehavior9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDProjectBehavior9090sv90NULL90GDBEHAVIOR := GDProjectBehavior9090new9019090hT(jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
    IF jr90exc # NIL THEN RETURN END;
END GDProjectBehavior9090clinit;
PROCEDURE GDProjectBehavior9090initFields*(this: GDProjectBehavior);
BEGIN
END GDProjectBehavior9090initFields;
PROCEDURE GDProjectBehavior9090init9019090pT*(this: GDProjectBehavior; l90type: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDProjectBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90type := l90type;
END GDProjectBehavior9090init9019090pT;
PROCEDURE GDProjectBehavior9090new9019090pT*(l90type: Object): Object;
  VAR this: GDProjectBehavior;
BEGIN
    GDProjectBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDProjectBehavior9090init9019090pT(this, l90type);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDProjectBehavior9090new9019090pT;

