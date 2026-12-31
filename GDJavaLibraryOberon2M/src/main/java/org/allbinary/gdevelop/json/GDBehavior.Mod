(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDBehavior extends Object*)
TYPE
  GDBehavior* = POINTER TO GDBehaviorDesc;
  GDBehaviorDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90type*: Object;
    f90jsonObject*: Object;
  END;
VAR
  GDBehavior9090sinit: BOOLEAN;
PROCEDURE GDBehavior9090clinit*();
BEGIN
    IF GDBehavior9090sinit THEN RETURN END;
    GDBehavior9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDBehavior9090clinit;
PROCEDURE GDBehavior9090initFields*(this: GDBehavior);
BEGIN
END GDBehavior9090initFields;
PROCEDURE GDBehavior9090init9019090pO*(this: GDBehavior; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90type := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TYPE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90jsonObject := l90jsonObject;
END GDBehavior9090init9019090pO;
PROCEDURE GDBehavior9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDBehavior;
BEGIN
    GDBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBehavior9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBehavior9090new9019090pO;

