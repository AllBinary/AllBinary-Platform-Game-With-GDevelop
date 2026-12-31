(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDPrimitiveDrawing extends Animation*)
TYPE
  GDPrimitiveDrawing* = POINTER TO GDPrimitiveDrawingDesc;
  GDPrimitiveDrawingDesc* = RECORD (AnimationDesc)
    f90logUtil*: Object;
    f90animationListArray*: JObjArray;
    f90circularIndexUtil*: Object;
    f90colorAnimationInUseList*: Object;
    f90colorAnimationCacheList*: Object;
    f90aRetangleFilledAnimationInUseList*: Object;
    f90aRetangleFilledAnimationCacheList*: Object;
    f90animationList*: Object;
    f90composite*: JIntArray;
    f90fill*: INTEGER;
    f90outline*: INTEGER;
    f90clearBetweenFrames*: BOOLEAN;
    f90strokes*: Object;
    f90strokeIndex*: INTEGER;
    f90nextStroke*: INTEGER;
    f90absolute*: BOOLEAN;
    f90filled*: BOOLEAN;
    f90fillOpacity*: INTEGER;
    f90outlineSize*: INTEGER;
    f90outlineOpacity*: INTEGER;
  END;
VAR
  GDPrimitiveDrawing9090sinit: BOOLEAN;
PROCEDURE GDPrimitiveDrawing9090clinit*();
BEGIN
    IF GDPrimitiveDrawing9090sinit THEN RETURN END;
    GDPrimitiveDrawing9090sinit := TRUE;
    Animation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawing9090clinit;
PROCEDURE GDPrimitiveDrawing9090initFields*(this: GDPrimitiveDrawing);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationListArray := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(9), 0, BasicArrayListD9090new9009090h()), 1, BasicArrayListD9090new9009090h()), 2, BasicArrayListD9090new9009090h()), 3, BasicArrayListD9090new9009090h()), 4, BasicArrayListD9090new9009090h()), 5, BasicArrayListD9090new9009090h()), 6, BasicArrayListD9090new9009090h()), 7, BasicArrayListD9090new9009090h()), 8, BasicArrayListD9090new9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90circularIndexUtil := CircularIndexUtil9090s90createInstance9019090hI(jr90alen(this.f90animationListArray));
    IF jr90exc # NIL THEN RETURN END;
    this.f90colorAnimationInUseList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90colorAnimationCacheList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90aRetangleFilledAnimationInUseList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90aRetangleFilledAnimationCacheList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationList := this.f90animationListArray.a[(jr90alen(this.f90animationListArray) - 1)];
    IF jr90exc # NIL THEN RETURN END;
    this.f90composite := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90fill := 16777215;
    this.f90clearBetweenFrames := TRUE;
    this.f90strokes := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90filled := TRUE;
    this.f90fillOpacity := 255;
    this.f90outlineSize := 1;
    this.f90outlineOpacity := 255;
END GDPrimitiveDrawing9090initFields;
PROCEDURE GDPrimitiveDrawing9090init9009090p*(this: GDPrimitiveDrawing);
BEGIN
    Animation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPrimitiveDrawing9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPrimitiveDrawing9090init9009090p;
PROCEDURE GDPrimitiveDrawing9090new9009090p*(): Object;
  VAR this: GDPrimitiveDrawing;
BEGIN
    GDPrimitiveDrawing9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPrimitiveDrawing9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPrimitiveDrawing9090new9009090p;
PROCEDURE GDPrimitiveDrawing9090s90over9029090pII*(l90foreground: INTEGER; l90background: INTEGER): INTEGER;
  VAR
    l90front: INTEGER;
    l90back: INTEGER;
    l90alpha: INTEGER;
    l90result: INTEGER;
    l90channel: INTEGER;
    l90shift: INTEGER;
BEGIN
    GDPrimitiveDrawing9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        l90front := jr90iushr(l90foreground, 24);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90back := jr90idiv(((jr90iushr(l90background, 24)) * ((255 - l90front))), 255);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90back = 0) THEN
            RETURN l90foreground;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90alpha := (l90front + l90back);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90result := jr90ishl(l90alpha, 24);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90shift := 0;
        WHILE (l90shift <= 16) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90channel := jr90idiv(((((jr90bandI(jr90ishr(l90foreground, l90shift), 255)) * l90front) + ((jr90bandI(jr90ishr(l90background, l90shift), 255)) * l90back))), l90alpha);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90result := jr90borI(l90result, jr90ishl(l90channel, l90shift));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90shift := (l90shift + 8);
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90result;
    RETURN 0;
END GDPrimitiveDrawing9090s90over9029090pII;
(*jparams GDPrimitiveDrawing__m_paintStrokes_5__pOOIII_rI Graphics,BasicArrayList,_,_,_*)
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90paintStrokes9059090pOOIII90rI*(l90graphics: Object; l90list: Object; l90start: INTEGER; l90x90j2: INTEGER; l90y90j1: INTEGER): INTEGER;
  VAR
    l90end: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90stroke: Object;
    l90radius: INTEGER;
    l90bx: INTEGER;
    l90by: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90i: INTEGER;
  PROCEDURE ^ jif90N84385(): INTEGER;
  PROCEDURE ^ jif90N844899(): INTEGER;
  PROCEDURE ^ jif90N84571(): INTEGER;
  PROCEDURE jif90N84385(): INTEGER;
  BEGIN
    IF jgetf90circle9090cStroke(l90stroke) THEN RETURN jgetf90size9090cStroke(l90stroke) ELSE RETURN jr90idiv(((jgetf90size9090cStroke(l90stroke) + 1)), 2) END;
  END jif90N84385;
  PROCEDURE jif90N844899(): INTEGER;
  BEGIN
    IF jgetf90circle9090cStroke(l90stroke) THEN RETURN jgetf90x19090cStroke(l90stroke) ELSE RETURN jgetf90x29090cStroke(l90stroke) END;
  END jif90N844899;
  PROCEDURE jif90N84571(): INTEGER;
  BEGIN
    IF jgetf90circle9090cStroke(l90stroke) THEN RETURN jgetf90y19090cStroke(l90stroke) ELSE RETURN jgetf90y29090cStroke(l90stroke) END;
  END jif90N84571;
