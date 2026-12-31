(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDSwtCameraProjection extends GDCameraProjection*)
TYPE
  GDSwtCameraProjection* = POINTER TO GDSwtCameraProjectionDesc;
  GDSwtCameraProjectionDesc* = RECORD (GDCameraProjectionDesc)
  END;
VAR
  GDSwtCameraProjection9090sinit: BOOLEAN;
PROCEDURE GDSwtCameraProjection9090clinit*();
BEGIN
    IF GDSwtCameraProjection9090sinit THEN RETURN END;
    GDSwtCameraProjection9090sinit := TRUE;
    GDCameraProjection9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSwtCameraProjection9090clinit;
PROCEDURE GDSwtCameraProjection9090initFields*(this: GDSwtCameraProjection);
BEGIN
END GDSwtCameraProjection9090initFields;
PROCEDURE GDSwtCameraProjection9090init9009090p*(this: GDSwtCameraProjection);
BEGIN
    GDCameraProjection9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSwtCameraProjection9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSwtCameraProjection9090init9009090p;
PROCEDURE GDSwtCameraProjection9090new9009090p*(): Object;
  VAR this: GDSwtCameraProjection;
BEGIN
    GDSwtCameraProjection9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSwtCameraProjection9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtCameraProjection9090new9009090p;
(*jparams GDSwtCameraProjection__m_readFrame_4__pOAIII_rZ Graphics,_,_,_*)
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90readFrame9049090pOAIII90rZ*(l90graphics: Object; l90pixels: JIntArray; l90width: INTEGER; l90height: INTEGER): BOOLEAN;
  VAR
    l90display: Object;
    l90image: Object;
    l90data: Object;
    l90y: INTEGER;
    l90red: INTEGER;
    l90green: INTEGER;
    l90blue: INTEGER;
    l90r: INTEGER;
    l90g: INTEGER;
    l90b: INTEGER;
    l90pixel: INTEGER;
    l90i: INTEGER;
