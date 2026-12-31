(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDRepeatEvent extends GDStandardEvent*)
TYPE
  GDRepeatEvent* = POINTER TO GDRepeatEventDesc;
  GDRepeatEventDesc* = RECORD (GDStandardEventDesc)
    f90repeatNumberExpression*: Object;
    f90repeatNumberExpressionSelected*: BOOLEAN;
  END;
VAR
  GDRepeatEvent9090sinit: BOOLEAN;
PROCEDURE GDRepeatEvent9090clinit*();
BEGIN
    IF GDRepeatEvent9090sinit THEN RETURN END;
    GDRepeatEvent9090sinit := TRUE;
    GDStandardEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRepeatEvent9090clinit;
PROCEDURE GDRepeatEvent9090initFields*(this: GDRepeatEvent);
BEGIN
    this.f90repeatNumberExpressionSelected := FALSE;
END GDRepeatEvent9090initFields;
PROCEDURE GDRepeatEvent9090init9029090pTO*(this: GDRepeatEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
        GDStandardEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDRepeatEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90repeatNumberExpression := GDExpression9090new9019090hT(jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90REPEAT90EXPRESSION9090cGDProjectStrings(l90gdProjectStrings)));
        IF jr90exc # NIL THEN RETURN END;
END GDRepeatEvent9090init9029090pTO;
PROCEDURE GDRepeatEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDRepeatEvent;
BEGIN
    GDRepeatEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRepeatEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRepeatEvent9090new9029090pTO;