BEGIN
        l90end := l90start;
        l90left := Integer9090sget90MAX90VALUE();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90top := Integer9090sget90MAX90VALUE();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90right := Integer9090sget90MIN90VALUE();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90bottom := Integer9090sget90MIN90VALUE();
        IF jr90exc # NIL THEN RETURN 0 END;
        LOOP
            IF ~(((l90end < jm90size9009090h9090cBasicArrayList(l90list)) & jisa90Stroke(jm90get9019090hI9090cBasicArrayList(l90list, l90end)))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90stroke := jcast90Stroke(jm90get9019090hI9090cBasicArrayList(l90list, l90end));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((((jgetf90rectangle9090cStroke(l90stroke) OR (jgetf90outlineAlpha9090cStroke(l90stroke) < 255)) OR (((jgetf90opacity9090cStroke(l90stroke) = 255) & this.f90clearBetweenFrames))) OR (jgetf90thickness9090cStroke(l90stroke) > 0)) OR (jgetf90fill9090cStroke(l90stroke) < 0)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90radius := jif90N84385();
            IF jr90exc # NIL THEN RETURN 0 END;
            l90bx := jif90N844899();
            IF jr90exc # NIL THEN RETURN 0 END;
            l90by := jif90N84571();
            IF jr90exc # NIL THEN RETURN 0 END;
            l90left := Math9090s90min9029090hII(l90left, ((l90x90j2 + Math9090s90min9029090hII(jgetf90x19090cStroke(l90stroke), l90bx)) - l90radius));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90right := Math9090s90max9029090hII(l90right, (((l90x90j2 + Math9090s90max9029090hII(jgetf90x19090cStroke(l90stroke), l90bx)) + l90radius) + 1));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90top := Math9090s90min9029090hII(l90top, ((l90y90j1 + Math9090s90min9029090hII(jgetf90y19090cStroke(l90stroke), l90by)) - l90radius));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90bottom := Math9090s90max9029090hII(l90bottom, (((l90y90j1 + Math9090s90max9029090hII(jgetf90y19090cStroke(l90stroke), l90by)) + l90radius) + 1));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90end := l90end + 1;
        END;
        IF (l90end <= (l90start + 1)) THEN
            RETURN l90start;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90left := Math9090s90max9029090hII(l90left, jm90getClipX9009090h9090cGraphics(l90graphics));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90top := Math9090s90max9029090hII(l90top, jm90getClipY9009090h9090cGraphics(l90graphics));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90right := Math9090s90min9029090hII(l90right, (jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90bottom := Math9090s90min9029090hII(l90bottom, (jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90width := (l90right - l90left);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90height := (l90bottom - l90top);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((l90width <= 0) OR (l90height <= 0)) THEN
            RETURN l90end;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (jr90alen(this.f90composite) < (l90width * l90height)) THEN
            this.f90composite := jr90newIntArray((l90width * l90height));
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        Arrays9090s90fill9049090hAIIII(this.f90composite, 0, (l90width * l90height), 0);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90i := l90start;
        WHILE (l90i < l90end) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90stroke := jcast90Stroke(jm90get9019090hI9090cBasicArrayList(l90list, l90i));
            IF jr90exc # NIL THEN RETURN 0 END;
            jm90raster9079090hAIIIIIII9090cStroke(l90stroke, this.f90composite, l90left, l90top, l90width, l90height, l90x90j2, l90y90j1);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90composite, 0, l90width, l90left, l90top, l90width, l90height, TRUE);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90end;
    RETURN 0;
END m90paintStrokes9059090pOOIII90rI;
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90drawBand9039090pAIAIAI90rV*(l90x: JIntArray; l90upper: JIntArray; l90lower: JIntArray);
BEGIN
        IF (((jr90alen(l90x) < 2) OR (jr90alen(l90x) # jr90alen(l90upper))) OR (jr90alen(l90x) # jr90alen(l90lower))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)], Band9090new9049090hAIAIAIO(l90x, l90upper, l90lower, this.jself));
        IF jr90exc # NIL THEN RETURN END;
END m90drawBand9039090pAIAIAI90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90clearShapes9009090p90rV*();
BEGIN
        jm90clear9009090h9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)]);
        IF jr90exc # NIL THEN RETURN END;
        this.f90strokeIndex := this.f90nextStroke;
END m90clearShapes9009090p90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90rectangle9049090pIIII90rV*(l90x90j2: INTEGER; l90y90j1: INTEGER; l90x2: INTEGER; l90y2: INTEGER);
BEGIN
        GDPrimitiveDrawing9090u90draw9069090hZIIIII(this.jself, FALSE, l90x90j2, l90y90j1, l90x2, l90y2, 1);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90rectangle9090cStroke(jm90get9019090hI9090cArrayList(this.f90strokes, (this.f90strokeIndex - 2))), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90rectangle9049090pIIII90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90color9029090pZI90rV*(l90changeFill: BOOLEAN; l90value: INTEGER);
BEGIN
        IF l90changeFill THEN
            this.f90fill := l90value;
        ELSE
            this.f90outline := l90value;
        END;
END m90color9029090pZI90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90draw9069090pZIIIII90rV*(l90circle: BOOLEAN; l90x90j2: INTEGER; l90y90j1: INTEGER; l90endX: INTEGER; l90endY: INTEGER; l90size: INTEGER);
  VAR
    l90stroke: Object;
  PROCEDURE jif90N990731(): INTEGER;
  BEGIN
    IF this.f90filled THEN RETURN this.f90fill ELSE RETURN (-1) END;
  END jif90N990731;
BEGIN
        WHILE (jm90size9009090h9090cArrayList(this.f90strokes) <= this.f90strokeIndex) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cArrayList(this.f90strokes, Stroke9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90stroke := jm90get9019090hI9090cArrayList(this.f90strokes, this.f90strokeIndex);
        IF jr90exc # NIL THEN RETURN END;
        this.f90strokeIndex := (this.f90strokeIndex + 2);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90circle9090cStroke(l90stroke), l90circle);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90rectangle9090cStroke(l90stroke), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90outlineAlpha9090cStroke(l90stroke), this.f90outlineOpacity);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90x19090cStroke(l90stroke), l90x90j2);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90y19090cStroke(l90stroke), l90y90j1);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90x29090cStroke(l90stroke), l90endX);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90y29090cStroke(l90stroke), l90endY);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90size9090cStroke(l90stroke), Math9090s90max9029090hII(1, l90size));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90fill9090cStroke(l90stroke), jif90N990731());
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90opacity9090cStroke(l90stroke), this.f90fillOpacity);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90outline9090cStroke(l90stroke), this.f90outline);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90thickness9090cStroke(l90stroke), this.f90outlineSize);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)], l90stroke);
        IF jr90exc # NIL THEN RETURN END;
