(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.compound*)

(*jclass ScrollBarAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory*)
TYPE
  ScrollBarAnimationInterfaceFactory* = POINTER TO ScrollBarAnimationInterfaceFactoryDesc;
  ScrollBarAnimationInterfaceFactoryDesc* = RECORD (CompoundAnimationInterfaceFactoryDesc)
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90scaleProperties*: Object;
  END;
VAR
  ScrollBarAnimationInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE ScrollBarAnimationInterfaceFactory9090clinit*();
BEGIN
    IF ScrollBarAnimationInterfaceFactory9090sinit THEN RETURN END;
    ScrollBarAnimationInterfaceFactory9090sinit := TRUE;
    CompoundAnimationInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ScrollBarAnimationInterfaceFactory9090clinit;
PROCEDURE ScrollBarAnimationInterfaceFactory9090initFields*(this: ScrollBarAnimationInterfaceFactory);
BEGIN
    this.f90scaleProperties := ScaleProperties9090sget90instance();
    IF jr90exc # NIL THEN RETURN END;
END ScrollBarAnimationInterfaceFactory9090initFields;
PROCEDURE ScrollBarAnimationInterfaceFactory9090init9049090pAOIIO*(this: ScrollBarAnimationInterfaceFactory; l90basicAnimationInterfaceFactoryInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehaviorFactory: Object);
BEGIN
        CompoundAnimationInterfaceFactory9090init9029090hAOO(this, l90basicAnimationInterfaceFactoryInterfaceArray, l90animationBehaviorFactory);
        IF jr90exc # NIL THEN RETURN END;
        ScrollBarAnimationInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
END ScrollBarAnimationInterfaceFactory9090init9049090pAOIIO;
PROCEDURE ScrollBarAnimationInterfaceFactory9090new9049090pAOIIO*(l90basicAnimationInterfaceFactoryInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehaviorFactory: Object): Object;
  VAR this: ScrollBarAnimationInterfaceFactory;
BEGIN
    ScrollBarAnimationInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScrollBarAnimationInterfaceFactory9090init9049090pAOIIO(this, l90basicAnimationInterfaceFactoryInterfaceArray, l90width, l90height, l90animationBehaviorFactory);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScrollBarAnimationInterfaceFactory9090new9049090pAOIIO;
PROCEDURE (VAR this: ScrollBarAnimationInterfaceFactoryDesc) m90createArray9019090pI90rAO*(l90size: INTEGER): JObjArray;
BEGIN
        RETURN jr90newObjArray(l90size);
    RETURN NIL;
END m90createArray9019090pI90rAO;
PROCEDURE (VAR this: ScrollBarAnimationInterfaceFactoryDesc) m90createAnimation9019090pAO90rO*(l90animationInterfaceArray: JObjArray): Object;
BEGIN
        RETURN ScrollBarAnimation9090new9049090hAOIIO(jr90toObjArray(l90animationInterfaceArray), jgetf90scaleWidth9090cScaleProperties(this.f90scaleProperties), jgetf90scaleHeight9090cScaleProperties(this.f90scaleProperties), jm90getOrCreateInstance9009090h9090cAnimationBehaviorFactory(this.f90animationBehaviorFactory));
    RETURN NIL;
END m90createAnimation9019090pAO90rO;
(*jparams ScrollBarAnimationInterfaceFactory__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (VAR this: ScrollBarAnimationInterfaceFactoryDesc) m90setInitialScale9019090pO90rV*(l90scaleProperties: Object);
BEGIN
        this.f90scaleProperties := l90scaleProperties;
END m90setInitialScale9019090pO90rV;