BEGIN
        IF (~(jisa90SwtDisplayGraphics(l90graphics))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90display := jcast90SwtDisplayGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~(jisa90SwtMutableImage(jm90getImage9009090h9090cSwtDisplayGraphics(l90display)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90image := jcast90SwtMutableImage(jm90getImage9009090h9090cSwtDisplayGraphics(l90display));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90getWidth9009090h9090cSwtMutableImage(l90image) < l90width) OR (jm90getHeight9009090h9090cSwtMutableImage(l90image) < l90height)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90data := jm90getImageData9009090h9090cSwtGraphicsImage((jcast90SwtGraphicsImage(jm90getImage9009090h9090cSwtMutableImage(l90image))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jgetf90isDirect9090cPaletteData(jgetf90palette9090cImageData(l90data))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90y := 0;
        WHILE (l90y < l90height) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90getPixels9059090hIIIAII9090cImageData(l90data, 0, l90y, l90width, l90pixels, (l90y * l90width));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90y := l90y + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90red := jgetf90redMask9090cPaletteData(jgetf90palette9090cImageData(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90green := jgetf90greenMask9090cPaletteData(jgetf90palette9090cImageData(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90blue := jgetf90blueMask9090cPaletteData(jgetf90palette9090cImageData(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((l90red # 16711680) OR (l90green # 65280)) OR (l90blue # 255)) THEN
            l90r := Integer9090s90numberOfTrailingZeros9019090hI(l90red);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90g := Integer9090s90numberOfTrailingZeros9019090hI(l90green);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90b := Integer9090s90numberOfTrailingZeros9019090hI(l90blue);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := 0;
            WHILE (l90i < (l90width * l90height)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90pixel := l90pixels.a[l90i];
                l90pixels.a[l90i] := jr90borI(jr90borI((jr90ishl((jr90iushr((jr90bandI(l90pixel, l90red)), l90r)), 16)), (jr90ishl((jr90iushr((jr90bandI(l90pixel, l90green)), l90g)), 8))), (jr90iushr((jr90bandI(l90pixel, l90blue)), l90b)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90readFrame9049090pOAIII90rZ;
(*jparams GDSwtCameraProjection__m_viewport_5__pOIIFF_rZ Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90viewport9059090pOIIFF90rZ*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90scaleX: REAL; l90scaleY: REAL): BOOLEAN;
  VAR
    l90transform: Object;
    jres90N990872: Object;
    jexc90N990872: Object;
    jtbrk90N990872: BOOLEAN;
    jtcont90N990872: BOOLEAN;
  PROCEDURE jtry90N990872();
  BEGIN
            jm90setElements9069090hFIIFII9090cTransform(l90transform, l90scaleX, 0, 0, l90scaleY, l90x, l90y);
            IF jr90exc # NIL THEN RETURN END;
            jm90setTransform9019090hO9090cSwtGraphics(jgetf90g9090cSwtDisplayGraphics((jcast90SwtDisplayGraphics(l90graphics))), l90transform);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N990872;
BEGIN
        IF (~(jisa90SwtDisplayGraphics(l90graphics))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90transform := Transform9090new9019090hO(EclipseDisplay9090s90getDefault9009090h());
        IF jr90exc # NIL THEN RETURN FALSE END;
        jtbrk90N990872 := FALSE; jtcont90N990872 := FALSE; jres90N990872 := NIL;
        jtry90N990872(); jres90N990872 := jr90takeExc();
        IF jres90N990872 # NIL THEN
            jexc90N990872 := jr90excObj(jres90N990872);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF TRUE THEN
            jm90dispose9009090h9090cTransform(l90transform);
            IF jr90exc # NIL THEN RETURN FALSE END;
                jr90throw(jres90N990872);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
        END;
            jm90dispose9009090h9090cTransform(l90transform);
            IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90viewport9059090pOIIFF90rZ;
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90supportsSliderRotation9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN TRUE;
    RETURN FALSE;
END m90supportsSliderRotation9009090p90rZ;
(*jparams GDSwtCameraProjection__m_rotateSlider_5__pODIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90rotateSlider9059090pODIII90rV*(l90graphics: Object; l90zoom: LONGREAL; l90angle: INTEGER; l90centerX: INTEGER; l90centerY: INTEGER);
  VAR
    l90matrix: Object;
    l90swt: Object;
    l90util: Object;
    l90scale: REAL;
    jres90N991333: Object;
    jexc90N991333: Object;
    jtbrk90N991333: BOOLEAN;
    jtcont90N991333: BOOLEAN;
  PROCEDURE jtry90N991333();
  BEGIN
            l90swt := jcast90SwtDisplayGraphics(l90graphics);
            IF jr90exc # NIL THEN RETURN END;
            l90util := GDUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jr90d2f(l90zoom);
            IF jr90exc # NIL THEN RETURN END;
            jm90setElements9069090hFIIFFF9090cTransform(l90matrix, l90scale, 0, 0, l90scale, ((jr90d2f(jr90d(jr90d2f(jm90SceneWindowWidth9009090h9090cGDUtil(l90util)))) * ((jr90d2f(jr90d(1.0E0)) - l90scale))) / jr90d2f(jr90d(2.0E0))), ((jr90d2f(jr90d(jr90d2f(jm90SceneWindowHeight9009090h9090cGDUtil(l90util)))) * ((jr90d2f(jr90d(1.0E0)) - l90scale))) / jr90d2f(jr90d(2.0E0))));
            IF jr90exc # NIL THEN RETURN END;
            jm90translate9029090hII9090cTransform(l90matrix, l90centerX, l90centerY);
            IF jr90exc # NIL THEN RETURN END;
            jm90rotate9019090hI9090cTransform(l90matrix, l90angle);
            IF jr90exc # NIL THEN RETURN END;
            jm90translate9029090hII9090cTransform(l90matrix, (-l90centerX), (-l90centerY));
            IF jr90exc # NIL THEN RETURN END;
            jm90setTransform9019090hO9090cSwtGraphics(jgetf90g9090cSwtDisplayGraphics(l90swt), l90matrix);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N991333;
BEGIN
        IF (~(jisa90SwtDisplayGraphics(l90graphics))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90matrix := Transform9090new9019090hO(EclipseDisplay9090s90getDefault9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N991333 := FALSE; jtcont90N991333 := FALSE; jres90N991333 := NIL;
        jtry90N991333(); jres90N991333 := jr90takeExc();
        IF jres90N991333 # NIL THEN
            jexc90N991333 := jr90excObj(jres90N991333);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90dispose9009090h9090cTransform(l90matrix);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N991333);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90dispose9009090h9090cTransform(l90matrix);
            IF jr90exc # NIL THEN RETURN END;
END m90rotateSlider9059090pODIII90rV;
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90supportsWidthScale9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN TRUE;
    RETURN FALSE;
END m90supportsWidthScale9009090p90rZ;
(*jparams GDSwtCameraProjection__m_scaleWidth_3__pOFI_rO Graphics,_,_*)
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90scaleWidth9039090pOFI90rO*(l90graphics: Object; l90widthScale: REAL; l90originX: INTEGER): Object;
BEGIN
        IF (~(jisa90SwtDisplayGraphics(l90graphics))) THEN
            RETURN l90graphics;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN WidthGraphics9090new9039090hOFI(jcast90SwtDisplayGraphics(l90graphics), l90widthScale, l90originX);
    RETURN NIL;
END m90scaleWidth9039090pOFI90rO;
(*jparams GDSwtCameraProjection__m_reflect_4__pODII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90reflect9049090pODII90rV*(l90graphics: Object; l90zoom: LONGREAL; l90y: INTEGER; l90height: INTEGER);
  VAR
    l90matrix: Object;
    l90util: Object;
    l90scale: REAL;
    jres90N993517: Object;
    jexc90N993517: Object;
    jtbrk90N993517: BOOLEAN;
    jtcont90N993517: BOOLEAN;
  PROCEDURE jtry90N993517();
  BEGIN
            l90util := GDUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jr90d2f(l90zoom);
            IF jr90exc # NIL THEN RETURN END;
            jm90setElements9069090hFIIFFF9090cTransform(l90matrix, l90scale, 0, 0, (-l90scale), ((jr90d2f(jr90d(jr90d2f(jm90SceneWindowWidth9009090h9090cGDUtil(l90util)))) * ((jr90d2f(jr90d(1.0E0)) - l90scale))) / jr90d2f(jr90d(2.0E0))), (((jr90d2f(jr90d(jr90d2f(jm90SceneWindowHeight9009090h9090cGDUtil(l90util)))) * ((jr90d2f(jr90d(1.0E0)) - l90scale))) / jr90d2f(jr90d(2.0E0))) + (jr90d2f(jr90d(jr90d2f((((2 * l90y) + l90height))))) * l90scale)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setTransform9019090hO9090cSwtGraphics(jgetf90g9090cSwtDisplayGraphics((jcast90SwtDisplayGraphics(l90graphics))), l90matrix);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N993517;
BEGIN
        IF (~(jisa90SwtDisplayGraphics(l90graphics))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90matrix := Transform9090new9019090hO(EclipseDisplay9090s90getDefault9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N993517 := FALSE; jtcont90N993517 := FALSE; jres90N993517 := NIL;
        jtry90N993517(); jres90N993517 := jr90takeExc();
        IF jres90N993517 # NIL THEN
            jexc90N993517 := jr90excObj(jres90N993517);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90dispose9009090h9090cTransform(l90matrix);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N993517);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90dispose9009090h9090cTransform(l90matrix);
            IF jr90exc # NIL THEN RETURN END;
END m90reflect9049090pODII90rV;
(*jparams GDSwtCameraProjection__m_transform_2__pOD_rV Graphics,_*)
PROCEDURE (VAR this: GDSwtCameraProjectionDesc) m90transform9029090pOD90rV*(l90graphics: Object; l90zoom: LONGREAL);
  VAR
    l90matrix: Object;
    l90util: Object;
    l90scale: REAL;
    jres90N994143: Object;
    jexc90N994143: Object;
    jtbrk90N994143: BOOLEAN;
    jtcont90N994143: BOOLEAN;
  PROCEDURE jtry90N994143();
  BEGIN
            l90util := GDUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jr90d2f(l90zoom);
            IF jr90exc # NIL THEN RETURN END;
            jm90setElements9069090hFIIFFF9090cTransform(l90matrix, l90scale, 0, 0, l90scale, ((jr90d2f(jr90d(jr90d2f(jm90SceneWindowWidth9009090h9090cGDUtil(l90util)))) * ((jr90d2f(jr90d(1.0E0)) - l90scale))) / jr90d2f(jr90d(2.0E0))), ((jr90d2f(jr90d(jr90d2f(jm90SceneWindowHeight9009090h9090cGDUtil(l90util)))) * ((jr90d2f(jr90d(1.0E0)) - l90scale))) / jr90d2f(jr90d(2.0E0))));
            IF jr90exc # NIL THEN RETURN END;
            jm90setTransform9019090hO9090cSwtGraphics(jgetf90g9090cSwtDisplayGraphics((jcast90SwtDisplayGraphics(l90graphics))), l90matrix);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N994143;
BEGIN
        IF (~(jisa90SwtDisplayGraphics(l90graphics))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90matrix := Transform9090new9019090hO(EclipseDisplay9090s90getDefault9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N994143 := FALSE; jtcont90N994143 := FALSE; jres90N994143 := NIL;
        jtry90N994143(); jres90N994143 := jr90takeExc();
        IF jres90N994143 # NIL THEN
            jexc90N994143 := jr90excObj(jres90N994143);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90dispose9009090h9090cTransform(l90matrix);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N994143);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90dispose9009090h9090cTransform(l90matrix);
            IF jr90exc # NIL THEN RETURN END;
END m90transform9029090pOD90rV;

(*jclass WidthGraphics extends SwtDisplayGraphics*)
(*jouter WidthGraphics GDSwtCameraProjection static*)
TYPE
  WidthGraphics* = POINTER TO WidthGraphicsDesc;
  WidthGraphicsDesc* = RECORD (SwtDisplayGraphicsDesc)
    f90scale*: REAL;
    f90origin*: INTEGER;
  END;
VAR
  WidthGraphics9090sinit: BOOLEAN;
PROCEDURE WidthGraphics9090clinit*();
BEGIN
    IF WidthGraphics9090sinit THEN RETURN END;
    WidthGraphics9090sinit := TRUE;
    SwtDisplayGraphics9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END WidthGraphics9090clinit;
PROCEDURE WidthGraphics9090initFields*(this: WidthGraphics);
BEGIN
END WidthGraphics9090initFields;
PROCEDURE WidthGraphics9090init9039090pOFI*(this: WidthGraphics; l90graphics90j1: Object; l90scale: REAL; l90origin: INTEGER);
BEGIN
            SwtDisplayGraphics9090init9029090hOO(this, jgetf90g9090cSwtDisplayGraphics(l90graphics90j1), jm90getImage9009090h9090cSwtDisplayGraphics(l90graphics90j1));
            IF jr90exc # NIL THEN RETURN END;
            WidthGraphics9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
            this.f90scale := l90scale;
            this.f90origin := l90origin;
END WidthGraphics9090init9039090pOFI;
PROCEDURE WidthGraphics9090new9039090pOFI*(l90graphics90j1: Object; l90scale: REAL; l90origin: INTEGER): Object;
  VAR this: WidthGraphics;
BEGIN
    WidthGraphics9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    WidthGraphics9090init9039090pOFI(this, l90graphics90j1, l90scale, l90origin);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END WidthGraphics9090new9039090pOFI;
(*jparams WidthGraphics__m_drawImage_4__pOIII_rV Image,_,_,_*)
PROCEDURE (VAR this: WidthGraphicsDesc) m90drawImage9049090pOIII90rV*(l90image90j1: Object; l90x: INTEGER; l90y: INTEGER; l90anchor: INTEGER);
  VAR
    l90sourceWidth: INTEGER;
    l90height: INTEGER;
    l90width: INTEGER;
    l90left: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
  PROCEDURE ^ jif90N9925998(): INTEGER;
  PROCEDURE ^ jif90N992643(): INTEGER;
  PROCEDURE ^ jif90N9927499(): INTEGER;
  PROCEDURE ^ jif90N9927994(): INTEGER;
  PROCEDURE jif90N9925998(): INTEGER;
  BEGIN
    IF ((jr90bandI(l90anchor, Graphics9090sget90RIGHT())) # 0) THEN RETURN l90width ELSE RETURN jif90N992643() END;
  END jif90N9925998;
  PROCEDURE jif90N992643(): INTEGER;
  BEGIN
    IF ((jr90bandI(l90anchor, Graphics9090sget90HCENTER())) # 0) THEN RETURN jr90idiv(l90width, 2) ELSE RETURN 0 END;
  END jif90N992643;
  PROCEDURE jif90N9927499(): INTEGER;
  BEGIN
    IF ((jr90bandI(l90anchor, Graphics9090sget90BOTTOM())) # 0) THEN RETURN l90height ELSE RETURN jif90N9927994() END;
  END jif90N9927499;
  PROCEDURE jif90N9927994(): INTEGER;
  BEGIN
    IF ((jr90bandI(l90anchor, Graphics9090sget90VCENTER())) # 0) THEN RETURN jr90idiv(l90height, 2) ELSE RETURN 0 END;
  END jif90N9927994;
BEGIN
            l90sourceWidth := jm90getWidth9009090h9090cImage(l90image90j1);
            IF jr90exc # NIL THEN RETURN END;
            l90height := jm90getHeight9009090h9090cImage(l90image90j1);
            IF jr90exc # NIL THEN RETURN END;
            l90width := Math9090s90round9019090hF((jr90d2f(jr90d(jr90d2f(l90sourceWidth))) * this.f90scale));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90width <= 0) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90left := (this.f90origin + Math9090s90round9019090hF((jr90d2f(jr90d(jr90d2f(((l90x - this.f90origin))))) * this.f90scale)));
            IF jr90exc # NIL THEN RETURN END;
            l90dx := jif90N9925998();
            IF jr90exc # NIL THEN RETURN END;
            l90dy := jif90N9927499();
            IF jr90exc # NIL THEN RETURN END;
            jm90drawImage90999090hOIIIIIIII9090cSwtGraphics(this.f90g, jcast90SwtGraphicsImage(jm90getImage9009090h9090cImage(l90image90j1)), 0, 0, l90sourceWidth, l90height, (l90left - l90dx), (l90y - l90dy), l90width, l90height);
            IF jr90exc # NIL THEN RETURN END;
END m90drawImage9049090pOIII90rV;

