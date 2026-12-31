(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDObjectFactory extends Object*)
TYPE
  GDObjectFactory* = POINTER TO GDObjectFactoryDesc;
  GDObjectFactoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDObjectFactory9090sinit: BOOLEAN;
PROCEDURE GDObjectFactory9090clinit*();
BEGIN
    IF GDObjectFactory9090sinit THEN RETURN END;
    GDObjectFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDObjectFactory9090clinit;
PROCEDURE GDObjectFactory9090initFields*(this: GDObjectFactory);
BEGIN
END GDObjectFactory9090initFields;
PROCEDURE GDObjectFactory9090init9009090p*(this: GDObjectFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDObjectFactory9090init9009090p;
PROCEDURE GDObjectFactory9090new9009090p*(): Object;
  VAR this: GDObjectFactory;
BEGIN
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDObjectFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDObjectFactory9090new9009090p;
(*jparams GDObjectFactory__m_get_3__pIIT_rO _,_,String*)
PROCEDURE (VAR this: GDObjectFactoryDesc) m90get9039090pIIT90rO*(l90width: INTEGER; l90height: INTEGER; l90name: Object): Object;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90get9039090pIIT90rO;

