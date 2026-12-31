(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDPrimitiveDrawingLinesOnlyAnimationFactory extends Object implements AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface*)
TYPE
  GDPrimitiveDrawingLinesOnlyAnimationFactory* = POINTER TO GDPrimitiveDrawingLinesOnlyAnimationFactoryDesc;
  GDPrimitiveDrawingLinesOnlyAnimationFactoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDPrimitiveDrawingLinesOnlyAnimationFactory9090sinit: BOOLEAN;
PROCEDURE GDPrimitiveDrawingLinesOnlyAnimationFactory9090clinit*();
BEGIN
    IF GDPrimitiveDrawingLinesOnlyAnimationFactory9090sinit THEN RETURN END;
    GDPrimitiveDrawingLinesOnlyAnimationFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingLinesOnlyAnimationFactory9090clinit;
PROCEDURE GDPrimitiveDrawingLinesOnlyAnimationFactory9090initFields*(this: GDPrimitiveDrawingLinesOnlyAnimationFactory);
BEGIN
END GDPrimitiveDrawingLinesOnlyAnimationFactory9090initFields;
PROCEDURE GDPrimitiveDrawingLinesOnlyAnimationFactory9090init9009090p*(this: GDPrimitiveDrawingLinesOnlyAnimationFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPrimitiveDrawingLinesOnlyAnimationFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingLinesOnlyAnimationFactory9090init9009090p;
PROCEDURE GDPrimitiveDrawingLinesOnlyAnimationFactory9090new9009090p*(): Object;
  VAR this: GDPrimitiveDrawingLinesOnlyAnimationFactory;
BEGIN
    GDPrimitiveDrawingLinesOnlyAnimationFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPrimitiveDrawingLinesOnlyAnimationFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPrimitiveDrawingLinesOnlyAnimationFactory9090new9009090p;
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyAnimationFactoryDesc) m90getInstance9019090pI90rO*(l90instanceId: INTEGER): Object;
BEGIN
        RETURN GDPrimitiveDrawingLinesOnly9090new9009090h();
    RETURN NIL;
END m90getInstance9019090pI90rO;
(*jparams GDPrimitiveDrawingLinesOnlyAnimationFactory__m_getInstanceAnimation_1__pO_rO Animation*)
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyAnimationFactoryDesc) m90getInstanceAnimation9019090pO90rO*(l90animationInterface: Object): Object;
BEGIN
        RETURN GDPrimitiveDrawingLinesOnly9090new9009090h();
    RETURN NIL;
END m90getInstanceAnimation9019090pO90rO;
(*jparams GDPrimitiveDrawingLinesOnlyAnimationFactory__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyAnimationFactoryDesc) m90setInitialScale9019090pO90rV*(l90scaleProperties: Object);
BEGIN
END m90setInitialScale9019090pO90rV;

