(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDForEachEvent extends GDStandardEvent*)
TYPE
  GDForEachEvent* = POINTER TO GDForEachEventDesc;
  GDForEachEventDesc* = RECORD (GDStandardEventDesc)
    f90objectsToPickExpression*: Object;
    f90objectsToPickSelected*: BOOLEAN;
  END;
VAR
  GDForEachEvent9090sinit: BOOLEAN;
PROCEDURE GDForEachEvent9090clinit*();
BEGIN
    IF GDForEachEvent9090sinit THEN RETURN END;
    GDForEachEvent9090sinit := TRUE;
    GDStandardEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDForEachEvent9090clinit;
PROCEDURE GDForEachEvent9090initFields*(this: GDForEachEvent);
BEGIN
END GDForEachEvent9090initFields;
PROCEDURE GDForEachEvent9090init9029090pTO*(this: GDForEachEvent; l90type: Object; l90jsonObject: Object);
BEGIN
        GDStandardEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDForEachEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90objectsToPickExpression := GDExpression9090new9019090hT(jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        this.f90objectsToPickSelected := FALSE;
END GDForEachEvent9090init9029090pTO;
PROCEDURE GDForEachEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDForEachEvent;
BEGIN
    GDForEachEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDForEachEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDForEachEvent9090new9029090pTO;