END m90draw9069090pZIIIII90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90nextFrame9009090p90rV*();
BEGIN
        IF (~this.f90clearBetweenFrames) THEN
            this.f90animationList := this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)];
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90nextStroke := jr90bxorI(this.f90nextStroke, 1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90strokeIndex := this.f90nextStroke;
        this.f90animationList := this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)];
        IF jr90exc # NIL THEN RETURN END;
        jm90next9009090h9090cCircularIndexUtil(this.f90circularIndexUtil);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)]);
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(this.f90colorAnimationCacheList, this.f90colorAnimationInUseList);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(this.f90colorAnimationInUseList);
        IF jr90exc # NIL THEN RETURN END;
        jm90addAllList9019090hO9090cBasicArrayList(this.f90aRetangleFilledAnimationCacheList, this.f90aRetangleFilledAnimationInUseList);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(this.f90aRetangleFilledAnimationInUseList);
        IF jr90exc # NIL THEN RETURN END;
END m90nextFrame9009090p90rV;
(*jparams GDPrimitiveDrawing__m_addFillColor_1__pO_rV BasicColor*)
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90addFillColor9019090pO90rV*(l90basicColor: Object);
  VAR
    l90colorAnimation: Object;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(this.f90colorAnimationCacheList) = 0) THEN
            l90colorAnimation := Animation9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90setBasicColorP9019090hO9090cAnimation(l90colorAnimation, l90basicColor);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)], l90colorAnimation);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90colorAnimationInUseList, l90colorAnimation);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90colorAnimation := jcast90Animation(jm90removeAt9019090hI9090cBasicArrayList(this.f90colorAnimationCacheList, (jm90size9009090h9090cBasicArrayList(this.f90colorAnimationCacheList) - 1)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setBasicColorP9019090hO9090cAnimation(l90colorAnimation, l90basicColor);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)], l90colorAnimation);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90colorAnimationInUseList, l90colorAnimation);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addFillColor9019090pO90rV;
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90addFillRectangle9049090pIIII90rV*(l90x90j2: INTEGER; l90y90j1: INTEGER; l90x2: INTEGER; l90y2: INTEGER);
  VAR
    l90rectangleFilledAnimation: Object;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(this.f90aRetangleFilledAnimationCacheList) = 0) THEN
            l90rectangleFilledAnimation := ARectangleFilledAnimation9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90x9090cARectangleFilledAnimation(l90rectangleFilledAnimation), l90x90j2);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90y9090cARectangleFilledAnimation(l90rectangleFilledAnimation), l90y90j1);
            IF jr90exc # NIL THEN RETURN END;
            jm90setWidth9019090hI9090cARectangleFilledAnimation(l90rectangleFilledAnimation, (l90x2 - l90x90j2));
            IF jr90exc # NIL THEN RETURN END;
            jm90setHeight9019090hI9090cARectangleFilledAnimation(l90rectangleFilledAnimation, (l90y2 - l90y90j1));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)], l90rectangleFilledAnimation);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90aRetangleFilledAnimationInUseList, l90rectangleFilledAnimation);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90rectangleFilledAnimation := jcast90ARectangleFilledAnimation(jm90removeAt9019090hI9090cBasicArrayList(this.f90aRetangleFilledAnimationCacheList, (jm90size9009090h9090cBasicArrayList(this.f90aRetangleFilledAnimationCacheList) - 1)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90x9090cARectangleFilledAnimation(l90rectangleFilledAnimation), l90x90j2);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90y9090cARectangleFilledAnimation(l90rectangleFilledAnimation), l90y90j1);
            IF jr90exc # NIL THEN RETURN END;
            jm90setWidth9019090hI9090cARectangleFilledAnimation(l90rectangleFilledAnimation, (l90x2 - l90x90j2));
            IF jr90exc # NIL THEN RETURN END;
            jm90setHeight9019090hI9090cARectangleFilledAnimation(l90rectangleFilledAnimation, (l90y2 - l90y90j1));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90animationListArray.a[jm90getIndex9009090h9090cCircularIndexUtil(this.f90circularIndexUtil)], l90rectangleFilledAnimation);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90aRetangleFilledAnimationInUseList, l90rectangleFilledAnimation);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addFillRectangle9049090pIIII90rV;
(*jparams GDPrimitiveDrawing__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90x90j2: INTEGER; l90y90j1: INTEGER);
  VAR
    l90animationList: Object;
    l90size: INTEGER;
    l90end: INTEGER;
    l90index: INTEGER;
