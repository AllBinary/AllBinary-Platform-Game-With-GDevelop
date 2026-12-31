(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass J2MEGDGameStaticInitializer extends GDGameStaticInitializer*)
TYPE
  J2MEGDGameStaticInitializer* = POINTER TO J2MEGDGameStaticInitializerDesc;
  J2MEGDGameStaticInitializerDesc* = RECORD (GDGameStaticInitializerDesc)
    f90platformGameInitialized*: BOOLEAN;
  END;
VAR
  J2MEGDGameStaticInitializer9090sinit: BOOLEAN;
PROCEDURE J2MEGDGameStaticInitializer9090clinit*();
BEGIN
    IF J2MEGDGameStaticInitializer9090sinit THEN RETURN END;
    J2MEGDGameStaticInitializer9090sinit := TRUE;
    GDGameStaticInitializer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END J2MEGDGameStaticInitializer9090clinit;
PROCEDURE J2MEGDGameStaticInitializer9090initFields*(this: J2MEGDGameStaticInitializer);
BEGIN
END J2MEGDGameStaticInitializer9090initFields;
PROCEDURE J2MEGDGameStaticInitializer9090init9029090pAOI*(this: J2MEGDGameStaticInitializer; l90resourceInitializationArray: JObjArray; l90portion: INTEGER);
BEGIN
        GDGameStaticInitializer9090init9029090hAOI(this, l90resourceInitializationArray, l90portion);
        IF jr90exc # NIL THEN RETURN END;
        J2MEGDGameStaticInitializer9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END J2MEGDGameStaticInitializer9090init9029090pAOI;
PROCEDURE J2MEGDGameStaticInitializer9090new9029090pAOI*(l90resourceInitializationArray: JObjArray; l90portion: INTEGER): Object;
  VAR this: J2MEGDGameStaticInitializer;
BEGIN
    J2MEGDGameStaticInitializer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    J2MEGDGameStaticInitializer9090init9029090pAOI(this, l90resourceInitializationArray, l90portion);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END J2MEGDGameStaticInitializer9090new9029090pAOI;
PROCEDURE (VAR this: J2MEGDGameStaticInitializerDesc) m90initKey9019090pI90rV*(l90portion: INTEGER);
BEGIN
        J2MEGDGameStaticInitializer9090super90initKey9019090hI(this.jself, l90portion);
        IF jr90exc # NIL THEN RETURN END;
END m90initKey9019090pI90rV;
(*jparams J2MEGDGameStaticInitializer__m_init_3__pOOI_rV AbeClientInformationInterface,CommandListener,_*)
PROCEDURE (VAR this: J2MEGDGameStaticInitializerDesc) m90init9039090pOOI90rV*(l90abeClientInformation: Object; l90commandListener: Object; l90level: INTEGER);
BEGIN
        J2MEGDGameStaticInitializer9090super90init9039090hOOI(this.jself, l90abeClientInformation, l90commandListener, l90level);
        IF jr90exc # NIL THEN RETURN END;
        IF J2MEGDGameStaticInitializer9090u90isPlatformGameInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        J2MEGDGameStaticInitializer9090u90setPlatformGameInitialized9019090hZ(this.jself, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(ProgressCanvasFactory9090s90getInstance9009090h(), 50, jr90str("Game Options"));
        IF jr90exc # NIL THEN RETURN END;
        jm90init9009090h9090cGDGameGameFeatures(GDGameGameFeatures9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90init9039090pOOI90rV;
PROCEDURE (VAR this: J2MEGDGameStaticInitializerDesc) m90setPlatformGameInitialized9019090pZ90rV*(l90platformGameInitialized: BOOLEAN);
BEGIN
        this.f90platformGameInitialized := l90platformGameInitialized;
END m90setPlatformGameInitialized9019090pZ90rV;
PROCEDURE (VAR this: J2MEGDGameStaticInitializerDesc) m90isPlatformGameInitialized9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90platformGameInitialized;
    RETURN FALSE;
END m90isPlatformGameInitialized9009090p90rZ;

