(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event*)

(*jclass GDExpression extends Object*)
TYPE
  GDExpression* = POINTER TO GDExpressionDesc;
  GDExpressionDesc* = RECORD (ObjectDesc)
    f90plainString*: Object;
  END;
VAR
  GDExpression9090sinit: BOOLEAN;
PROCEDURE GDExpression9090clinit*();
BEGIN
    IF GDExpression9090sinit THEN RETURN END;
    GDExpression9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExpression9090clinit;
PROCEDURE GDExpression9090initFields*(this: GDExpression);
BEGIN
END GDExpression9090initFields;
PROCEDURE GDExpression9090init9019090pT*(this: GDExpression; l90plainString: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDExpression9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90plainString := l90plainString;
END GDExpression9090init9019090pT;
PROCEDURE GDExpression9090new9019090pT*(l90plainString: Object): Object;
  VAR this: GDExpression;
BEGIN
    GDExpression9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExpression9090init9019090pT(this, l90plainString);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExpression9090new9019090pT;
PROCEDURE (VAR this: GDExpressionDesc) m90toString9009090p90rT*(): Object;
BEGIN
        RETURN this.f90plainString;
    RETURN NIL;
END m90toString9009090p90rT;

