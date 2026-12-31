(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameMenuPaintable extends GameScrollMenuPaintable*)
TYPE
  GDGameMenuPaintable* = POINTER TO GDGameMenuPaintableDesc;
  GDGameMenuPaintableDesc* = RECORD (GameScrollMenuPaintableDesc)
  END;
VAR
  GDGameMenuPaintable9090sinit: BOOLEAN;
PROCEDURE GDGameMenuPaintable9090clinit*();
BEGIN
    IF GDGameMenuPaintable9090sinit THEN RETURN END;
    GDGameMenuPaintable9090sinit := TRUE;
    GameScrollMenuPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameMenuPaintable9090clinit;
PROCEDURE GDGameMenuPaintable9090initFields*(this: GDGameMenuPaintable);
BEGIN
END GDGameMenuPaintable9090initFields;
PROCEDURE GDGameMenuPaintable9090init9019090pO*(this: GDGameMenuPaintable; l90paintable: Object);
BEGIN
        GameScrollMenuPaintable9090init9049090hOOOO(this, MainGameDemoStatePaintable9090new9029090hOO(OwnershipPaintable9090s90getInstance9009090h(), l90paintable), OwnershipPaintable9090s90getInstance9009090h(), GDGameHelpPaintable9090s90getInstance9009090h(), jgetf90YELLOW9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGameMenuPaintable9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameMenuPaintable9090init9019090pO;
PROCEDURE GDGameMenuPaintable9090new9019090pO*(l90paintable: Object): Object;
  VAR this: GDGameMenuPaintable;
BEGIN
    GDGameMenuPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameMenuPaintable9090init9019090pO(this, l90paintable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameMenuPaintable9090new9019090pO;

