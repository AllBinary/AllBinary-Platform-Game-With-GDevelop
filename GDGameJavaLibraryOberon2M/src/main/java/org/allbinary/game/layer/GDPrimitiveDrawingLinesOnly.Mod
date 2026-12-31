(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDPrimitiveDrawingLinesOnly extends Animation*)
TYPE
  GDPrimitiveDrawingLinesOnly* = POINTER TO GDPrimitiveDrawingLinesOnlyDesc;
  GDPrimitiveDrawingLinesOnlyDesc* = RECORD (AnimationDesc)
    f90logUtil*: Object;
    f90pointFactory*: Object;
    f90NULL90ALLBINARY90LAYER*: Object;
    f90colorAnimation*: Object;
    f90linePathAnimation*: Object;
    f90pointList*: Object;
  END;
VAR
  GDPrimitiveDrawingLinesOnly9090sinit: BOOLEAN;
PROCEDURE GDPrimitiveDrawingLinesOnly9090clinit*();
BEGIN
    IF GDPrimitiveDrawingLinesOnly9090sinit THEN RETURN END;
    GDPrimitiveDrawingLinesOnly9090sinit := TRUE;
    Animation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingLinesOnly9090clinit;
PROCEDURE GDPrimitiveDrawingLinesOnly9090initFields*(this: GDPrimitiveDrawingLinesOnly);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90NULL90ALLBINARY90LAYER := AllBinaryLayer9090sget90NULL90ALLBINARY90LAYER();
    IF jr90exc # NIL THEN RETURN END;
    this.f90colorAnimation := Animation9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90linePathAnimation := LinePathAnimation9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingLinesOnly9090initFields;
PROCEDURE GDPrimitiveDrawingLinesOnly9090init9009090p*(this: GDPrimitiveDrawingLinesOnly);
BEGIN
    Animation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPrimitiveDrawingLinesOnly9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawingLinesOnly9090init9009090p;
PROCEDURE GDPrimitiveDrawingLinesOnly9090new9009090p*(): Object;
  VAR this: GDPrimitiveDrawingLinesOnly;
BEGIN
    GDPrimitiveDrawingLinesOnly9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPrimitiveDrawingLinesOnly9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPrimitiveDrawingLinesOnly9090new9009090p;
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyDesc) m90nextFrame9009090p90rV*();
BEGIN
END m90nextFrame9009090p90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyDesc) m90clear9009090p90rV*();
BEGIN
        jm90clear9009090h9090cBasicArrayList(this.f90pointList);
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
(*jparams GDPrimitiveDrawingLinesOnly__m_addFillColor_1__pO_rV BasicColor*)
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyDesc) m90addFillColor9019090pO90rV*(l90basicColor: Object);
BEGIN
        jm90setBasicColorP9019090hO9090cAnimation(this.f90colorAnimation, l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
END m90addFillColor9019090pO90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyDesc) m90addLineV29059090pIIIII90rV*(l90x: INTEGER; l90y: INTEGER; l90x2: INTEGER; l90y2: INTEGER; l90thickness: INTEGER);
BEGIN
        jm90add9019090hO9090cBasicArrayList(this.f90pointList, jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90x, l90y));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90pointList, jm90createXY9029090hII9090cPointFactory(this.f90pointFactory, l90x2, l90y2));
        IF jr90exc # NIL THEN RETURN END;
END m90addLineV29059090pIIIII90rV;
(*jparams GDPrimitiveDrawingLinesOnly__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90size: INTEGER;
    l90point: Object;
    l90nextPoint: Object;
    l90index: INTEGER;
BEGIN
        jm90paintXY9039090hOII9090cAnimation(this.f90colorAnimation, l90graphics, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(this.f90pointList);
        IF jr90exc # NIL THEN RETURN END;
        
        
        l90index := 1;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90point := jcast90GPoint(jm90get9019090hI9090cBasicArrayList(this.f90pointList, (l90index - 1)));
            IF jr90exc # NIL THEN RETURN END;
            l90nextPoint := jcast90GPoint(jm90get9019090hI9090cBasicArrayList(this.f90pointList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90paint9049090hOOOO9090cLinePathAnimation(this.f90linePathAnimation, l90graphics, l90point, l90nextPoint, this.f90NULL90ALLBINARY90LAYER);
            IF jr90exc # NIL THEN RETURN END;
            l90index := (l90index + 2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paintXY9039090pOII90rV;
(*jparams GDPrimitiveDrawingLinesOnly__m_paintThreedXYZ_4__pOIII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDPrimitiveDrawingLinesOnlyDesc) m90paintThreedXYZ9049090pOIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90z: INTEGER);
BEGIN
END m90paintThreedXYZ9049090pOIII90rV;

