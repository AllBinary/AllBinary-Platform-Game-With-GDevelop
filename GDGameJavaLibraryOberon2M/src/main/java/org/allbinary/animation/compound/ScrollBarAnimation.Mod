(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.compound*)

(*jclass ScrollBarAnimation extends IndexedAnimation*)
TYPE
  ScrollBarAnimation* = POINTER TO ScrollBarAnimationDesc;
  ScrollBarAnimationDesc* = RECORD (IndexedAnimationDesc)
    f90animationInterfaceArray*: JObjArray;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90dy*: INTEGER;
    f90value*: INTEGER;
    f90hasFocus*: BOOLEAN;
  END;
VAR
  ScrollBarAnimation9090sinit: BOOLEAN;
PROCEDURE ScrollBarAnimation9090clinit*();
BEGIN
    IF ScrollBarAnimation9090sinit THEN RETURN END;
    ScrollBarAnimation9090sinit := TRUE;
    IndexedAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ScrollBarAnimation9090clinit;
PROCEDURE ScrollBarAnimation9090initFields*(this: ScrollBarAnimation);
BEGIN
END ScrollBarAnimation9090initFields;
PROCEDURE ScrollBarAnimation9090init9049090pAOIIO*(this: ScrollBarAnimation; l90animationInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehavior: Object);
BEGIN
        IndexedAnimation9090init9019090hO(this, l90animationBehavior);
        IF jr90exc # NIL THEN RETURN END;
        ScrollBarAnimation9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90animationInterfaceArray := l90animationInterfaceArray;
        this.f90dy := jm90getDy9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[3]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
END ScrollBarAnimation9090init9049090pAOIIO;
PROCEDURE ScrollBarAnimation9090new9049090pAOIIO*(l90animationInterfaceArray: JObjArray; l90width: INTEGER; l90height: INTEGER; l90animationBehavior: Object): Object;
  VAR this: ScrollBarAnimation;
BEGIN
    ScrollBarAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScrollBarAnimation9090init9049090pAOIIO(this, l90animationInterfaceArray, l90width, l90height, l90animationBehavior);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScrollBarAnimation9090new9049090pAOIIO;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90dxhack9009090p90rI*(): INTEGER;
BEGIN
        IF J2MEUtil9090s90isHTML9009090h() THEN
            RETURN jr90idiv((this.f90height * 2), 3);
        ELSE
            RETURN this.f90height;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90dxhack9009090p90rI;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90setFrame9019090pI90rV*(l90frameIndex: INTEGER);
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
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90getFrame9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getFrame9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[0]);
    RETURN 0;
END m90getFrame9009090p90rI;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90getSize9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getSize9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[0]);
    RETURN 0;
END m90getSize9009090p90rI;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90previousFrame9009090p90rV*();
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
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90setSequence9019090pAI90rV*(l90sequence: JIntArray);
BEGIN
END m90setSequence9019090pAI90rV;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90getSequence9009090p90rAI*(): JIntArray;
BEGIN
        RETURN PrimitiveIntUtil9090s90getArrayInstance9009090h();
    RETURN NIL;
END m90getSequence9009090p90rAI;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90nextFrame9009090p90rV*();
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
(*jparams ScrollBarAnimation__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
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
(*jparams ScrollBarAnimation__m_paintThreedXYZ_4__pOIII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90paintThreedXYZ9049090pOIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90z: INTEGER);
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
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90getAnimationInterfaceArray9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90animationInterfaceArray;
    RETURN NIL;
END m90getAnimationInterfaceArray9009090p90rAO;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90setAnimationInterfaceArray9019090pAO90rV*(l90animationInterfaceArray: JObjArray);
BEGIN
        this.f90animationInterfaceArray := l90animationInterfaceArray;
END m90setAnimationInterfaceArray9019090pAO90rV;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90setValue9019090pI90rV*(l90value: INTEGER);
  VAR
    l90newDy: INTEGER;
BEGIN
        IF ((l90value >= 0) & (l90value < 101)) THEN
            this.f90value := l90value;
            l90newDy := (this.f90dy + (jr90idiv((l90value * this.f90height), 100)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDy9019090hI9090cIndexedAnimation(this.f90animationInterfaceArray.a[3], l90newDy);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setValue9019090pI90rV;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90setValue29019090pI90rV*(l90thumbY: INTEGER);
  VAR
    l90usedThumbX: INTEGER;
    l90maxY: INTEGER;
    l90value: INTEGER;
BEGIN
        l90usedThumbX := l90thumbY;
        l90maxY := this.f90height;
        IF ((l90thumbY >= this.f90dy) & (l90thumbY < (this.f90dy + this.f90height))) THEN
        ELSIF (l90thumbY < 0) THEN
            l90usedThumbX := 0;
        ELSIF (l90thumbY > l90maxY) THEN
            l90usedThumbX := l90maxY;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90value := (jr90idiv((100 * l90usedThumbX), this.f90height));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90value > 100) THEN
            l90value := 100;
        END;
        IF jr90exc # NIL THEN RETURN END;
        ScrollBarAnimation9090u90setValue9019090hI(this.jself, l90value);
        IF jr90exc # NIL THEN RETURN END;
END m90setValue29019090pI90rV;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90getThumbDy9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getDy9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[3]);
    RETURN 0;
END m90getThumbDy9009090p90rI;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90getThumbHeight9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getHeight9009090h9090cIndexedAnimation(this.f90animationInterfaceArray.a[3]);
    RETURN 0;
END m90getThumbHeight9009090p90rI;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90getValue9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90value;
    RETURN 0;
END m90getValue9009090p90rI;
PROCEDURE (VAR this: ScrollBarAnimationDesc) m90setFocus9019090pZ90rV*(l90hasFocus: BOOLEAN);
BEGIN
        this.f90hasFocus := l90hasFocus;
END m90setFocus9019090pZ90rV;