BEGIN
        l90animationList := this.f90animationList;
        l90size := jm90size9009090h9090cBasicArrayList(l90animationList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        LOOP
            IF ~((l90index < l90size)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            IF jisa90Stroke(jm90get9019090hI9090cBasicArrayList(l90animationList, l90index)) THEN
                l90end := GDPrimitiveDrawing9090u90paintStrokes9059090hOOIII(this.jself, l90graphics, l90animationList, l90index, l90x90j2, l90y90j1);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90end > l90index) THEN
                    l90index := (l90end - 1);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90paintXY9039090hOII9090cAnimation((jcast90Animation(jm90get9019090hI9090cBasicArrayList(l90animationList, l90index))), l90graphics, l90x90j2, l90y90j1);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90index := l90index + 1;
        END;
END m90paintXY9039090pOII90rV;
(*jparams GDPrimitiveDrawing__m_paintThreedXYZ_4__pOIII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDPrimitiveDrawingDesc) m90paintThreedXYZ9049090pOIII90rV*(l90graphics: Object; l90x90j2: INTEGER; l90y90j1: INTEGER; l90z: INTEGER);
  VAR
    l90animationList: Object;
    l90size: INTEGER;
    l90animation: Object;
    l90index: INTEGER;
BEGIN
        l90animationList := this.f90animationList;
        l90size := jm90size9009090h9090cBasicArrayList(l90animationList);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90animation := jcast90Animation(jm90get9019090hI9090cBasicArrayList(l90animationList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90paintThreedXYZ9049090hOIII9090cAnimation(l90animation, l90graphics, l90x90j2, l90y90j1, l90z);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paintThreedXYZ9049090pOIII90rV;

(*jclass Stroke extends Animation*)
(*jouter Stroke GDPrimitiveDrawing static*)
TYPE
  Stroke* = POINTER TO StrokeDesc;
  StrokeDesc* = RECORD (AnimationDesc)
    f90x1*: INTEGER;
    f90y1*: INTEGER;
    f90x2*: INTEGER;
    f90y2*: INTEGER;
    f90size*: INTEGER;
    f90fill*: INTEGER;
    f90outline*: INTEGER;
    f90thickness*: INTEGER;
    f90opacity*: INTEGER;
    f90circle*: BOOLEAN;
    f90rectangle*: BOOLEAN;
    f90outlineAlpha*: INTEGER;
    f90pixels*: JIntArray;
  END;
VAR
  Stroke9090sinit: BOOLEAN;
PROCEDURE Stroke9090clinit*();
BEGIN
    IF Stroke9090sinit THEN RETURN END;
    Stroke9090sinit := TRUE;
    Animation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Stroke9090clinit;
PROCEDURE Stroke9090initFields*(this: Stroke);
BEGIN
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END Stroke9090initFields;
PROCEDURE Stroke9090init9009090p*(this: Stroke);
BEGIN
    Animation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Stroke9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Stroke9090init9009090p;
PROCEDURE Stroke9090new9009090p*(): Object;
  VAR this: Stroke;
BEGIN
    Stroke9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Stroke9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Stroke9090new9009090p;
(*jparams Stroke__m_paintWithOutline_5__pOIIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: StrokeDesc) m90paintWithOutline9059090pOIIII90rV*(l90graphics: Object; l90ax: INTEGER; l90ay: INTEGER; l90bx: INTEGER; l90by: INTEGER);
  VAR
    l90sizeRadius: LONGREAL;
    l90extent: INTEGER;
    l90minX: INTEGER;
    l90minY: INTEGER;
    l90maxX: INTEGER;
    l90maxY: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90inside: INTEGER;
    l90outside: INTEGER;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90length: LONGREAL;
    l90edge: LONGREAL;
    l90index: INTEGER;
    l90s: LONGREAL;
    l90x90j1: LONGREAL;
    l90y: LONGREAL;
    l90square: LONGREAL;
    l90distance: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
  PROCEDURE ^ jif90N748997(): LONGREAL;
  PROCEDURE ^ jif90N749914(): LONGREAL;
  PROCEDURE ^ jif90N76008(): INTEGER;
  PROCEDURE ^ jif90N761199(): INTEGER;
  PROCEDURE ^ jif90N76525(): LONGREAL;
  PROCEDURE ^ jif90N769972(): INTEGER;
  PROCEDURE ^ jif90N770099(): INTEGER;
  PROCEDURE ^ jif90N77301(): INTEGER;
  PROCEDURE ^ jif90N77321(): INTEGER;
  PROCEDURE jif90N748997(): LONGREAL;
  BEGIN
    IF this.f90rectangle THEN RETURN 0 ELSE RETURN (jif90N749914()) END;
  END jif90N748997;
  PROCEDURE jif90N749914(): LONGREAL;
  BEGIN
    IF this.f90circle THEN RETURN this.f90size ELSE RETURN (jr90d(jr90d(this.f90size)) * 0.5D0) END;
  END jif90N749914;
  PROCEDURE jif90N76008(): INTEGER;
  BEGIN
    IF (this.f90fill < 0) THEN RETURN 0 ELSE RETURN jr90borI((jr90ishl(this.f90opacity, 24)), (jr90bandI(this.f90fill, 16777215))) END;
  END jif90N76008;
  PROCEDURE jif90N761199(): INTEGER;
  BEGIN
    IF (this.f90outline < 0) THEN RETURN 0 ELSE RETURN jr90borI((jr90ishl(this.f90outlineAlpha, 24)), (jr90bandI(this.f90outline, 16777215))) END;
  END jif90N761199;
  PROCEDURE jif90N76525(): LONGREAL;
  BEGIN
    IF (l90length = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN Math9090s90min9029090hID(1, Math9090s90max9029090hID(0, ((((jr90d(jr90d(((l90col - l90ax)))) * l90dx) + (jr90d(jr90d(((l90row - l90ay)))) * l90dy))) / l90length))) END;
  END jif90N76525;
  PROCEDURE jif90N769972(): INTEGER;
  BEGIN
    IF (l90square <= (l90sizeRadius * l90sizeRadius)) THEN RETURN l90inside ELSE RETURN jif90N770099() END;
  END jif90N769972;
  PROCEDURE jif90N770099(): INTEGER;
  BEGIN
    IF (l90square <= (l90edge * l90edge)) THEN RETURN l90outside ELSE RETURN 0 END;
  END jif90N770099;
  PROCEDURE jif90N77301(): INTEGER;
  BEGIN
    IF (l90distance <= 0) THEN RETURN l90inside ELSE RETURN jif90N77321() END;
  END jif90N77301;
  PROCEDURE jif90N77321(): INTEGER;
  BEGIN
    IF (l90distance <= this.f90thickness) THEN RETURN l90outside ELSE RETURN 0 END;
  END jif90N77321;
BEGIN
            l90sizeRadius := jif90N748997();
            IF jr90exc # NIL THEN RETURN END;
            l90extent := (jr90d2i(Math9090s90ceil9019090hD(l90sizeRadius)) + this.f90thickness);
            IF jr90exc # NIL THEN RETURN END;
            l90minX := Math9090s90min9029090hII(l90ax, l90bx);
            IF jr90exc # NIL THEN RETURN END;
            l90minY := Math9090s90min9029090hII(l90ay, l90by);
            IF jr90exc # NIL THEN RETURN END;
            l90maxX := Math9090s90max9029090hII(l90ax, l90bx);
            IF jr90exc # NIL THEN RETURN END;
            l90maxY := Math9090s90max9029090hII(l90ay, l90by);
            IF jr90exc # NIL THEN RETURN END;
            l90left := Math9090s90max9029090hII(jm90getClipX9009090h9090cGraphics(l90graphics), (l90minX - l90extent));
            IF jr90exc # NIL THEN RETURN END;
            l90top := Math9090s90max9029090hII(jm90getClipY9009090h9090cGraphics(l90graphics), (l90minY - l90extent));
            IF jr90exc # NIL THEN RETURN END;
            l90right := Math9090s90min9029090hII((jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)), ((l90maxX + l90extent) + 1));
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := Math9090s90min9029090hII((jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)), ((l90maxY + l90extent) + 1));
            IF jr90exc # NIL THEN RETURN END;
            l90width := (l90right - l90left);
            IF jr90exc # NIL THEN RETURN END;
            l90height := (l90bottom - l90top);
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90width <= 0) OR (l90height <= 0)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90alen(this.f90pixels) < (l90width * l90height)) THEN
                this.f90pixels := jr90newIntArray((l90width * l90height));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90inside := jif90N76008();
            IF jr90exc # NIL THEN RETURN END;
            l90outside := jif90N761199();
            IF jr90exc # NIL THEN RETURN END;
            l90dx := jr90d((l90bx - l90ax));
            IF jr90exc # NIL THEN RETURN END;
            l90dy := jr90d((l90by - l90ay));
            IF jr90exc # NIL THEN RETURN END;
            l90length := ((l90dx * l90dx) + (l90dy * l90dy));
            IF jr90exc # NIL THEN RETURN END;
            l90edge := (l90sizeRadius + jr90d(jr90d(this.f90thickness)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            l90row := l90top;
            WHILE (l90row < l90bottom) DO
                IF jr90exc # NIL THEN RETURN END;
                l90col := l90left;
            WHILE (l90col < l90right) DO
                IF jr90exc # NIL THEN RETURN END;
                    IF this.f90rectangle THEN
                        l90distance := Math9090s90max9029090hII(Math9090s90max9029090hII((l90minX - l90col), ((l90col - l90maxX) + 1)), Math9090s90max9029090hII((l90minY - l90row), ((l90row - l90maxY) + 1)));
                        IF jr90exc # NIL THEN RETURN END;
                        this.f90pixels.a[jr90postincI(l90index)] := jif90N77301();
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        l90s := jif90N76525();
                        IF jr90exc # NIL THEN RETURN END;
                        l90x90j1 := (jr90d(jr90d((l90col - l90ax))) - (l90s * l90dx));
                        IF jr90exc # NIL THEN RETURN END;
                        l90y := (jr90d(jr90d((l90row - l90ay))) - (l90s * l90dy));
                        IF jr90exc # NIL THEN RETURN END;
                        l90square := ((l90x90j1 * l90x90j1) + (l90y * l90y));
                        IF jr90exc # NIL THEN RETURN END;
                        this.f90pixels.a[jr90postincI(l90index)] := jif90N769972();
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, l90width, l90left, l90top, l90width, l90height, TRUE);
            IF jr90exc # NIL THEN RETURN END;
END m90paintWithOutline9059090pOIIII90rV;
(*jparams Stroke__m_paintFill_5__pOIIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: StrokeDesc) m90paintFill9059090pOIIII90rV*(l90graphics: Object; l90ax: INTEGER; l90ay: INTEGER; l90bx: INTEGER; l90by: INTEGER);
  VAR
    l90radius: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
  PROCEDURE jif90N77856(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN this.f90size ELSE RETURN jr90idiv(((this.f90size + 1)), 2) END;
  END jif90N77856;
BEGIN
            IF ((this.f90opacity = 0) OR (this.f90fill < 0)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90radius := jif90N77856();
            IF jr90exc # NIL THEN RETURN END;
            l90left := Math9090s90max9029090hII(jm90getClipX9009090h9090cGraphics(l90graphics), (Math9090s90min9029090hII(l90ax, l90bx) - l90radius));
            IF jr90exc # NIL THEN RETURN END;
            l90top := Math9090s90max9029090hII(jm90getClipY9009090h9090cGraphics(l90graphics), (Math9090s90min9029090hII(l90ay, l90by) - l90radius));
            IF jr90exc # NIL THEN RETURN END;
            l90right := Math9090s90min9029090hII((jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)), ((Math9090s90max9029090hII(l90ax, l90bx) + l90radius) + 1));
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := Math9090s90min9029090hII((jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)), ((Math9090s90max9029090hII(l90ay, l90by) + l90radius) + 1));
            IF jr90exc # NIL THEN RETURN END;
            l90width := (l90right - l90left);
            IF jr90exc # NIL THEN RETURN END;
            l90height := (l90bottom - l90top);
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90width <= 0) OR (l90height <= 0)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90alen(this.f90pixels) < (l90width * l90height)) THEN
                this.f90pixels := jr90newIntArray((l90width * l90height));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            Arrays9090s90fill9049090hAIIII(this.f90pixels, 0, (l90width * l90height), 0);
            IF jr90exc # NIL THEN RETURN END;
            Stroke9090u90raster9079090hAIIIIIII(this.jself, this.f90pixels, l90left, l90top, l90width, l90height, (l90ax - this.f90x1), (l90ay - this.f90y1));
            IF jr90exc # NIL THEN RETURN END;
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, l90width, l90left, l90top, l90width, l90height, TRUE);
            IF jr90exc # NIL THEN RETURN END;
