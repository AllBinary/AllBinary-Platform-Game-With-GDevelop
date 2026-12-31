(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDForEachChildVariableEvent extends GDStandardEvent*)
TYPE
  GDForEachChildVariableEvent* = POINTER TO GDForEachChildVariableEventDesc;
  GDForEachChildVariableEventDesc* = RECORD (GDStandardEventDesc)
    f90valueIteratorVariableName*: Object;
    f90keyIteratorVariableName*: Object;
    f90iterableVariableName*: Object;
  END;
VAR
  GDForEachChildVariableEvent9090sinit: BOOLEAN;
PROCEDURE GDForEachChildVariableEvent9090clinit*();
BEGIN
    IF GDForEachChildVariableEvent9090sinit THEN RETURN END;
    GDForEachChildVariableEvent9090sinit := TRUE;
    GDStandardEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDForEachChildVariableEvent9090clinit;
PROCEDURE GDForEachChildVariableEvent9090initFields*(this: GDForEachChildVariableEvent);
BEGIN
END GDForEachChildVariableEvent9090initFields;
PROCEDURE GDForEachChildVariableEvent9090init9029090pTO*(this: GDForEachChildVariableEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
        GDStandardEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDForEachChildVariableEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90valueIteratorVariableName := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90VALUE90ITERATOR90VARIABLE90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90keyIteratorVariableName := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90KEY90ITERATOR90VARIABLE90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90iterableVariableName := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90ITERABLE90VARIABLE90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDForEachChildVariableEvent9090init9029090pTO;
PROCEDURE GDForEachChildVariableEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDForEachChildVariableEvent;
BEGIN
    GDForEachChildVariableEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDForEachChildVariableEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDForEachChildVariableEvent9090new9029090pTO;

