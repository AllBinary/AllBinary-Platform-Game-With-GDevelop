(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameHelpPaintable extends HelpPaintable*)
TYPE
  GDGameHelpPaintable* = POINTER TO GDGameHelpPaintableDesc;
  GDGameHelpPaintableDesc* = RECORD (HelpPaintableDesc)
  END;
VAR
  GDGameHelpPaintable9090sinit: BOOLEAN;
  GDGameHelpPaintable9090sv90SINGLETON*: Object;
PROCEDURE GDGameHelpPaintable9090sget90SINGLETON*(): Object; BEGIN GDGameHelpPaintable9090clinit(); RETURN GDGameHelpPaintable9090sv90SINGLETON END GDGameHelpPaintable9090sget90SINGLETON;
PROCEDURE GDGameHelpPaintable9090sset90SINGLETON*(v: Object): Object; BEGIN GDGameHelpPaintable9090clinit(); GDGameHelpPaintable9090sv90SINGLETON := v; RETURN v END GDGameHelpPaintable9090sset90SINGLETON;
PROCEDURE GDGameHelpPaintable9090clinit*();
BEGIN
    IF GDGameHelpPaintable9090sinit THEN RETURN END;
    GDGameHelpPaintable9090sinit := TRUE;
    HelpPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameHelpPaintable9090sv90SINGLETON := GDGameHelpPaintable9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameHelpPaintable9090clinit;
PROCEDURE GDGameHelpPaintable9090initFields*(this: GDGameHelpPaintable);
BEGIN
END GDGameHelpPaintable9090initFields;
PROCEDURE GDGameHelpPaintable9090s90getInstance9009090p*(): Object;
BEGIN
    GDGameHelpPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameHelpPaintable9090sget90SINGLETON();
    RETURN NIL;
END GDGameHelpPaintable9090s90getInstance9009090p;
PROCEDURE GDGameHelpPaintable9090init9009090p*(this: GDGameHelpPaintable);
BEGIN
        HelpPaintable9090init9039090hTOO(this, jr90str("Help Screen"), jgetf90BLACK9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()), jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGameHelpPaintable9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        GDGameHelpPaintable9090u90setInputInfoP9019090hAT(this, jr90putObj(jr90putObj(jr90newObjArray(2), 0, jr90str("Line 1")), 1, jr90str("Line 2")));
        IF jr90exc # NIL THEN RETURN END;
END GDGameHelpPaintable9090init9009090p;
PROCEDURE GDGameHelpPaintable9090new9009090p*(): Object;
  VAR this: GDGameHelpPaintable;
BEGIN
    GDGameHelpPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameHelpPaintable9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameHelpPaintable9090new9009090p;

