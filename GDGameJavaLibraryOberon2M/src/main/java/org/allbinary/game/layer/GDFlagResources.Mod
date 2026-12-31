(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDFlagResources extends FlagGameResources*)
TYPE
  GDFlagResources* = POINTER TO GDFlagResourcesDesc;
  GDFlagResourcesDesc* = RECORD (FlagGameResourcesDesc)
  END;
VAR
  GDFlagResources9090sinit: BOOLEAN;
  GDFlagResources9090sv90instance*: Object;
PROCEDURE GDFlagResources9090sget90instance*(): Object; BEGIN GDFlagResources9090clinit(); RETURN GDFlagResources9090sv90instance END GDFlagResources9090sget90instance;
PROCEDURE GDFlagResources9090sset90instance*(v: Object): Object; BEGIN GDFlagResources9090clinit(); GDFlagResources9090sv90instance := v; RETURN v END GDFlagResources9090sset90instance;
PROCEDURE GDFlagResources9090clinit*();
BEGIN
    IF GDFlagResources9090sinit THEN RETURN END;
    GDFlagResources9090sinit := TRUE;
    FlagGameResources9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDFlagResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDFlagResources9090clinit;
PROCEDURE GDFlagResources9090initFields*(this: GDFlagResources);
BEGIN
END GDFlagResources9090initFields;
PROCEDURE GDFlagResources9090s90getInstance9009090p*(): Object;
BEGIN
    GDFlagResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GDFlagResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GDFlagResources9090sget90instance(), GDFlagResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GDFlagResources(GDFlagResources9090sget90instance());
    RETURN NIL;
END GDFlagResources9090s90getInstance9009090p;
PROCEDURE GDFlagResources9090init9009090p*(this: GDFlagResources);
  VAR
    l90ROOT: Object;
    l90SMALL: Object;
    l90MEDIUM: Object;
    l90SIZE90FOUR: Object;
    l90SIZE90FIVE: Object;
    l90SIZE90SIX: Object;
    l90SIZE: JObjArray;
BEGIN
    FlagGameResources9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFlagResources9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90ROOT := jr90str("/gd_flag");
        IF jr90exc # NIL THEN RETURN END;
        l90SMALL := jr90str("_64_by_64.png");
        IF jr90exc # NIL THEN RETURN END;
        l90MEDIUM := l90SMALL;
        l90SIZE90FOUR := l90SMALL;
        l90SIZE90FIVE := l90SMALL;
        l90SIZE90SIX := l90SMALL;
        l90SIZE := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(5), 0, l90SMALL), 1, l90MEDIUM), 2, l90SIZE90FOUR), 3, l90SIZE90FIVE), 4, l90SIZE90SIX);
        IF jr90exc # NIL THEN RETURN END;
        GDFlagResources9090super90init9029090hTAT(this, l90ROOT, l90SIZE);
        IF jr90exc # NIL THEN RETURN END;
        this.f90NAME := jr90str("Player Waypoint");
        IF jr90exc # NIL THEN RETURN END;
END GDFlagResources9090init9009090p;
PROCEDURE GDFlagResources9090new9009090p*(): Object;
  VAR this: GDFlagResources;
BEGIN
    GDFlagResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFlagResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFlagResources9090new9009090p;

