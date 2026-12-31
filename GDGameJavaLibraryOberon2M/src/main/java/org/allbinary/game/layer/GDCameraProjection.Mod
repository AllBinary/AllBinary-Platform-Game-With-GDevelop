(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDCameraProjection extends Object*)
TYPE
  GDCameraProjection* = POINTER TO GDCameraProjectionDesc;
  GDCameraProjectionDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDCameraProjection9090sinit: BOOLEAN;
  GDCameraProjection9090sv90instance*: Object;
PROCEDURE GDCameraProjection9090sget90instance*(): Object; BEGIN GDCameraProjection9090clinit(); RETURN GDCameraProjection9090sv90instance END GDCameraProjection9090sget90instance;
PROCEDURE GDCameraProjection9090sset90instance*(v: Object): Object; BEGIN GDCameraProjection9090clinit(); GDCameraProjection9090sv90instance := v; RETURN v END GDCameraProjection9090sset90instance;
PROCEDURE GDCameraProjection9090clinit*();
BEGIN
    IF GDCameraProjection9090sinit THEN RETURN END;
    GDCameraProjection9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDCameraProjection9090sv90instance := GDCameraProjection9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDCameraProjection9090clinit;
PROCEDURE GDCameraProjection9090initFields*(this: GDCameraProjection);
BEGIN
END GDCameraProjection9090initFields;
PROCEDURE GDCameraProjection9090init9009090p*(this: GDCameraProjection);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDCameraProjection9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDCameraProjection9090init9009090p;
PROCEDURE GDCameraProjection9090new9009090p*(): Object;
  VAR this: GDCameraProjection;
BEGIN
    GDCameraProjection9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCameraProjection9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCameraProjection9090new9009090p;
PROCEDURE GDCameraProjection9090s90getInstance9009090p*(): Object;
BEGIN
    GDCameraProjection9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDCameraProjection9090sget90instance();
    RETURN NIL;
END GDCameraProjection9090s90getInstance9009090p;
(*jparams GDCameraProjection__s_install_1__pO GDCameraProjection*)
PROCEDURE GDCameraProjection9090s90install9019090pO*(l90projection: Object);
BEGIN
    GDCameraProjection9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDCameraProjection9090sget90instance(), l90projection);
        IF jr90exc # NIL THEN RETURN END;
END GDCameraProjection9090s90install9019090pO;
(*jparams GDCameraProjection__m_prepareSprite_1__pO_rV IndexedAnimation*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90prepareSprite9019090pO90rV*(l90animation: Object);
BEGIN
END m90prepareSprite9019090pO90rV;
(*jparams GDCameraProjection__m_beginOpacity_2__pOF_rF Graphics,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90beginOpacity9029090pOF90rF*(l90graphics: Object; l90fraction: REAL): REAL;
BEGIN
        RETURN 1.0E0;
    RETURN 0.0E0;
END m90beginOpacity9029090pOF90rF;
(*jparams GDCameraProjection__m_endOpacity_2__pOF_rV Graphics,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90endOpacity9029090pOF90rV*(l90graphics: Object; l90previous: REAL);
BEGIN
END m90endOpacity9029090pOF90rV;
(*jparams GDCameraProjection__m_textBackdrop_2__pOT_rV GDGameLayer,String*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90textBackdrop9029090pOT90rV*(l90layer: Object; l90resource: Object);
BEGIN
END m90textBackdrop9029090pOT90rV;
(*jparams GDCameraProjection__m_labelButtons_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90labelButtons9019090pO90rV*(l90buttons: Object);
BEGIN
END m90labelButtons9019090pO90rV;
(*jparams GDCameraProjection__m_beginLighting_1__pO_rO Graphics*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90beginLighting9019090pO90rO*(l90graphics: Object): Object;
BEGIN
        RETURN l90graphics;
    RETURN NIL;
END m90beginLighting9019090pO90rO;
(*jparams GDCameraProjection__m_finishLighting_2__pOO_rV Graphics,Graphics*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90finishLighting9029090pOO90rV*(l90screen: Object; l90scene: Object);
BEGIN
END m90finishLighting9029090pOO90rV;
(*jparams GDCameraProjection__m_publishFrame_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90publishFrame9019090pO90rV*(l90scene: Object);
BEGIN
END m90publishFrame9019090pO90rV;
(*jparams GDCameraProjection__m_readFrame_4__pOAIII_rZ Graphics,_,_,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90readFrame9049090pOAIII90rZ*(l90graphics: Object; l90pixels: JIntArray; l90width: INTEGER; l90height: INTEGER): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90readFrame9049090pOAIII90rZ;
(*jparams GDCameraProjection__m_clipViewport_5__pOIIII_rI Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90clipViewport9059090pOIIII90rI*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER): INTEGER;
BEGIN
        jm90clipRect9049090hIIII9090cGraphics(l90graphics, l90x, l90y, l90width, l90height);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN 0;
    RETURN 0;
END m90clipViewport9059090pOIIII90rI;
(*jparams GDCameraProjection__m_restoreViewport_6__pOIIIII_rV Graphics,_,_,_,_,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90restoreViewport9069090pOIIIII90rV*(l90graphics: Object; l90saved: INTEGER; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER);
BEGIN
        jm90setClip9049090hIIII9090cGraphics(l90graphics, l90x, l90y, l90width, l90height);
        IF jr90exc # NIL THEN RETURN END;
END m90restoreViewport9069090pOIIIII90rV;
(*jparams GDCameraProjection__m_viewport_5__pOIIFF_rZ Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90viewport9059090pOIIFF90rZ*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90scaleX: REAL; l90scaleY: REAL): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90viewport9059090pOIIFF90rZ;
PROCEDURE (VAR this: GDCameraProjectionDesc) m90supportsSliderRotation9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90supportsSliderRotation9009090p90rZ;
(*jparams GDCameraProjection__m_rotateSlider_5__pODIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90rotateSlider9059090pODIII90rV*(l90graphics: Object; l90zoom: LONGREAL; l90angle: INTEGER; l90centerX: INTEGER; l90centerY: INTEGER);
BEGIN
END m90rotateSlider9059090pODIII90rV;
PROCEDURE (VAR this: GDCameraProjectionDesc) m90supportsWidthScale9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90supportsWidthScale9009090p90rZ;
(*jparams GDCameraProjection__m_scaleWidth_3__pOFI_rO Graphics,_,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90scaleWidth9039090pOFI90rO*(l90graphics: Object; l90widthScale: REAL; l90originX: INTEGER): Object;
BEGIN
        RETURN l90graphics;
    RETURN NIL;
END m90scaleWidth9039090pOFI90rO;
(*jparams GDCameraProjection__m_reflect_4__pODII_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90reflect9049090pODII90rV*(l90graphics: Object; l90zoom: LONGREAL; l90y: INTEGER; l90height: INTEGER);
BEGIN
        GDCameraProjection9090u90transform9029090hOD(this.jself, l90graphics, l90zoom);
        IF jr90exc # NIL THEN RETURN END;
END m90reflect9049090pODII90rV;
(*jparams GDCameraProjection__m_transform_2__pOD_rV Graphics,_*)
PROCEDURE (VAR this: GDCameraProjectionDesc) m90transform9029090pOD90rV*(l90graphics: Object; l90zoom: LONGREAL);
BEGIN
END m90transform9029090pOD90rV;

