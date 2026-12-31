(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDEffect extends Object*)
TYPE
  GDEffect* = POINTER TO GDEffectDesc;
  GDEffectDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90effectType*: Object;
    f90doubleParameterMap*: Object;
    f90stringParameterMap*: Object;
    f90booleanParameterMap*: Object;
  END;
VAR
  GDEffect9090sinit: BOOLEAN;
PROCEDURE GDEffect9090clinit*();
BEGIN
    IF GDEffect9090sinit THEN RETURN END;
    GDEffect9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDEffect9090clinit;
PROCEDURE GDEffect9090initFields*(this: GDEffect);
BEGIN
    this.f90doubleParameterMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringParameterMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90booleanParameterMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDEffect9090initFields;
PROCEDURE GDEffect9090init9019090pO*(this: GDEffect; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEffect9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90effectType := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90EFFECT90TYPE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDEffect9090init9019090pO;
PROCEDURE GDEffect9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDEffect;
BEGIN
    GDEffect9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEffect9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEffect9090new9019090pO;

