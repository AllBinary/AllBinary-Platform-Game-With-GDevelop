(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDRectOnlyPrimitiveDrawingAnimationFactory extends Object implements AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface*)
TYPE
  GDRectOnlyPrimitiveDrawingAnimationFactory* = POINTER TO GDRectOnlyPrimitiveDrawingAnimationFactoryDesc;
  GDRectOnlyPrimitiveDrawingAnimationFactoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDRectOnlyPrimitiveDrawingAnimationFactory9090sinit: BOOLEAN;
PROCEDURE GDRectOnlyPrimitiveDrawingAnimationFactory9090clinit*();
BEGIN
    IF GDRectOnlyPrimitiveDrawingAnimationFactory9090sinit THEN RETURN END;
    GDRectOnlyPrimitiveDrawingAnimationFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRectOnlyPrimitiveDrawingAnimationFactory9090clinit;
PROCEDURE GDRectOnlyPrimitiveDrawingAnimationFactory9090initFields*(this: GDRectOnlyPrimitiveDrawingAnimationFactory);
BEGIN
END GDRectOnlyPrimitiveDrawingAnimationFactory9090initFields;
PROCEDURE GDRectOnlyPrimitiveDrawingAnimationFactory9090init9009090p*(this: GDRectOnlyPrimitiveDrawingAnimationFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRectOnlyPrimitiveDrawingAnimationFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRectOnlyPrimitiveDrawingAnimationFactory9090init9009090p;
PROCEDURE GDRectOnlyPrimitiveDrawingAnimationFactory9090new9009090p*(): Object;
  VAR this: GDRectOnlyPrimitiveDrawingAnimationFactory;
BEGIN
    GDRectOnlyPrimitiveDrawingAnimationFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRectOnlyPrimitiveDrawingAnimationFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRectOnlyPrimitiveDrawingAnimationFactory9090new9009090p;
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingAnimationFactoryDesc) m90getInstance9019090pI90rO*(l90instanceId: INTEGER): Object;
BEGIN
        RETURN GDRectOnlyPrimitiveDrawing9090new9009090h();
    RETURN NIL;
END m90getInstance9019090pI90rO;
(*jparams GDRectOnlyPrimitiveDrawingAnimationFactory__m_getInstanceAnimation_1__pO_rO Animation*)
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingAnimationFactoryDesc) m90getInstanceAnimation9019090pO90rO*(l90animationInterface: Object): Object;
BEGIN
        RETURN GDRectOnlyPrimitiveDrawing9090new9009090h();
    RETURN NIL;
END m90getInstanceAnimation9019090pO90rO;
(*jparams GDRectOnlyPrimitiveDrawingAnimationFactory__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingAnimationFactoryDesc) m90setInitialScale9019090pO90rV*(l90scaleProperties: Object);
BEGIN
END m90setInitialScale9019090pO90rV;

