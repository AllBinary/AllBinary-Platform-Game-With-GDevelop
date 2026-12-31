(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.compound*)

(*jclass SliderAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory*)
TYPE
  SliderAnimationInterfaceFactory* = POINTER TO SliderAnimationInterfaceFactoryDesc;
  SliderAnimationInterfaceFactoryDesc* = RECORD (CompoundAnimationInterfaceFactoryDesc)
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90scaleProperties*: Object;
  END;
VAR
  SliderAnimationInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE SliderAnimationInterfaceFactory9090clinit*();
BEGIN
    IF SliderAnimationInterfaceFactory9090sinit THEN RETURN END;
    SliderAnimationInterfaceFactory9090sinit := TRUE;
    CompoundAnimationInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END SliderAnimationInterfaceFactory9090clinit;
PROCEDURE SliderAnimationInterfaceFactory9090initFields*(this: SliderAnimationInterfaceFactory);
BEGIN
    this.f90scaleProperties := ScaleProperties9090sget90instance();
    IF jr90exc # NIL THEN RETURN END;
END SliderAnimationInterfaceFactory9090initFields;
PROCEDURE SliderAnimationInterfaceFactory9090init9049090pAOIIO*(this: SliderAnimationInterfaceFactory; l90basicAnimationInterfaceFactoryInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehaviorFactory: Object);
BEGIN
        CompoundAnimationInterfaceFactory9090init9029090hAOO(this, l90basicAnimationInterfaceFactoryInterfaceArray, l90animationBehaviorFactory);
        IF jr90exc # NIL THEN RETURN END;
        SliderAnimationInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
END SliderAnimationInterfaceFactory9090init9049090pAOIIO;
PROCEDURE SliderAnimationInterfaceFactory9090new9049090pAOIIO*(l90basicAnimationInterfaceFactoryInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehaviorFactory: Object): Object;
  VAR this: SliderAnimationInterfaceFactory;
BEGIN
    SliderAnimationInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    SliderAnimationInterfaceFactory9090init9049090pAOIIO(this, l90basicAnimationInterfaceFactoryInterfaceArray, l90width, l90height, l90animationBehaviorFactory);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END SliderAnimationInterfaceFactory9090new9049090pAOIIO;
PROCEDURE (VAR this: SliderAnimationInterfaceFactoryDesc) m90createArray9019090pI90rAO*(l90size: INTEGER): JObjArray;
BEGIN
        RETURN jr90newObjArray(l90size);
    RETURN NIL;
END m90createArray9019090pI90rAO;
PROCEDURE (VAR this: SliderAnimationInterfaceFactoryDesc) m90createAnimation9019090pAO90rO*(l90animationInterfaceArray: JObjArray): Object;
BEGIN
        RETURN SliderAnimation9090new9049090hAOIIO(jr90toObjArray(l90animationInterfaceArray), jgetf90scaleWidth9090cScaleProperties(this.f90scaleProperties), jgetf90scaleHeight9090cScaleProperties(this.f90scaleProperties), jm90getOrCreateInstance9009090h9090cAnimationBehaviorFactory(this.f90animationBehaviorFactory));
    RETURN NIL;
END m90createAnimation9019090pAO90rO;
(*jparams SliderAnimationInterfaceFactory__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (VAR this: SliderAnimationInterfaceFactoryDesc) m90setInitialScale9019090pO90rV*(l90scaleProperties: Object);
BEGIN
        this.f90scaleProperties := l90scaleProperties;
END m90setInitialScale9019090pO90rV;

