(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GDGameSoundsFactory extends Object*)
TYPE
  GDGameSoundsFactory* = POINTER TO GDGameSoundsFactoryDesc;
  GDGameSoundsFactoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDGameSoundsFactory9090sinit: BOOLEAN;
  GDGameSoundsFactory9090sv90STATIC*: Object;
PROCEDURE GDGameSoundsFactory9090sget90STATIC*(): Object; BEGIN GDGameSoundsFactory9090clinit(); RETURN GDGameSoundsFactory9090sv90STATIC END GDGameSoundsFactory9090sget90STATIC;
PROCEDURE GDGameSoundsFactory9090sset90STATIC*(v: Object): Object; BEGIN GDGameSoundsFactory9090clinit(); GDGameSoundsFactory9090sv90STATIC := v; RETURN v END GDGameSoundsFactory9090sset90STATIC;
PROCEDURE GDGameSoundsFactory9090clinit*();
BEGIN
    IF GDGameSoundsFactory9090sinit THEN RETURN END;
    GDGameSoundsFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameSoundsFactory9090sv90STATIC := GDGameSounds9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameSoundsFactory9090clinit;
PROCEDURE GDGameSoundsFactory9090initFields*(this: GDGameSoundsFactory);
BEGIN
END GDGameSoundsFactory9090initFields;
PROCEDURE GDGameSoundsFactory9090init9009090p*(this: GDGameSoundsFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameSoundsFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameSoundsFactory9090init9009090p;
PROCEDURE GDGameSoundsFactory9090new9009090p*(): Object;
  VAR this: GDGameSoundsFactory;
BEGIN
    GDGameSoundsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameSoundsFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameSoundsFactory9090new9009090p;
PROCEDURE GDGameSoundsFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDGameSoundsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameSoundsFactory9090sget90STATIC();
    RETURN NIL;
END GDGameSoundsFactory9090s90getInstance9009090p;

