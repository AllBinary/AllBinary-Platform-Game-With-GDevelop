(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.compound*)

(*jclass SliderAnimation extends IndexedAnimation*)
TYPE
  SliderAnimation* = POINTER TO SliderAnimationDesc;
  SliderAnimationDesc* = RECORD (IndexedAnimationDesc)
    f90animationInterfaceArray*: JObjArray;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90dx*: INTEGER;
    f90value*: INTEGER;
    f90hasFocus*: BOOLEAN;
  END;
VAR
  SliderAnimation9090sinit: BOOLEAN;
PROCEDURE SliderAnimation9090clinit*();
BEGIN
    IF SliderAnimation9090sinit THEN RETURN END;
    SliderAnimation9090sinit := TRUE;
    IndexedAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END SliderAnimation9090clinit;
PROCEDURE SliderAnimation9090initFields*(this: SliderAnimation);
BEGIN
END SliderAnimation9090initFields;
PROCEDURE SliderAnimation9090init9049090pAOIIO*(this: SliderAnimation; l90animationInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehavior: Object);
  VAR
    l90animation: Object;
    l90h: INTEGER;
BEGIN
        IndexedAnimation9090init9019090hO(this, l90animationBehavior);
        IF jr90exc # NIL THEN RETURN END;
        SliderAnimation9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90animationInterfaceArray := l90animationInterfaceArray;
        this.f90dx := jm90getDx9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[3]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
        l90animation := this.f90animationInterfaceArray.a[4];
        IF SWTUtil9090sget90isSWT() THEN
            l90h := SliderAnimation9090u90dxhack9009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            jm90setDy9019090hI9090cAnimation(l90animation, (jr90idiv((-l90h), 3) * 2));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90h := SliderAnimation9090u90dxhack9009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            jm90setDy9019090hI9090cAnimation(l90animation, ((-l90h) + (jr90idiv(l90h, 10))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END SliderAnimation9090init9049090pAOIIO;
PROCEDURE SliderAnimation9090new9049090pAOIIO*(l90animationInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehavior: Object): Object;
  VAR this: SliderAnimation;
BEGIN
    SliderAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    SliderAnimation9090init9049090pAOIIO(this, l90animationInterfaceArray, l90width, l90height, l90animationBehavior);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END SliderAnimation9090new9049090pAOIIO;
PROCEDURE (VAR this: SliderAnimationDesc) m90dxhack9009090p90rI*(): INTEGER;
BEGIN
        IF J2MEUtil9090s90isHTML9009090h() THEN
            RETURN jr90idiv((this.f90height * 2), 3);
        ELSE
            RETURN this.f90height;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90dxhack9009090p90rI;
PROCEDURE (VAR this: SliderAnimationDesc) m90setFrame9019090pI90rV*(l90frameIndex: INTEGER);
  VAR
    l90index: INTEGER;
BEGIN
        l90index := jr90alen(this.f90animationInterfaceArray);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (jr90predecI(l90index) >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90setFrame9019090hI9090cIndexedAnimation(this.f90animationInterfaceArray.a[l90index], l90frameIndex);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setFrame9019090pI90rV;
PROCEDURE (VAR this: SliderAnimationDesc) m90getFrame9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getFrame9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[0]);
    RETURN 0;
END m90getFrame9009090p90rI;
PROCEDURE (VAR this: SliderAnimationDesc) m90getSize9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getSize9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[0]);
    RETURN 0;
END m90getSize9009090p90rI;
PROCEDURE (VAR this: SliderAnimationDesc) m90previousFrame9009090p90rV*();
  VAR
    l90index: INTEGER;
BEGIN
        l90index := jr90alen(this.f90animationInterfaceArray);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (jr90predecI(l90index) >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90previousFrame9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[l90index]);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90previousFrame9009090p90rV;
PROCEDURE (VAR this: SliderAnimationDesc) m90setSequence9019090pAI90rV*(l90sequence: JIntArray);
BEGIN
END m90setSequence9019090pAI90rV;
PROCEDURE (VAR this: SliderAnimationDesc) m90getSequence9009090p90rAI*(): JIntArray;
BEGIN
        RETURN PrimitiveIntUtil9090s90getArrayInstance9009090h();
    RETURN NIL;
END m90getSequence9009090p90rAI;
PROCEDURE (VAR this: SliderAnimationDesc) m90nextFrame9009090p90rV*();
  VAR
    l90index: INTEGER;
BEGIN
        l90index := jr90alen(this.f90animationInterfaceArray);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (jr90predecI(l90index) >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90nextFrame9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[l90index]);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90nextFrame9009090p90rV;
(*jparams SliderAnimation__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: SliderAnimationDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        l90size := jr90alen(this.f90animationInterfaceArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90paintXY9039090hOII9090cIndexedAnimation(this.f90animationInterfaceArray.a[l90index], l90graphics, l90x, l90y);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paintXY9039090pOII90rV;
(*jparams SliderAnimation__m_paintThreedXYZ_4__pOIII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: SliderAnimationDesc) m90paintThreedXYZ9049090pOIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90z: INTEGER);
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        l90size := jr90alen(this.f90animationInterfaceArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90paintThreedXYZ9049090hOIII9090cIndexedAnimation(this.f90animationInterfaceArray.a[l90index], l90graphics, l90x, l90y, l90z);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paintThreedXYZ9049090pOIII90rV;
PROCEDURE (VAR this: SliderAnimationDesc) m90getAnimationInterfaceArray9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90animationInterfaceArray;
    RETURN NIL;
END m90getAnimationInterfaceArray9009090p90rAO;
PROCEDURE (VAR this: SliderAnimationDesc) m90setAnimationInterfaceArray9019090pAO90rV*(l90animationInterfaceArray: JObjArray);
BEGIN
        this.f90animationInterfaceArray := l90animationInterfaceArray;
END m90setAnimationInterfaceArray9019090pAO90rV;
PROCEDURE (VAR this: SliderAnimationDesc) m90setValue9019090pI90rV*(l90value: INTEGER);
  VAR
    l90newDx: INTEGER;
    l90customTextAnimation: Object;
BEGIN
        IF ((l90value >= 0) & (l90value < 101)) THEN
            this.f90value := l90value;
            l90newDx := (this.f90dx + (jr90idiv((l90value * this.f90width), 100)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDx9019090hI9090cIndexedAnimation(this.f90animationInterfaceArray.a[3], l90newDx);
            IF jr90exc # NIL THEN RETURN END;
            l90customTextAnimation := (jcast90CustomTextAnimation(this.f90animationInterfaceArray.a[4]));
            IF jr90exc # NIL THEN RETURN END;
            jm90setText9019090hT9090cCustomTextAnimation(l90customTextAnimation, Integer9090s90toString9019090hI(this.f90value));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDx9019090hI9090cCustomTextAnimation(l90customTextAnimation, ((l90newDx + (jr90idiv(SliderAnimation9090u90getThumbWidth9009090h(this.jself), 2))) - (jr90idiv(jm90getWidth9009090h9090cCustomTextAnimation(l90customTextAnimation), 2))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setValue9019090pI90rV;
PROCEDURE (VAR this: SliderAnimationDesc) m90setValue29019090pI90rV*(l90thumbX: INTEGER);
  VAR
    l90usedThumbX: INTEGER;
    l90maxX: INTEGER;
    l90value: INTEGER;
BEGIN
        l90usedThumbX := l90thumbX;
        l90maxX := this.f90width;
        IF ((l90thumbX >= this.f90dx) & (l90thumbX < (this.f90dx + this.f90width))) THEN
        ELSIF (l90thumbX < 0) THEN
            l90usedThumbX := 0;
        ELSIF (l90thumbX > l90maxX) THEN
            l90usedThumbX := l90maxX;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90value := (jr90idiv((100 * l90usedThumbX), this.f90width));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90value > 100) THEN
            l90value := 100;
        END;
        IF jr90exc # NIL THEN RETURN END;
        SliderAnimation9090u90setValue9019090hI(this.jself, l90value);
        IF jr90exc # NIL THEN RETURN END;
END m90setValue29019090pI90rV;
PROCEDURE (VAR this: SliderAnimationDesc) m90getThumbDx9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getDx9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[3]);
    RETURN 0;
END m90getThumbDx9009090p90rI;
PROCEDURE (VAR this: SliderAnimationDesc) m90getThumbWidth9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getWidth9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[3]);
    RETURN 0;
END m90getThumbWidth9009090p90rI;
PROCEDURE (VAR this: SliderAnimationDesc) m90getValue9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90value;
    RETURN 0;
END m90getValue9009090p90rI;
PROCEDURE (VAR this: SliderAnimationDesc) m90setFocus9019090pZ90rV*(l90hasFocus: BOOLEAN);
BEGIN
        this.f90hasFocus := l90hasFocus;
END m90setFocus9019090pZ90rV;