END m90paintFill9059090pOIIII90rV;
PROCEDURE (VAR this: StrokeDesc) m90raster9079090pAIIIIIII90rV*(l90buffer: JIntArray; l90minX: INTEGER; l90minY: INTEGER; l90width: INTEGER; l90height: INTEGER; l90originX: INTEGER; l90originY: INTEGER);
  VAR
    l90ax: INTEGER;
    l90ay: INTEGER;
    l90bx: INTEGER;
    l90by: INTEGER;
    l90radius: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90color: INTEGER;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90length: LONGREAL;
    l90extent90j1: LONGREAL;
    l90index: INTEGER;
    l90t: LONGREAL;
    l90x90j1: LONGREAL;
    l90y: LONGREAL;
    l90col: INTEGER;
    l90row: INTEGER;
  PROCEDURE ^ jif90N799277(): INTEGER;
  PROCEDURE ^ jif90N799354(): INTEGER;
  PROCEDURE ^ jif90N799431(): INTEGER;
  PROCEDURE ^ jif90N80246(): LONGREAL;
  PROCEDURE ^ jif90N80425(): LONGREAL;
  PROCEDURE jif90N799277(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN l90ax ELSE RETURN (l90originX + this.f90x2) END;
  END jif90N799277;
  PROCEDURE jif90N799354(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN l90ay ELSE RETURN (l90originY + this.f90y2) END;
  END jif90N799354;
  PROCEDURE jif90N799431(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN this.f90size ELSE RETURN jr90idiv(((this.f90size + 1)), 2) END;
  END jif90N799431;
  PROCEDURE jif90N80246(): LONGREAL;
  BEGIN
    IF this.f90circle THEN RETURN this.f90size ELSE RETURN (jr90d(jr90d(this.f90size)) * 0.5D0) END;
  END jif90N80246;
  PROCEDURE jif90N80425(): LONGREAL;
  BEGIN
    IF (l90length = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, ((((jr90d(jr90d(((l90col - l90ax)))) * l90dx) + (jr90d(jr90d(((l90row - l90ay)))) * l90dy))) / l90length))) END;
  END jif90N80425;
BEGIN
            IF ((this.f90opacity = 0) OR (this.f90fill < 0)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90ax := (l90originX + this.f90x1);
            IF jr90exc # NIL THEN RETURN END;
            l90ay := (l90originY + this.f90y1);
            IF jr90exc # NIL THEN RETURN END;
            l90bx := jif90N799277();
            IF jr90exc # NIL THEN RETURN END;
            l90by := jif90N799354();
            IF jr90exc # NIL THEN RETURN END;
            l90radius := jif90N799431();
            IF jr90exc # NIL THEN RETURN END;
            l90left := Math9090s90max9029090hII(l90minX, (Math9090s90min9029090hII(l90ax, l90bx) - l90radius));
            IF jr90exc # NIL THEN RETURN END;
            l90top := Math9090s90max9029090hII(l90minY, (Math9090s90min9029090hII(l90ay, l90by) - l90radius));
            IF jr90exc # NIL THEN RETURN END;
            l90right := Math9090s90min9029090hII((l90minX + l90width), ((Math9090s90max9029090hII(l90ax, l90bx) + l90radius) + 1));
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := Math9090s90min9029090hII((l90minY + l90height), ((Math9090s90max9029090hII(l90ay, l90by) + l90radius) + 1));
            IF jr90exc # NIL THEN RETURN END;
            l90color := jr90borI((jr90ishl(this.f90opacity, 24)), (jr90bandI(this.f90fill, 16777215)));
            IF jr90exc # NIL THEN RETURN END;
            l90dx := jr90d((l90bx - l90ax));
            IF jr90exc # NIL THEN RETURN END;
            l90dy := jr90d((l90by - l90ay));
            IF jr90exc # NIL THEN RETURN END;
            l90length := ((l90dx * l90dx) + (l90dy * l90dy));
            IF jr90exc # NIL THEN RETURN END;
            l90extent90j1 := jif90N80246();
            IF jr90exc # NIL THEN RETURN END;
            l90row := l90top;
            WHILE (l90row < l90bottom) DO
                IF jr90exc # NIL THEN RETURN END;
                l90index := (((((l90row - l90minY)) * l90width) + l90left) - l90minX);
                IF jr90exc # NIL THEN RETURN END;
                l90col := l90left;
            WHILE (l90col < l90right) DO
                IF jr90exc # NIL THEN RETURN END;
                    l90t := jif90N80425();
                    IF jr90exc # NIL THEN RETURN END;
                    l90x90j1 := (jr90d(jr90d((l90col - l90ax))) - (l90t * l90dx));
                    IF jr90exc # NIL THEN RETURN END;
                    l90y := (jr90d(jr90d((l90row - l90ay))) - (l90t * l90dy));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (((l90x90j1 * l90x90j1) + (l90y * l90y)) <= (l90extent90j1 * l90extent90j1)) THEN
                        l90buffer.a[l90index] := GDPrimitiveDrawing9090s90over9029090hII(l90color, l90buffer.a[l90index]);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90raster9079090pAIIIIIII90rV;
(*jparams Stroke__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: StrokeDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90x90j2: INTEGER; l90y90j1: INTEGER);
  VAR
    l90ax: INTEGER;
    l90ay: INTEGER;
    l90radius: INTEGER;
    l90i: INTEGER;
    l90bx: INTEGER;
    l90by: INTEGER;
    l90horizontal: BOOLEAN;
    l90first: INTEGER;
    l90color: INTEGER;
    l90dx90j1: INTEGER;
    l90dy90j1: INTEGER;
    l90index: INTEGER;
  PROCEDURE ^ jif90N81441(): INTEGER;
  PROCEDURE ^ jif90N81488(): INTEGER;
  PROCEDURE ^ jif90N81611(): INTEGER;
  PROCEDURE ^ jif90N81658(): INTEGER;
  PROCEDURE ^ jif90N826599(): INTEGER;
  PROCEDURE ^ jif90N82832(): INTEGER;
  PROCEDURE ^ jif90N8289999(): INTEGER;
  PROCEDURE jif90N81441(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN l90ax ELSE RETURN (l90x90j2 + this.f90x2) END;
  END jif90N81441;
  PROCEDURE jif90N81488(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN l90ay ELSE RETURN (l90y90j1 + this.f90y2) END;
  END jif90N81488;
  PROCEDURE jif90N81611(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN l90ax ELSE RETURN (l90x90j2 + this.f90x2) END;
  END jif90N81611;
  PROCEDURE jif90N81658(): INTEGER;
  BEGIN
    IF this.f90circle THEN RETURN l90ay ELSE RETURN (l90y90j1 + this.f90y2) END;
  END jif90N81658;
  PROCEDURE jif90N826599(): INTEGER;
  BEGIN
    IF ((l90index < 0) OR (l90index >= this.f90size)) THEN RETURN this.f90outline ELSE RETURN this.f90fill END;
  END jif90N826599;
  PROCEDURE jif90N82832(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN 0 ELSE RETURN (l90first + l90index) END;
  END jif90N82832;
  PROCEDURE jif90N8289999(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN (l90first + l90index) ELSE RETURN 0 END;
  END jif90N8289999;
BEGIN
            l90ax := (l90x90j2 + this.f90x1);
            IF jr90exc # NIL THEN RETURN END;
            l90ay := (l90y90j1 + this.f90y1);
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90rectangle OR (this.f90outlineAlpha < 255)) THEN
                Stroke9090u90paintWithOutline9059090hOIIII(this.jself, l90graphics, l90ax, l90ay, jif90N81441(), jif90N81488());
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90opacity < 255) THEN
                Stroke9090u90paintFill9059090hOIIII(this.jself, l90graphics, l90ax, l90ay, jif90N81611(), jif90N81658());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90circle THEN
                IF ((this.f90fill >= 0) & (this.f90opacity = 255)) THEN
                    jm90setColor9019090hI9090cGraphics(l90graphics, jr90borI((-16777216), this.f90fill));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90fillArc9069090hIIIIII9090cGraphics(l90graphics, (l90ax - this.f90size), (l90ay - this.f90size), (2 * this.f90size), (2 * this.f90size), 0, 360);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90outline >= 0) THEN
                    jm90setColor9019090hI9090cGraphics(l90graphics, jr90borI((-16777216), this.f90outline));
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := 0;
                    WHILE (l90i < this.f90thickness) DO
                        IF jr90exc # NIL THEN RETURN END;
                        l90radius := (this.f90size + l90i);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90drawArc9069090hIIIIII9090cGraphics(l90graphics, (l90ax - l90radius), (l90ay - l90radius), (2 * l90radius), (2 * l90radius), 0, 360);
                        IF jr90exc # NIL THEN RETURN END;
                        l90i := l90i + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            l90bx := (l90x90j2 + this.f90x2);
            IF jr90exc # NIL THEN RETURN END;
            l90by := (l90y90j1 + this.f90y2);
            IF jr90exc # NIL THEN RETURN END;
            l90horizontal := (Math9090s90abs9019090hI((l90bx - l90ax)) >= Math9090s90abs9019090hI((l90by - l90ay)));
            IF jr90exc # NIL THEN RETURN END;
            l90first := (-(jr90idiv(this.f90size, 2)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := (-this.f90thickness);
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                IF ~((l90index < (this.f90size + this.f90thickness))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                IF (((l90index >= 0) & (l90index < this.f90size)) & (this.f90opacity < 255)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90color := jif90N826599();
                IF jr90exc # NIL THEN RETURN END;
                IF (l90color < 0) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90setColor9019090hI9090cGraphics(l90graphics, jr90borI((-16777216), l90color));
                IF jr90exc # NIL THEN RETURN END;
                l90dx90j1 := jif90N82832();
                IF jr90exc # NIL THEN RETURN END;
                l90dy90j1 := jif90N8289999();
                IF jr90exc # NIL THEN RETURN END;
                jm90drawLine9049090hIIII9090cGraphics(l90graphics, (l90ax + l90dx90j1), (l90ay + l90dy90j1), (l90bx + l90dx90j1), (l90by + l90dy90j1));
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                l90index := l90index + 1;
            END;
END m90paintXY9039090pOII90rV;

(*jclass Band extends Animation*)
(*jouter Band GDPrimitiveDrawing static*)
TYPE
  Band* = POINTER TO BandDesc;
  BandDesc* = RECORD (AnimationDesc)
    f90x*: JIntArray;
    f90upper*: JIntArray;
    f90lower*: JIntArray;
    f90fill*: INTEGER;
    f90outline*: INTEGER;
    f90thickness*: INTEGER;
  END;
VAR
  Band9090sinit: BOOLEAN;
PROCEDURE Band9090clinit*();
BEGIN
    IF Band9090sinit THEN RETURN END;
    Band9090sinit := TRUE;
    Animation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Band9090clinit;
PROCEDURE Band9090initFields*(this: Band);
BEGIN
END Band9090initFields;
PROCEDURE Band9090init9049090pAIAIAIO*(this: Band; l90x: JIntArray; l90upper: JIntArray; l90lower: JIntArray; l90painter: Object);
  PROCEDURE ^ jif90N8699994(): INTEGER;
  PROCEDURE ^ jif90N870899(): INTEGER;
  PROCEDURE jif90N8699994(): INTEGER;
  BEGIN
    IF (jgetf90filled9090cGDPrimitiveDrawing(l90painter) & (jgetf90fillOpacity9090cGDPrimitiveDrawing(l90painter) > 0)) THEN RETURN jgetf90fill9090cGDPrimitiveDrawing(l90painter) ELSE RETURN (-1) END;
  END jif90N8699994;
  PROCEDURE jif90N870899(): INTEGER;
  BEGIN
    IF (jgetf90outlineOpacity9090cGDPrimitiveDrawing(l90painter) > 0) THEN RETURN jgetf90outline9090cGDPrimitiveDrawing(l90painter) ELSE RETURN (-1) END;
  END jif90N870899;
BEGIN
    Animation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Band9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90x := l90x;
            this.f90upper := l90upper;
            this.f90lower := l90lower;
            this.f90fill := jif90N8699994();
            IF jr90exc # NIL THEN RETURN END;
            this.f90outline := jif90N870899();
            IF jr90exc # NIL THEN RETURN END;
            this.f90thickness := jgetf90outlineSize9090cGDPrimitiveDrawing(l90painter);
            IF jr90exc # NIL THEN RETURN END;
END Band9090init9049090pAIAIAIO;
PROCEDURE Band9090new9049090pAIAIAIO*(l90x: JIntArray; l90upper: JIntArray; l90lower: JIntArray; l90painter: Object): Object;
  VAR this: Band;
BEGIN
    Band9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Band9090init9049090pAIAIAIO(this, l90x, l90upper, l90lower, l90painter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Band9090new9049090pAIAIAIO;
(*jparams Band__m_paintXY_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: BandDesc) m90paintXY9039090pOII90rV*(l90graphics: Object; l90left: INTEGER; l90top: INTEGER);
  VAR
    l90min: INTEGER;
    l90max: INTEGER;
    l90start: INTEGER;
    l90width: INTEGER;
    l90end: INTEGER;
    l90fraction: LONGREAL;
    l90a: INTEGER;
    l90b: INTEGER;
    l90column: INTEGER;
    l90i: INTEGER;
    l90last: INTEGER;
    l90offset: INTEGER;
BEGIN
            IF (this.f90fill >= 0) THEN
                jm90setColor9019090hI9090cGraphics(l90graphics, jr90borI((-16777216), this.f90fill));
                IF jr90exc # NIL THEN RETURN END;
                l90min := (jm90getClipX9009090h9090cGraphics(l90graphics) - l90left);
                IF jr90exc # NIL THEN RETURN END;
                l90max := (l90min + jm90getClipWidth9009090h9090cGraphics(l90graphics));
                IF jr90exc # NIL THEN RETURN END;
                l90i := 1;
                WHILE (l90i < jr90alen(this.f90x)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90start := this.f90x.a[(l90i - 1)];
                    IF jr90exc # NIL THEN RETURN END;
                    l90width := (this.f90x.a[l90i] - l90start);
                    IF jr90exc # NIL THEN RETURN END;
                    l90end := Math9090s90min9029090hII(l90max, this.f90x.a[l90i]);
                    IF jr90exc # NIL THEN RETURN END;
                    l90column := Math9090s90max9029090hII(l90min, l90start);
                    IF jr90exc # NIL THEN RETURN END;
                WHILE (l90column < l90end) DO
                    IF jr90exc # NIL THEN RETURN END;
                        l90fraction := (jr90d(jr90d(((l90column - l90start)))) / jr90d(l90width));
                        IF jr90exc # NIL THEN RETURN END;
                        l90a := (this.f90upper.a[(l90i - 1)] + jr90l2i(Math9090s90round9019090hD((l90fraction * jr90d(jr90d(((this.f90upper.a[l90i] - this.f90upper.a[(l90i - 1)]))))))));
                        IF jr90exc # NIL THEN RETURN END;
                        l90b := (this.f90lower.a[(l90i - 1)] + jr90l2i(Math9090s90round9019090hD((l90fraction * jr90d(jr90d(((this.f90lower.a[l90i] - this.f90lower.a[(l90i - 1)]))))))));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90drawLine9049090hIIII9090cGraphics(l90graphics, (l90left + l90column), (l90top + l90a), (l90left + l90column), (l90top + l90b));
                        IF jr90exc # NIL THEN RETURN END;
                    l90column := l90column + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90outline < 0) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, jr90borI((-16777216), this.f90outline));
            IF jr90exc # NIL THEN RETURN END;
            l90offset := 0;
            WHILE (l90offset < this.f90thickness) DO
                IF jr90exc # NIL THEN RETURN END;
                l90i := 1;
            WHILE (l90i < jr90alen(this.f90x)) DO
                IF jr90exc # NIL THEN RETURN END;
                    jm90drawLine9049090hIIII9090cGraphics(l90graphics, (l90left + this.f90x.a[(l90i - 1)]), ((l90top + this.f90upper.a[(l90i - 1)]) - l90offset), (l90left + this.f90x.a[l90i]), ((l90top + this.f90upper.a[l90i]) - l90offset));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90drawLine9049090hIIII9090cGraphics(l90graphics, (l90left + this.f90x.a[(l90i - 1)]), ((l90top + this.f90lower.a[(l90i - 1)]) + l90offset), (l90left + this.f90x.a[l90i]), ((l90top + this.f90lower.a[l90i]) + l90offset));
                    IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90last := (jr90alen(this.f90x) - 1);
                IF jr90exc # NIL THEN RETURN END;
                jm90drawLine9049090hIIII9090cGraphics(l90graphics, ((l90left + this.f90x.a[l90last]) + l90offset), (l90top + this.f90upper.a[l90last]), ((l90left + this.f90x.a[l90last]) + l90offset), (l90top + this.f90lower.a[l90last]));
                IF jr90exc # NIL THEN RETURN END;
                l90offset := l90offset + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90paintXY9039090pOII90rV;

