(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDRectOnlyPrimitiveDrawing extends Animation*)
TYPE
  GDRectOnlyPrimitiveDrawing* = POINTER TO GDRectOnlyPrimitiveDrawingDesc;
  GDRectOnlyPrimitiveDrawingDesc* = RECORD (AnimationDesc)
    f90logUtil*: Object;
    f90rectangleFilledAnimation*: Object;
    f90x*: INTEGER;
    f90y*: INTEGER;
  END;
VAR
  GDRectOnlyPrimitiveDrawing9090sinit: BOOLEAN;
PROCEDURE GDRectOnlyPrimitiveDrawing9090clinit*();
BEGIN
    IF GDRectOnlyPrimitiveDrawing9090sinit THEN RETURN END;
    GDRectOnlyPrimitiveDrawing9090sinit := TRUE;
    Animation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRectOnlyPrimitiveDrawing9090clinit;
PROCEDURE GDRectOnlyPrimitiveDrawing9090initFields*(this: GDRectOnlyPrimitiveDrawing);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleFilledAnimation := ARectangleFilledAnimation9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRectOnlyPrimitiveDrawing9090initFields;
PROCEDURE GDRectOnlyPrimitiveDrawing9090init9009090p*(this: GDRectOnlyPrimitiveDrawing);
BEGIN
    Animation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRectOnlyPrimitiveDrawing9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRectOnlyPrimitiveDrawing9090init9009090p;
PROCEDURE GDRectOnlyPrimitiveDrawing9090new9009090p*(): Object;
  VAR this: GDRectOnlyPrimitiveDrawing;
BEGIN
    GDRectOnlyPrimitiveDrawing9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRectOnlyPrimitiveDrawing9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRectOnlyPrimitiveDrawing9090new9009090p;
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingDesc) m90nextFrame9009090p90rV*();
BEGIN
END m90nextFrame9009090p90rV;
(*jparams GDRectOnlyPrimitiveDrawing__m_addFillColor_1__pO_rV BasicColor*)
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingDesc) m90addFillColor9019090pO90rV*(l90basicColor: Object);
BEGIN
        jm90setBasicColorP9019090hO9090cARectangleFilledAnimation(this.f90rectangleFilledAnimation, l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
END m90addFillColor9019090pO90rV;
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingDesc) m90addFillRectangle9049090pIIII90rV*(l90x: INTEGER; l90y: INTEGER; l90x2: INTEGER; l90y2: INTEGER);
BEGIN
        jr90setget(jgetf90x9090cARectangleFilledAnimation(this.f90rectangleFilledAnimation), l90x);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90y9090cARectangleFilledAnimation(this.f90rectangleFilledAnimation), l90y);
        IF jr90exc # NIL THEN RETURN END;
        jm90setWidth9019090hI9090cARectangleFilledAnimation(this.f90rectangleFilledAnimation, (l90x2 - l90x));
        IF jr90exc # NIL THEN RETURN END;
        jm90setHeight9019090hI9090cARectangleFilledAnimation(this.f90rectangleFilledAnimation, (l90y2 - l90y));
        IF jr90exc # NIL THEN RETURN END;
END m90addFillRectangle9049090pIIII90rV;
(*jparams GDRectOnlyPrimitiveDrawing__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
        jm90paintXY9039090hOII9090cARectangleFilledAnimation(this.f90rectangleFilledAnimation, l90graphics, this.f90x, this.f90y);
        IF jr90exc # NIL THEN RETURN END;
END m90paintXY9039090pOII90rV;
(*jparams GDRectOnlyPrimitiveDrawing__m_paintThreedXYZ_4__pOIII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDRectOnlyPrimitiveDrawingDesc) m90paintThreedXYZ9049090pOIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90z: INTEGER);
BEGIN
END m90paintThreedXYZ9049090pOIII90rV;

