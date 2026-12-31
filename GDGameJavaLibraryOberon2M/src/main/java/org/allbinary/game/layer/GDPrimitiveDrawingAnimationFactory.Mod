(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDPrimitiveDrawingAnimationFactory extends Object implements AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface*)
TYPE
  GDPrimitiveDrawingAnimationFactory* = POINTER TO GDPrimitiveDrawingAnimationFactoryDesc;
  GDPrimitiveDrawingAnimationFactoryDesc* = RECORD (ObjectDesc)
    f90clearBetweenFrames*: BOOLEAN;
    f90absolute*: BOOLEAN;
    f90filled*: BOOLEAN;
    f90outlineSize*: INTEGER;
    f90outlineColor*: INTEGER;
    f90fillColor*: INTEGER;
  END;
VAR
  GDPrimitiveDrawingAnimationFactory9090sinit: BOOLEAN;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090clinit*();
BEGIN
    IF GDPrimitiveDrawingAnimationFactory9090sinit THEN RETURN END;
    GDPrimitiveDrawingAnimationFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingAnimationFactory9090clinit;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090initFields*(this: GDPrimitiveDrawingAnimationFactory);
BEGIN
END GDPrimitiveDrawingAnimationFactory9090initFields;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090init9009090p*(this: GDPrimitiveDrawingAnimationFactory);
BEGIN
        GDPrimitiveDrawingAnimationFactory9090init9059090hZZIII(this, FALSE, TRUE, 1, 0, 16777215);
        IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingAnimationFactory9090init9009090p;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090new9009090p*(): Object;
  VAR this: GDPrimitiveDrawingAnimationFactory;
BEGIN
    GDPrimitiveDrawingAnimationFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPrimitiveDrawingAnimationFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPrimitiveDrawingAnimationFactory9090new9009090p;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090init9059090pZZIII*(this: GDPrimitiveDrawingAnimationFactory; l90absolute: BOOLEAN; l90filled: BOOLEAN; l90outlineSize: INTEGER; l90outlineColor: INTEGER; l90fillColor: INTEGER);
BEGIN
        GDPrimitiveDrawingAnimationFactory9090init9069090hZZIIIZ(this, l90absolute, l90filled, l90outlineSize, l90outlineColor, l90fillColor, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingAnimationFactory9090init9059090pZZIII;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090new9059090pZZIII*(l90absolute: BOOLEAN; l90filled: BOOLEAN; l90outlineSize: INTEGER; l90outlineColor: INTEGER; l90fillColor: INTEGER): Object;
  VAR this: GDPrimitiveDrawingAnimationFactory;
BEGIN
    GDPrimitiveDrawingAnimationFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPrimitiveDrawingAnimationFactory9090init9059090pZZIII(this, l90absolute, l90filled, l90outlineSize, l90outlineColor, l90fillColor);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPrimitiveDrawingAnimationFactory9090new9059090pZZIII;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090init9069090pZZIIIZ*(this: GDPrimitiveDrawingAnimationFactory; l90absolute: BOOLEAN; l90filled: BOOLEAN; l90outlineSize: INTEGER; l90outlineColor: INTEGER; l90fillColor: INTEGER; l90clearBetweenFrames: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPrimitiveDrawingAnimationFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90clearBetweenFrames := l90clearBetweenFrames;
        this.f90absolute := l90absolute;
        this.f90filled := l90filled;
        this.f90outlineSize := Math9090s90max9029090hII(0, l90outlineSize);
        IF jr90exc # NIL THEN RETURN END;
        this.f90outlineColor := l90outlineColor;
        this.f90fillColor := l90fillColor;
END GDPrimitiveDrawingAnimationFactory9090init9069090pZZIIIZ;
PROCEDURE GDPrimitiveDrawingAnimationFactory9090new9069090pZZIIIZ*(l90absolute: BOOLEAN; l90filled: BOOLEAN; l90outlineSize: INTEGER; l90outlineColor: INTEGER; l90fillColor: INTEGER; l90clearBetweenFrames: BOOLEAN): Object;
  VAR this: GDPrimitiveDrawingAnimationFactory;
BEGIN
    GDPrimitiveDrawingAnimationFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPrimitiveDrawingAnimationFactory9090init9069090pZZIIIZ(this, l90absolute, l90filled, l90outlineSize, l90outlineColor, l90fillColor, l90clearBetweenFrames);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPrimitiveDrawingAnimationFactory9090new9069090pZZIIIZ;
PROCEDURE (VAR this: GDPrimitiveDrawingAnimationFactoryDesc) m90drawing9009090p90rO*(): Object;
  VAR
    l90drawing: Object;
BEGIN
        l90drawing := GDPrimitiveDrawing9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90clearBetweenFrames9090cGDPrimitiveDrawing(l90drawing), this.f90clearBetweenFrames);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90absolute9090cGDPrimitiveDrawing(l90drawing), this.f90absolute);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90filled9090cGDPrimitiveDrawing(l90drawing), this.f90filled);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90outlineSize9090cGDPrimitiveDrawing(l90drawing), this.f90outlineSize);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90color9029090hZI9090cGDPrimitiveDrawing(l90drawing, FALSE, this.f90outlineColor);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90color9029090hZI9090cGDPrimitiveDrawing(l90drawing, TRUE, this.f90fillColor);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90drawing;
    RETURN NIL;
END m90drawing9009090p90rO;
PROCEDURE (VAR this: GDPrimitiveDrawingAnimationFactoryDesc) m90getInstance9019090pI90rO*(l90instanceId: INTEGER): Object;
BEGIN
        RETURN GDPrimitiveDrawingAnimationFactory9090u90drawing9009090h(this.jself);
    RETURN NIL;
END m90getInstance9019090pI90rO;
(*jparams GDPrimitiveDrawingAnimationFactory__m_getInstanceAnimation_1__pO_rO Animation*)
PROCEDURE (VAR this: GDPrimitiveDrawingAnimationFactoryDesc) m90getInstanceAnimation9019090pO90rO*(l90animationInterface: Object): Object;
BEGIN
        RETURN GDPrimitiveDrawingAnimationFactory9090u90drawing9009090h(this.jself);
    RETURN NIL;
END m90getInstanceAnimation9019090pO90rO;
(*jparams GDPrimitiveDrawingAnimationFactory__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (VAR this: GDPrimitiveDrawingAnimationFactoryDesc) m90setInitialScale9019090pO90rV*(l90scaleProperties: Object);
BEGIN
END m90setInitialScale9019090pO90rV;

