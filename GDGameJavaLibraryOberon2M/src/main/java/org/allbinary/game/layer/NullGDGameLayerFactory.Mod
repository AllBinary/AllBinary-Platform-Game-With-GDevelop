(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass NullGDGameLayerFactory extends GDGameLayerFactory*)
TYPE
  NullGDGameLayerFactory* = POINTER TO NullGDGameLayerFactoryDesc;
  NullGDGameLayerFactoryDesc* = RECORD (GDGameLayerFactoryDesc)
  END;
VAR
  NullGDGameLayerFactory9090sinit: BOOLEAN;
  NullGDGameLayerFactory9090sv90NULL90GD90GAME90LAYER90FACTORY*: Object;
PROCEDURE NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY*(): Object; BEGIN NullGDGameLayerFactory9090clinit(); RETURN NullGDGameLayerFactory9090sv90NULL90GD90GAME90LAYER90FACTORY END NullGDGameLayerFactory9090sget90NULL90GD90GAME90LAYER90FACTORY;
PROCEDURE NullGDGameLayerFactory9090sset90NULL90GD90GAME90LAYER90FACTORY*(v: Object): Object; BEGIN NullGDGameLayerFactory9090clinit(); NullGDGameLayerFactory9090sv90NULL90GD90GAME90LAYER90FACTORY := v; RETURN v END NullGDGameLayerFactory9090sset90NULL90GD90GAME90LAYER90FACTORY;
PROCEDURE NullGDGameLayerFactory9090clinit*();
BEGIN
    IF NullGDGameLayerFactory9090sinit THEN RETURN END;
    NullGDGameLayerFactory9090sinit := TRUE;
    GDGameLayerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    NullGDGameLayerFactory9090sv90NULL90GD90GAME90LAYER90FACTORY := NullGDGameLayerFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END NullGDGameLayerFactory9090clinit;
PROCEDURE NullGDGameLayerFactory9090initFields*(this: NullGDGameLayerFactory);
BEGIN
END NullGDGameLayerFactory9090initFields;
PROCEDURE NullGDGameLayerFactory9090init9009090p*(this: NullGDGameLayerFactory);
BEGIN
        GDGameLayerFactory9090init90109090hOOAOOAOAOOAO2OZ(this, jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h()), jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h()), jgetf90NULL90GROUP90ARRAY9090cGroupFactory(GroupFactory9090s90getInstance9009090h()), jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h()), jr90putObj(jr90newObjArray(1), 0, NullRotationAnimationFactory9090s90getFactoryInstance9009090h()), jr90putObj(jr90newObjArray(1), 0, NullRotationAnimationFactory9090s90getFactoryInstance9009090h()), RectangleFactory9090sget90SINGLETON(), RectangleFactory9090sget90ARRAY90OF90ARRAYS(), GDRotationBehaviorFactory9090s90getInstance9009090h(), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        NullGDGameLayerFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END NullGDGameLayerFactory9090init9009090p;
PROCEDURE NullGDGameLayerFactory9090new9009090p*(): Object;
  VAR this: NullGDGameLayerFactory;
BEGIN
    NullGDGameLayerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    NullGDGameLayerFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END NullGDGameLayerFactory9090new9009090p;
(*jparams NullGDGameLayerFactory__m_create_1__pO_rO GDObject*)
PROCEDURE (VAR this: NullGDGameLayerFactoryDesc) m90create9019090pO90rO*(l90gdObject: Object): Object;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90create9019090pO90rO;

