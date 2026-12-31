(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameInputMappingHelpPaintable extends InputMappingHelpPaintable implements AnimationInterface*)
TYPE
  GDGameInputMappingHelpPaintable* = POINTER TO GDGameInputMappingHelpPaintableDesc;
  GDGameInputMappingHelpPaintableDesc* = RECORD (InputMappingHelpPaintableDesc)
  END;
VAR
  GDGameInputMappingHelpPaintable9090sinit: BOOLEAN;
  GDGameInputMappingHelpPaintable9090sv90SINGLETON*: Object;
PROCEDURE GDGameInputMappingHelpPaintable9090sget90SINGLETON*(): Object; BEGIN GDGameInputMappingHelpPaintable9090clinit(); RETURN GDGameInputMappingHelpPaintable9090sv90SINGLETON END GDGameInputMappingHelpPaintable9090sget90SINGLETON;
PROCEDURE GDGameInputMappingHelpPaintable9090sset90SINGLETON*(v: Object): Object; BEGIN GDGameInputMappingHelpPaintable9090clinit(); GDGameInputMappingHelpPaintable9090sv90SINGLETON := v; RETURN v END GDGameInputMappingHelpPaintable9090sset90SINGLETON;
PROCEDURE GDGameInputMappingHelpPaintable9090clinit*();
BEGIN
    IF GDGameInputMappingHelpPaintable9090sinit THEN RETURN END;
    GDGameInputMappingHelpPaintable9090sinit := TRUE;
    InputMappingHelpPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameInputMappingHelpPaintable9090sv90SINGLETON := GDGameInputMappingHelpPaintable9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameInputMappingHelpPaintable9090clinit;
PROCEDURE GDGameInputMappingHelpPaintable9090initFields*(this: GDGameInputMappingHelpPaintable);
BEGIN
END GDGameInputMappingHelpPaintable9090initFields;
PROCEDURE GDGameInputMappingHelpPaintable9090s90getInstance9009090p*(): Object;
BEGIN
    GDGameInputMappingHelpPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameInputMappingHelpPaintable9090sget90SINGLETON();
    RETURN NIL;
END GDGameInputMappingHelpPaintable9090s90getInstance9009090p;
PROCEDURE GDGameInputMappingHelpPaintable9090init9009090p*(this: GDGameInputMappingHelpPaintable);
BEGIN
        InputMappingHelpPaintable9090init9039090hAOOO(this, jm90get9009090h9090cGDGameGameInputMappingFactory(GDGameGameInputMappingFactory9090s90getInstance9009090h()), jgetf90BLACK9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()), jgetf90YELLOW9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGameInputMappingHelpPaintable9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameInputMappingHelpPaintable9090init9009090p;
PROCEDURE GDGameInputMappingHelpPaintable9090new9009090p*(): Object;
  VAR this: GDGameInputMappingHelpPaintable;
BEGIN
    GDGameInputMappingHelpPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameInputMappingHelpPaintable9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameInputMappingHelpPaintable9090new9009090p;
(*jparams GDGameInputMappingHelpPaintable__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDGameInputMappingHelpPaintableDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
END m90paintXY9039090pOII90rV;
(*jparams GDGameInputMappingHelpPaintable__m_paintThreedXYZ_4__pOIII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDGameInputMappingHelpPaintableDesc) m90paintThreedXYZ9049090pOIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90z: INTEGER);
BEGIN
END m90paintThreedXYZ9049090pOIII90rV;
PROCEDURE (VAR this: GDGameInputMappingHelpPaintableDesc) m90nextFrame9009090p90rV*();
BEGIN
END m90nextFrame9009090p90rV;

