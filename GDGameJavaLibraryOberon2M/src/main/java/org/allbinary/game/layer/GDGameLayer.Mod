(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDGameLayer extends MultiPlayerGameLayer*)
TYPE
  GDGameLayer* = POINTER TO GDGameLayerDesc;
  GDGameLayerDesc* = RECORD (MultiPlayerGameLayerDesc)
    f90stringUtil*: Object;
    f90frameUtil*: Object;
    f90scaleFactorFactory*: Object;
    f90SCALE90FACTOR*: INTEGER;
    f90SCALE90FACTOR2*: INTEGER;
    f90quarterWidth*: INTEGER;
    f90quarterHeight*: INTEGER;
    f90combatBaseBehaviorP*: Object;
    f90initIndexedAnimationInterfaceArrayP*: JObjArray;
    f90indexedAnimationInterfaceArrayP*: JObjArray;
    f90resetAnimationBehavior*: Object;
    f90velocityInterface*: Object;
    f90realX*: LONGINT;
    f90realY*: LONGINT;
    f90dimensionalBehavior*: Object;
    f90gameLayerList*: Object;
    f90gameLayerDestroyedList*: Object;
    f90behaviorList*: Object;
    f90rectangleArrayOfArrays*: JObjArray;
    f90linkedGDGameLayerList*: Object;
    f90tileSurfaces*: JIntArray;
    f90spriteMask*: Object;
    f90maskSource*: BOOLEAN;
    f90assignment*: INTEGER;
    f90maskAssignment*: INTEGER;
    f90bitmapText*: Object;
    f90rectanglePath*: Object;
    f90strokeSurface*: Object;
    f90abilities*: Object;
    f90score*: LONGREAL;
    f90viewControl*: Object;
    f90field*: Object;
    f90fieldMask*: Object;
    f90barMaximum*: INTEGER;
    f90barValue*: LONGREAL;
    f90scrollView*: Object;
    f90buttonEffect*: Object;
    f90styledText*: Object;
    f90pathOverlay*: Object;
    f90emitters*: JObjArray;
    f90tiledImage*: BOOLEAN;
    f90mirrored*: BOOLEAN;
    f90unitWidth*: INTEGER;
    f90fullWidth*: INTEGER;
    f90panelMargins*: JIntArray;
    f90panelTiled*: BOOLEAN;
    f90textureOffsetX*: LONGREAL;
    f90textureOffsetY*: LONGREAL;
    f90worldImage*: JObjArray;
    f90recolorizer*: Object;
    f90skeleton*: Object;
    f90tiledScene*: Object;
    f90grid*: Object;
    f90pathFrame*: BOOLEAN;
    f90pathOriginX*: LONGREAL;
    f90pathOriginY*: LONGREAL;
    f90hasPathBox*: BOOLEAN;
    f90pathLeft*: LONGREAL;
    f90pathTop*: LONGREAL;
    f90pathRight*: LONGREAL;
    f90pathBottom*: LONGREAL;
    f90sliderAngle*: INTEGER;
    f90viewOriginX*: INTEGER;
    f90renderView*: Object;
    f90lightMap*: Object;
    f90selector*: Object;
    f90minimap*: Object;
    f90chatBubble*: Object;
    f90viewOriginY*: INTEGER;
    f90viewZoom*: LONGREAL;
    f90spriteRasterWidth*: INTEGER;
    f90spriteRasterHeight*: INTEGER;
    f90projectWidth*: BOOLEAN;
    f90titleMenu*: Object;
    f90upgradePicker*: Object;
    f90gamepadTester*: JObjArray;
    f90weaponHud*: Object;
    f90characterSelector*: Object;
    f90questPanel*: Object;
    f90gameOverDialog*: Object;
    f90dialogueBox*: Object;
    f90transition*: JObjArray;
    f90dialog*: Object;
    f90shop*: Object;
    f90floatingLabel*: Object;
    f90sceneLayerVisible*: BOOLEAN;
    f90gdObject*: Object;
    f90primitiveDrawing*: Object;
    f90scalableProcessor*: Object;
    f90moveProcessor*: Object;
    f90processor*: Object;
    f90velocityBehavior*: Object;
    f90centeredTextBox*: BOOLEAN;
    f90textChangeListener*: Object;
    f90placementX*: INTEGER;
    f90placementY*: INTEGER;
    f90hasPlacement*: BOOLEAN;
    f90timedAnimation*: INTEGER;
    f90animationPaused*: BOOLEAN;
    f90pausedFrame*: INTEGER;
    f90singleFrameElapsed*: LONGINT;
    f90singleFrameDuration*: INTEGER;
    f90textEntryActive*: BOOLEAN;
    f90textEntryValue*: Object;
  END;
VAR
  GDGameLayer9090sinit: BOOLEAN;
  GDGameLayer9090sv90HACK90ANIMATION90NAME*: Object;
  GDGameLayer9090sv90NO90TILE90SURFACES*: JIntArray;
  GDGameLayer9090sv90NO90WORLD90IMAGE*: JObjArray;
  GDGameLayer9090sv90SHARED90FRAME90FACTORY*: JObjArray;
  GDGameLayer9090sv90NO90EMITTERS*: JObjArray;
  GDGameLayer9090sv90MAX90ANDROID90SPRITE90EDGE*: INTEGER;
PROCEDURE GDGameLayer9090sget90HACK90ANIMATION90NAME*(): Object; BEGIN GDGameLayer9090clinit(); RETURN GDGameLayer9090sv90HACK90ANIMATION90NAME END GDGameLayer9090sget90HACK90ANIMATION90NAME;
PROCEDURE GDGameLayer9090sset90HACK90ANIMATION90NAME*(v: Object): Object; BEGIN GDGameLayer9090clinit(); GDGameLayer9090sv90HACK90ANIMATION90NAME := v; RETURN v END GDGameLayer9090sset90HACK90ANIMATION90NAME;
PROCEDURE GDGameLayer9090sget90NO90TILE90SURFACES*(): JIntArray; BEGIN GDGameLayer9090clinit(); RETURN GDGameLayer9090sv90NO90TILE90SURFACES END GDGameLayer9090sget90NO90TILE90SURFACES;
PROCEDURE GDGameLayer9090sset90NO90TILE90SURFACES*(v: JIntArray): JIntArray; BEGIN GDGameLayer9090clinit(); GDGameLayer9090sv90NO90TILE90SURFACES := v; RETURN v END GDGameLayer9090sset90NO90TILE90SURFACES;
PROCEDURE GDGameLayer9090sget90NO90WORLD90IMAGE*(): JObjArray; BEGIN GDGameLayer9090clinit(); RETURN GDGameLayer9090sv90NO90WORLD90IMAGE END GDGameLayer9090sget90NO90WORLD90IMAGE;
PROCEDURE GDGameLayer9090sset90NO90WORLD90IMAGE*(v: JObjArray): JObjArray; BEGIN GDGameLayer9090clinit(); GDGameLayer9090sv90NO90WORLD90IMAGE := v; RETURN v END GDGameLayer9090sset90NO90WORLD90IMAGE;
PROCEDURE GDGameLayer9090sget90SHARED90FRAME90FACTORY*(): JObjArray; BEGIN GDGameLayer9090clinit(); RETURN GDGameLayer9090sv90SHARED90FRAME90FACTORY END GDGameLayer9090sget90SHARED90FRAME90FACTORY;
PROCEDURE GDGameLayer9090sset90SHARED90FRAME90FACTORY*(v: JObjArray): JObjArray; BEGIN GDGameLayer9090clinit(); GDGameLayer9090sv90SHARED90FRAME90FACTORY := v; RETURN v END GDGameLayer9090sset90SHARED90FRAME90FACTORY;
PROCEDURE GDGameLayer9090sget90NO90EMITTERS*(): JObjArray; BEGIN GDGameLayer9090clinit(); RETURN GDGameLayer9090sv90NO90EMITTERS END GDGameLayer9090sget90NO90EMITTERS;
PROCEDURE GDGameLayer9090sset90NO90EMITTERS*(v: JObjArray): JObjArray; BEGIN GDGameLayer9090clinit(); GDGameLayer9090sv90NO90EMITTERS := v; RETURN v END GDGameLayer9090sset90NO90EMITTERS;
PROCEDURE GDGameLayer9090sget90MAX90ANDROID90SPRITE90EDGE*(): INTEGER; BEGIN GDGameLayer9090clinit(); RETURN GDGameLayer9090sv90MAX90ANDROID90SPRITE90EDGE END GDGameLayer9090sget90MAX90ANDROID90SPRITE90EDGE;
PROCEDURE GDGameLayer9090sset90MAX90ANDROID90SPRITE90EDGE*(v: INTEGER): INTEGER; BEGIN GDGameLayer9090clinit(); GDGameLayer9090sv90MAX90ANDROID90SPRITE90EDGE := v; RETURN v END GDGameLayer9090sset90MAX90ANDROID90SPRITE90EDGE;
PROCEDURE GDGameLayer9090clinit*();
BEGIN
    IF GDGameLayer9090sinit THEN RETURN END;
    GDGameLayer9090sinit := TRUE;
    MultiPlayerGameLayer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayer9090sv90HACK90ANIMATION90NAME := jr90str("ttack");
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayer9090sv90NO90TILE90SURFACES := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayer9090sv90NO90WORLD90IMAGE := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayer9090sv90SHARED90FRAME90FACTORY := jr90putObj(jr90newObjArray(1), 0, NullRotationAnimationFactory9090s90getFactoryInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayer9090sv90NO90EMITTERS := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayer9090sv90MAX90ANDROID90SPRITE90EDGE := 2048;
END GDGameLayer9090clinit;
PROCEDURE GDGameLayer9090initFields*(this: GDGameLayer);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90frameUtil := FrameUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleFactorFactory := ScaleFactorFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCALE90FACTOR := jgetf90DEFAULT90SCALE90FACTOR9090cScaleFactorFactory(this.f90scaleFactorFactory);
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCALE90FACTOR2 := (this.f90SCALE90FACTOR * 2);
    IF jr90exc # NIL THEN RETURN END;
    this.f90quarterWidth := ((jr90ishr(GDGameLayer9090u90getHalfWidth9009090h(this), 1)) - 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90quarterHeight := ((jr90ishr(GDGameLayer9090u90getHalfHeight9009090h(this), 1)) - 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90indexedAnimationInterfaceArrayP := NullIndexedAnimationFactory9090sget90NULL90INDEXED90ANIMATION90ARRAY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90linkedGDGameLayerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tileSurfaces := GDGameLayer9090sget90NO90TILE90SURFACES();
    IF jr90exc # NIL THEN RETURN END;
    this.f90spriteMask := this;
    this.f90bitmapText := GDBitmapText9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectanglePath := GDRectanglePath9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90strokeSurface := GDStrokeSurface9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90abilities := GDAbilityBar9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90viewControl := GDViewControl9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90field := GDMarchingField9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90fieldMask := GDMarchingField9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scrollView := GDScrollView9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90buttonEffect := GDButtonEffect9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90styledText := GDRichText9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pathOverlay := GDPathMotion9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90emitters := GDGameLayer9090sget90NO90EMITTERS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90panelMargins := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90worldImage := GDGameLayer9090sget90NO90WORLD90IMAGE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90recolorizer := GDRecolorizer9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90skeleton := GDSkeletalSprite9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tiledScene := GDTiledScene9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90grid := GDMutableGrid9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90renderView := GDRenderView9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90lightMap := GDLightMap9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90selector := GDLevelSelector9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90minimap := GDMinimap9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90chatBubble := GDChatBubble9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90viewZoom := 1.0D0;
    this.f90titleMenu := GDTitleMenu9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90upgradePicker := GDUpgradePicker9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gamepadTester := GDGamepadTester9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90weaponHud := GDWeaponHud9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90characterSelector := GDCharacterSelector9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90questPanel := Panel9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameOverDialog := GDGameOverDialog9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dialogueBox := GDDialogueBox9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90transition := GDFlashTransition9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dialog := GDSettingsDialog9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90shop := GDShopDialog9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90floatingLabel := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90sceneLayerVisible := TRUE;
    this.f90scalableProcessor := ScalableBaseProcessor9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90moveProcessor := MoveProcessor9090new9029090hOO(this, this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90processor := this.f90moveProcessor;
    this.f90velocityBehavior := DragVelocityBehavior9090sget90instance();
    IF jr90exc # NIL THEN RETURN END;
    this.f90textChangeListener := GDTextChangeListener9090new9029090hOO(this, this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90timedAnimation := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90textEntryValue := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDGameLayer9090initFields;
(*jparams GDGameLayer__m_clipToSprite_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90clipToSprite9039090pODD90rV*(l90source: Object; l90anchorX: LONGREAL; l90anchorY: LONGREAL);
BEGIN
        IF (l90source = this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90spriteMask := l90source;
        this.f90maskAssignment := jgetf90assignment9090cGDGameLayer(l90source);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90maskSource9090cGDGameLayer(l90source), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90maskAnchorX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)), l90anchorX);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90maskAnchorY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)), l90anchorY);
        IF jr90exc # NIL THEN RETURN END;
END m90clipToSprite9039090pODD90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90initPathDrawing9049090pZIII90rV*(l90absolute: BOOLEAN; l90fill: INTEGER; l90outline: INTEGER; l90thickness: INTEGER);
BEGIN
        GDGameLayer9090u90initPathDrawing9059090hZIIIZ(this.jself, l90absolute, l90fill, l90outline, l90thickness, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90initPathDrawing9049090pZIII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90initPathDrawing9059090pZIIIZ90rV*(l90absolute: BOOLEAN; l90fill: INTEGER; l90outline: INTEGER; l90thickness: INTEGER; l90clearBetweenFrames: BOOLEAN);
  VAR
    l90drawing: Object;
BEGIN
        l90drawing := GDPrimitiveDrawing9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90clearBetweenFrames9090cGDPrimitiveDrawing(l90drawing), l90clearBetweenFrames);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90absolute9090cGDPrimitiveDrawing(l90drawing), l90absolute);
        IF jr90exc # NIL THEN RETURN END;
        jm90color9029090hZI9090cGDPrimitiveDrawing(l90drawing, TRUE, l90fill);
        IF jr90exc # NIL THEN RETURN END;
        jm90color9029090hZI9090cGDPrimitiveDrawing(l90drawing, FALSE, l90outline);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90outlineSize9090cGDPrimitiveDrawing(l90drawing), l90thickness);
        IF jr90exc # NIL THEN RETURN END;
        this.f90primitiveDrawing := l90drawing;
END m90initPathDrawing9059090pZIIIZ90rV;
(*jparams GDGameLayer__m_initRectanglePath_7__pDDDDZTT_rV _,_,_,_,_,String,String*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initRectanglePath9079090pDDDDZTT90rV*(l90width: LONGREAL; l90height: LONGREAL; l90horizontal: LONGREAL; l90vertical: LONGREAL; l90clockwise: BOOLEAN; l90corner: Object; l90easing: Object);
BEGIN
        this.f90rectanglePath := GDRectanglePath9090new9089090hODDDDZTT(this.jself, l90width, l90height, l90horizontal, l90vertical, l90clockwise, l90corner, l90easing);
        IF jr90exc # NIL THEN RETURN END;
END m90initRectanglePath9079090pDDDDZTT90rV;
(*jparams GDGameLayer__s_rectangleCoordinate_2__pOT BasicArrayList,String*)
PROCEDURE GDGameLayer9090s90rectangleCoordinate9029090pOT*(l90owners: Object; l90property: Object): INTEGER;
  VAR
    l90owner: Object;
BEGIN
    GDGameLayer9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        IF (jm90size9009090h9090cBasicArrayList(l90owners) = 0) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90owner := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90owners, 0));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90l2i(Math9090s90round9019090hD(jm90value9019090hT9090cGDRectanglePath(jgetf90rectanglePath9090cGDGameLayer(l90owner), l90property)));
    RETURN 0;
END GDGameLayer9090s90rectangleCoordinate9029090pOT;
(*jparams GDGameLayer__m_initAbilityBar_10__pTTIIIIIIZZ_rV String,String,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initAbilityBar90109090pTTIIIIIIZZ90rV*(l90atlas: Object; l90names: Object; l90width90j1: INTEGER; l90height90j1: INTEGER; l90x: INTEGER; l90y: INTEGER; l90size: INTEGER; l90spacing: INTEGER; l90vertical90j1: BOOLEAN; l90keys: BOOLEAN);
BEGIN
        this.f90abilities := GDAbilityBar9090new90109090hTTIIIIIIZZ(l90atlas, l90names, l90width90j1, l90height90j1, l90x, l90y, l90size, l90spacing, l90vertical90j1, l90keys);
        IF jr90exc # NIL THEN RETURN END;
        jm90updateSize9029090hII9090cGDObject(this.f90gdObject, l90width90j1, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setWidth9019090hI(this.jself, l90width90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setHeight9019090hI(this.jself, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90initAbilityBar90109090pTTIIIIIIZZ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90control9009090p90rO*(): Object;
BEGIN
        IF (this.f90viewControl = GDViewControl9090sget90EMPTY()) THEN
            this.f90viewControl := GDViewControl9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.f90viewControl;
    RETURN NIL;
END m90control9009090p90rO;
PROCEDURE (VAR this: GDGameLayerDesc) m90initField9049090pIIII90rV*(l90width90j1: INTEGER; l90height90j1: INTEGER; l90cellWidth: INTEGER; l90cellHeight: INTEGER);
BEGIN
        this.f90field := GDMarchingField9090new9049090hIIII(l90width90j1, l90height90j1, l90cellWidth, l90cellHeight);
        IF jr90exc # NIL THEN RETURN END;
END m90initField9049090pIIII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90initResourceBar9029090pID90rV*(l90maximum: INTEGER; l90value: LONGREAL);
BEGIN
        this.f90barMaximum := l90maximum;
        GDGameLayer9090u90setBarValue9019090hD(this.jself, l90value);
        IF jr90exc # NIL THEN RETURN END;
END m90initResourceBar9029090pID90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90barValue9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90barValue;
    RETURN 0.0D0;
END m90barValue9009090p90rD;
PROCEDURE (VAR this: GDGameLayerDesc) m90setBarValue9019090pD90rV*(l90value: LONGREAL);
  VAR
    l90frame: INTEGER;
BEGIN
        this.f90barValue := Math9090s90max9029090hID(0, Math9090s90min9029090hDI(l90value, this.f90barMaximum));
        IF jr90exc # NIL THEN RETURN END;
        l90frame := jr90l2i(Math9090s90round9019090hD(this.f90barValue));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90setAnimationByIndex9019090hI9090cGDObject(this.f90gdObject, l90frame) THEN
            GDGameLayer9090u90resetAnimation9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setBarValue9019090pD90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90score9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90score;
    RETURN 0.0D0;
END m90score9009090p90rD;
PROCEDURE (VAR this: GDGameLayerDesc) m90setScore9019090pD90rV*(l90value: LONGREAL);
  PROCEDURE jif90N107017(): Object;
  BEGIN
    IF (l90value = jr90d(jr90d(jr90d2l(l90value)))) THEN RETURN Long9090s90toString9019090hJ(jr90d2l(l90value)) ELSE RETURN Double9090s90toString9019090hD(l90value) END;
  END jif90N107017;
BEGIN
        this.f90score := l90value;
        jm90setText9019090hT9090cGDBitmapText(this.f90bitmapText, jr90concat(jr90str("@"), (jif90N107017())));
        IF jr90exc # NIL THEN RETURN END;
END m90setScore9019090pD90rV;
(*jparams GDGameLayer__m_initScore_6__pTTIIID_rV String,String,_,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initScore9069090pTTIIID90rV*(l90asset: Object; l90metrics: Object; l90width90j1: INTEGER; l90height90j1: INTEGER; l90rgb: INTEGER; l90value: LONGREAL);
BEGIN
        GDGameLayer9090u90initBitmapText9069090hTTDIIT(this.jself, l90asset, l90metrics, 1.0D0, 0, 16777215, jr90str(""));
        IF jr90exc # NIL THEN RETURN END;
        jm90colorGlyphs9029090hTI9090cGDBitmapText(this.f90bitmapText, jr90str("0123456789-."), l90rgb);
        IF jr90exc # NIL THEN RETURN END;
        jm90updateSize9029090hII9090cGDObject(this.f90gdObject, l90width90j1, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setWidth9019090hI(this.jself, l90width90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setHeight9019090hI(this.jself, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setScore9019090hD(this.jself, l90value);
        IF jr90exc # NIL THEN RETURN END;
END m90initScore9069090pTTIIID90rV;
(*jparams GDGameLayer__m_initScrollView_5__pTIIII_rV String,_,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initScrollView9059090pTIIII90rV*(l90asset: Object; l90width90j1: INTEGER; l90height90j1: INTEGER; l90track: INTEGER; l90thumb: INTEGER);
BEGIN
        this.f90scrollView := GDScrollView9090new9059090hTIIII(l90asset, l90width90j1, l90height90j1, l90track, l90thumb);
        IF jr90exc # NIL THEN RETURN END;
        jm90updateSize9029090hII9090cGDObject(this.f90gdObject, l90width90j1, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setWidth9019090hI(this.jself, l90width90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setHeight9019090hI(this.jself, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90initScrollView9059090pTIIII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90textStyle9009090p90rO*(): Object;
BEGIN
        IF (this.f90styledText = GDRichText9090sget90NONE()) THEN
            this.f90styledText := GDRichText9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.f90styledText;
    RETURN NIL;
END m90textStyle9009090p90rO;
PROCEDURE (VAR this: GDGameLayerDesc) m90setTextGeometry9029090pII90rV*(l90width90j1: INTEGER; l90height90j1: INTEGER);
BEGIN
        jm90updateSize9029090hII9090cGDObject(this.f90gdObject, l90width90j1, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setWidth9019090hI(this.jself, l90width90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setHeight9019090hI(this.jself, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90setTextGeometry9029090pII90rV;
(*jparams GDGameLayer__m_initBitmapText_6__pTTDIIT_rV String,String,_,_,_,String*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initBitmapText9069090pTTDIIT90rV*(l90image: Object; l90metrics: Object; l90scale: LONGREAL; l90wrap: INTEGER; l90tint: INTEGER; l90initial: Object);
BEGIN
        IF (this.f90bitmapText = GDBitmapText9090sget90EMPTY()) THEN
            this.f90bitmapText := GDBitmapText9090new9069090hTTDIIT(l90image, l90metrics, l90scale, l90wrap, l90tint, l90initial);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90initBitmapText9069090pTTDIIT90rV;
(*jparams GDGameLayer__m_reflect_4__pOIII_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90reflect9049090pOIII90rV*(l90source: Object; l90x: INTEGER; l90y: INTEGER; l90opacity: INTEGER);
  VAR
    l90original: Object;
BEGIN
        this.f90mirrored := TRUE;
        l90original := jgetf90gdObject9090cGDGameLayer(l90source);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90zOrder9090cGDObject(this.f90gdObject), (jgetf90zOrder9090cGDObject(l90original) - 1));
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setPosition9039090hIII(this.jself, l90x, l90y, jgetf90zOrder9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90opacity9090cGDObject(this.f90gdObject), Math9090s90max9029090hII(0, Math9090s90min9029090hII(255, l90opacity)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90scaleX9090cGDObject(this.f90gdObject), jgetf90scaleX9090cGDObject(l90original));
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90animation9090cGDObject(l90original) < jr90alen(this.f90initIndexedAnimationInterfaceArrayP)) THEN
            jr90setget(jgetf90animation9090cGDObject(this.f90gdObject), jgetf90animation9090cGDObject(l90original));
            IF jr90exc # NIL THEN RETURN END;
            jm90setFrame9019090hI9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(l90original)], jm90getFrame9009090h9090cIndexedAnimation(jr90elemObjArray(jgetf90initIndexedAnimationInterfaceArrayP9090cGDGameLayer(l90source), jgetf90animation9090cGDObject(l90original))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setAngle9029090hIO9090cGDObject(this.f90gdObject, jr90i16((-jm90Angle9009090h9090cGDObject(l90original))), this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90updateGDObject9019090hI(this.jself, 0);
        IF jr90exc # NIL THEN RETURN END;
END m90reflect9049090pOIII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90configureUnits9039090pIII90rV*(l90unitWidth: INTEGER; l90width90j1: INTEGER; l90height90j1: INTEGER);
BEGIN
        IF (this.f90unitWidth = 0) THEN
            this.f90unitWidth := l90unitWidth;
            this.f90fullWidth := l90width90j1;
            jm90updateSize9029090hII9090cGDObject(this.f90gdObject, l90width90j1, l90height90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90configureUnits9039090pIII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90setUnits9019090pD90rV*(l90value: LONGREAL);
BEGIN
        IF (this.f90unitWidth > 0) THEN
            jm90updateSize9029090hII9090cGDObject(this.f90gdObject, jr90d2i(Math9090s90max9029090hID(0, Math9090s90min9029090hID(this.f90fullWidth, (l90value * jr90d(jr90d(this.f90unitWidth)))))), jgetf90height9090cGDObject(this.f90gdObject));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setUnits9019090pD90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90configurePanel9059090pIIIIZ90rV*(l90left: INTEGER; l90top: INTEGER; l90right: INTEGER; l90bottom: INTEGER; l90tiled: BOOLEAN);
BEGIN
        IF (jr90alen(this.f90panelMargins) = 0) THEN
            this.f90panelMargins := jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(4), 0, l90left), 1, l90top), 2, l90right), 3, l90bottom);
            IF jr90exc # NIL THEN RETURN END;
            this.f90panelTiled := l90tiled;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90configurePanel9059090pIIIIZ90rV;
(*jparams GDGameLayer__m_initGrid_7__pTTIIITT_rV String,String,_,_,_,String,String*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initGrid9079090pTTIIITT90rV*(l90image: Object; l90atlas: Object; l90columns: INTEGER; l90rows: INTEGER; l90size: INTEGER; l90cells: Object; l90solid: Object);
BEGIN
        this.f90worldImage := jr90putObj(jr90newObjArray(1), 0, GDWorldImage9090new9019090hT(l90image));
        IF jr90exc # NIL THEN RETURN END;
        this.f90grid := GDMutableGrid9090new9079090hOTIIITT(this.jself, l90atlas, l90columns, l90rows, l90size, l90cells, l90solid);
        IF jr90exc # NIL THEN RETURN END;
END m90initGrid9079090pTTIIITT90rV;
(*jparams GDGameLayer__m_initTiledScene_6__pTTTIDD_rV String,String,String,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initTiledScene9069090pTTTIDD90rV*(l90image: Object; l90map: Object; l90mode: Object; l90index: INTEGER; l90fps: LONGREAL; l90speed: LONGREAL);
BEGIN
        this.f90worldImage := jr90putObj(jr90newObjArray(1), 0, GDWorldImage9090new9019090hT(l90image));
        IF jr90exc # NIL THEN RETURN END;
        this.f90tiledScene := GDTiledScene9090new9059090hTTIDD(l90map, l90mode, l90index, l90fps, l90speed);
        IF jr90exc # NIL THEN RETURN END;
END m90initTiledScene9069090pTTTIDD90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90pathBox9049090pIIII90rV*(l90x1: INTEGER; l90y1: INTEGER; l90x2: INTEGER; l90y2: INTEGER);
  VAR
    l90sx: LONGREAL;
    l90sy: LONGREAL;
BEGIN
        l90sx := Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        l90sy := Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        this.f90pathLeft := (((jr90d(Math9090s90min9029090hII(l90x1, l90x2)) - this.f90pathOriginX)) * l90sx);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pathTop := (((jr90d(Math9090s90min9029090hII(l90y1, l90y2)) - this.f90pathOriginY)) * l90sy);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pathRight := (((jr90d(Math9090s90max9029090hII(l90x1, l90x2)) - this.f90pathOriginX)) * l90sx);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pathBottom := (((jr90d(Math9090s90max9029090hII(l90y1, l90y2)) - this.f90pathOriginY)) * l90sy);
        IF jr90exc # NIL THEN RETURN END;
        this.f90hasPathBox := TRUE;
END m90pathBox9049090pIIII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90hasPathBox9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (this.f90hasPathBox & (jm90Angle9009090h9090cGDObject(this.f90gdObject) = 0));
    RETURN FALSE;
END m90hasPathBox9009090p90rZ;
(*jparams GDGameLayer__m_pathContact_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDGameLayerDesc) m90pathContact9019090pO90rZ*(l90other: Object): BOOLEAN;
BEGIN
        RETURN (((((jr90d(jr90d(GDGameLayer9090u90getXP9009090h(this.jself))) + this.f90pathRight) >= (jr90d(jm90getXP9009090h9090cGDGameLayer(l90other)) + jgetf90pathLeft9090cGDGameLayer(l90other))) & ((jr90d(jm90getXP9009090h9090cGDGameLayer(l90other)) + jgetf90pathRight9090cGDGameLayer(l90other)) >= (jr90d(jr90d(GDGameLayer9090u90getXP9009090h(this.jself))) + this.f90pathLeft))) & ((jr90d(jr90d(GDGameLayer9090u90getYP9009090h(this.jself))) + this.f90pathBottom) >= (jr90d(jm90getYP9009090h9090cGDGameLayer(l90other)) + jgetf90pathTop9090cGDGameLayer(l90other)))) & ((jr90d(jm90getYP9009090h9090cGDGameLayer(l90other)) + jgetf90pathBottom9090cGDGameLayer(l90other)) >= (jr90d(jr90d(GDGameLayer9090u90getYP9009090h(this.jself))) + this.f90pathTop)));
    RETURN FALSE;
END m90pathContact9019090pO90rZ;
PROCEDURE (VAR this: GDGameLayerDesc) m90hasPathOrigin9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (this.f90pathFrame & (((this.f90pathOriginX # jr90d(0.0D0)) OR (this.f90pathOriginY # jr90d(0.0D0)))));
    RETURN FALSE;
END m90hasPathOrigin9009090p90rZ;
PROCEDURE (VAR this: GDGameLayerDesc) m90spriteOriginX9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90l2i(Math9090s90round9019090hD((this.f90pathOriginX * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(this.f90gdObject)))));
    RETURN 0;
END m90spriteOriginX9009090p90rI;
PROCEDURE (VAR this: GDGameLayerDesc) m90spriteOriginY9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90l2i(Math9090s90round9019090hD((this.f90pathOriginY * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(this.f90gdObject)))));
    RETURN 0;
END m90spriteOriginY9009090p90rI;
PROCEDURE (VAR this: GDGameLayerDesc) m90pathContains9029090pII90rZ*(l90x: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90sx: LONGREAL;
    l90sy: LONGREAL;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
BEGIN
        l90sx := Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90sy := Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx := (jr90d(jr90d((l90x - GDGameLayer9090u90getXP9009090h(this.jself)))) + (this.f90pathOriginX * l90sx));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy := (jr90d(jr90d((l90y - GDGameLayer9090u90getYP9009090h(this.jself)))) + (this.f90pathOriginY * l90sy));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((((l90dx >= jr90d(0.0D0)) & (l90dx < (jr90d(jgetf90width9090cGDObject(this.f90gdObject)) * l90sx))) & (l90dy >= jr90d(0.0D0))) & (l90dy < (jr90d(jgetf90height9090cGDObject(this.f90gdObject)) * l90sy)));
    RETURN FALSE;
END m90pathContains9029090pII90rZ;
PROCEDURE (VAR this: GDGameLayerDesc) m90pathFrame9039090pAODD90rV*(l90frame90j1: JObjArray; l90originX: LONGREAL; l90originY: LONGREAL);
BEGIN
        this.f90hasPathBox := FALSE;
        this.f90worldImage := l90frame90j1;
        this.f90pathFrame := TRUE;
        this.f90pathOriginX := l90originX;
        this.f90pathOriginY := l90originY;
END m90pathFrame9039090pAODD90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90setSliderAngle9019090pI90rV*(l90angle: INTEGER);
  PROCEDURE jif90N113740(): INTEGER;
  BEGIN
    IF jm90supportsSliderRotation9009090h9090cGDCameraProjection(GDCameraProjection9090s90getInstance9009090h()) THEN RETURN l90angle ELSE RETURN 0 END;
  END jif90N113740;
BEGIN
        this.f90sliderAngle := jif90N113740();
        IF jr90exc # NIL THEN RETURN END;
END m90setSliderAngle9019090pI90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90sliderCoordinate9039090pIIZ90rI*(l90x: INTEGER; l90y: INTEGER; l90horizontal90j1: BOOLEAN): INTEGER;
  VAR
    l90centerX: LONGREAL;
    l90centerY: LONGREAL;
    l90angle90j1: LONGREAL;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
  PROCEDURE ^ jif90N113861(): INTEGER;
  PROCEDURE ^ jif90N114218(): LONGREAL;
  PROCEDURE jif90N113861(): INTEGER;
  BEGIN
    IF l90horizontal90j1 THEN RETURN l90x ELSE RETURN l90y END;
  END jif90N113861;
  PROCEDURE jif90N114218(): LONGREAL;
  BEGIN
    IF l90horizontal90j1 THEN RETURN ((l90centerX + (l90dx * Math9090s90cos9019090hD(l90angle90j1))) + (l90dy * Math9090s90sin9019090hD(l90angle90j1))) ELSE RETURN ((l90centerY - (l90dx * Math9090s90sin9019090hD(l90angle90j1))) + (l90dy * Math9090s90cos9019090hD(l90angle90j1))) END;
  END jif90N114218;
BEGIN
        IF (this.f90sliderAngle = 0) THEN
            RETURN jif90N113861();
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90centerX := (jr90d(jr90d(((GDGameLayer9090u90getXP9009090h(this.jself) + GDGameLayer9090u90getX29009090h(this.jself))))) * 0.5D0);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90centerY := (jr90d(jr90d(((GDGameLayer9090u90getYP9009090h(this.jself) + GDGameLayer9090u90getY29009090h(this.jself))))) * 0.5D0);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90angle90j1 := Math9090s90toRadians9019090hI(this.f90sliderAngle);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90dx := (jr90d(jr90d(l90x)) - l90centerX);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90dy := (jr90d(jr90d(l90y)) - l90centerY);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90l2i(Math9090s90round9019090hD(jif90N114218()));
    RETURN 0;
END m90sliderCoordinate9039090pIIZ90rI;
(*jparams GDGameLayer__m_initSelector_5__pTIIZAI_rV String,_,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90initSelector9059090pTIIZAI90rV*(l90resource: Object; l90total: INTEGER; l90unlocked: INTEGER; l90showStars: BOOLEAN; l90positions: JIntArray);
BEGIN
        IF (this.f90selector = GDLevelSelector9090sget90NONE()) THEN
            this.f90selector := GDLevelSelector9090new9059090hTIIZAI(l90resource, l90total, l90unlocked, l90showStars, l90positions);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90initSelector9059090pTIIZAI90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90beginMap90139090pZZZDDDDDDDIIJ90rV*(l90follow: BOOLEAN; l90round: BOOLEAN; l90rotate: BOOLEAN; l90padding: LONGREAL; l90range: LONGREAL; l90speed: LONGREAL; l90left90j1: LONGREAL; l90top90j1: LONGREAL; l90areaWidth: LONGREAL; l90areaHeight: LONGREAL; l90shiftX: INTEGER; l90shiftY: INTEGER; l90elapsed: LONGINT);
BEGIN
        IF (this.f90minimap = GDMinimap9090sget90NONE()) THEN
            this.f90minimap := GDMinimap9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90begin90149090hOZZZDDDDDDDIIJ9090cGDMinimap(this.f90minimap, this.jself, l90follow, l90round, l90rotate, l90padding, l90range, l90speed, l90left90j1, l90top90j1, l90areaWidth, l90areaHeight, l90shiftX, l90shiftY, l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
END m90beginMap90139090pZZZDDDDDDDIIJ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90configureCharacterSelector9039090pATAIAT290rV*(l90labels: JObjArray; l90bounds: JIntArray; l90animations: JObjArray);
BEGIN
        jm90updateSize9029090hII9090cGDObject(this.f90gdObject, l90bounds.a[0], l90bounds.a[1]);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90updateSize9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        this.f90characterSelector := GDCharacterSelector9090new9039090hATAIAT2(l90labels, l90bounds, l90animations);
        IF jr90exc # NIL THEN RETURN END;
END m90configureCharacterSelector9039090pATAIAT290rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90configureWeaponHud9039090pIIZ90rV*(l90width90j1: INTEGER; l90height90j1: INTEGER; l90hotkeys: BOOLEAN);
BEGIN
        jr90setget(jgetf90width9090cGDObject(this.f90gdObject), l90width90j1);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90height9090cGDObject(this.f90gdObject), l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90weaponHud := GDWeaponHud9090new9039090hIIZ(l90width90j1, l90height90j1, l90hotkeys);
        IF jr90exc # NIL THEN RETURN END;
END m90configureWeaponHud9039090pIIZ90rV;
(*jparams GDGameLayer__m_configureUpgradePicker_8__pTTTIIZZZ_rV String,String,String,_,_,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90configureUpgradePicker9089090pTTTIIZZZ90rV*(l90title: Object; l90subtitle: Object; l90rerollText: Object; l90rerolls: INTEGER; l90spacing: INTEGER; l90pause: BOOLEAN; l90darken: BOOLEAN; l90escape: BOOLEAN);
BEGIN
        this.f90upgradePicker := GDUpgradePicker9090new9089090hTTTIIZZZ(l90title, l90subtitle, l90rerollText, l90rerolls, l90spacing, l90pause, l90darken, l90escape);
        IF jr90exc # NIL THEN RETURN END;
END m90configureUpgradePicker9089090pTTTIIZZZ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90configureCenteredText9029090pII90rV*(l90width90j1: INTEGER; l90height90j1: INTEGER);
BEGIN
        this.f90centeredTextBox := TRUE;
        jr90setget(jgetf90width9090cGDObject(this.f90gdObject), l90width90j1);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90height9090cGDObject(this.f90gdObject), l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90updateSize9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90configureCenteredText9029090pII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90hitTop9009090p90rI*(): INTEGER;
  PROCEDURE jif90N118040(): INTEGER;
  BEGIN
    IF this.f90centeredTextBox THEN RETURN jr90idiv(jgetf90height9090cGDObject(this.f90gdObject), 2) ELSE RETURN 0 END;
  END jif90N118040;
BEGIN
        RETURN (GDGameLayer9090u90getYP9009090h(this.jself) - (jif90N118040()));
    RETURN 0;
END m90hitTop9009090p90rI;
PROCEDURE (VAR this: GDGameLayerDesc) m90hitBottom9009090p90rI*(): INTEGER;
  PROCEDURE jif90N118137(): INTEGER;
  BEGIN
    IF this.f90centeredTextBox THEN RETURN jr90idiv(jgetf90height9090cGDObject(this.f90gdObject), 2) ELSE RETURN 0 END;
  END jif90N118137;
BEGIN
        RETURN (GDGameLayer9090u90getY29009090h(this.jself) - (jif90N118137()));
    RETURN 0;
END m90hitBottom9009090p90rI;
(*jparams GDGameLayer__m_configureTextBackdrop_1__pT_rV String*)
PROCEDURE (VAR this: GDGameLayerDesc) m90configureTextBackdrop9019090pT90rV*(l90resource: Object);
BEGIN
        jm90textBackdrop9029090hOT9090cGDCameraProjection(GDCameraProjection9090s90getInstance9009090h(), this.jself, l90resource);
        IF jr90exc # NIL THEN RETURN END;
END m90configureTextBackdrop9019090pT90rV;
PROCEDURE GDGameLayer9090init90169090pOOOOOOAOTAOAOOAO2OOOZ*(this: GDGameLayer; l90primitiveDrawing: Object; l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90behaviorList: Object; l90velocityInterface: Object; l90remoteInfo: Object; l90groupInterface: JObjArray; l90gdName: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90viewPosition: Object; l90gdObject: Object; l90animationBehavior: Object; l90rotationAdjustment: BOOLEAN);
  VAR
    l90factories: JObjArray;
    l90size: INTEGER;
    l90spriteProjection: Object;
    l90rasterLimit: INTEGER;
    l90targetWidth: INTEGER;
    l90targetHeight: INTEGER;
    l90longestSide: INTEGER;
    l90animationName: Object;
    l90scaleProperties: Object;
    l90index: INTEGER;
    l90animation: Object;
    l90dimensionalBehavior: Object;
    jfi90N120560: INTEGER;
    jfit90N120560: JObjArray;
  PROCEDURE ^ jif90N1199011(): JObjArray;
  PROCEDURE ^ jif90N1199202(): INTEGER;
  PROCEDURE ^ jif90N120073(): INTEGER;
  PROCEDURE ^ jif90N120141(): INTEGER;
  PROCEDURE jif90N1199011(): JObjArray;
  BEGIN
    IF (jr90alen(this.f90worldImage) = 0) THEN RETURN l90animationInterfaceFactoryInterfaceArray ELSE RETURN GDGameLayer9090sget90SHARED90FRAME90FACTORY() END;
  END jif90N1199011;
  PROCEDURE jif90N1199202(): INTEGER;
  BEGIN
    IF AndroidUtil9090s90isAndroid9009090h() THEN RETURN GDGameLayer9090sget90MAX90ANDROID90SPRITE90EDGE() ELSE RETURN Integer9090sget90MAX90VALUE() END;
  END jif90N1199202;
  PROCEDURE jif90N120073(): INTEGER;
  BEGIN
    IF (this.f90spriteRasterWidth > 0) THEN RETURN this.f90spriteRasterWidth ELSE RETURN l90targetWidth END;
  END jif90N120073;
  PROCEDURE jif90N120141(): INTEGER;
  BEGIN
    IF (this.f90spriteRasterHeight > 0) THEN RETURN this.f90spriteRasterHeight ELSE RETURN l90targetHeight END;
  END jif90N120141;
BEGIN
        MultiPlayerGameLayer9090init9059090hOAOTOO(this, l90remoteInfo, l90groupInterface, l90gdName, l90layerInfo, l90viewPosition);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90primitiveDrawing := l90primitiveDrawing;
        this.f90gameLayerList := l90gameLayerList;
        this.f90gameLayerDestroyedList := l90gameLayerDestroyedList;
        this.f90behaviorList := l90behaviorList;
        this.f90gdObject := l90gdObject;
        this.f90animationPaused := FALSE;
        this.f90projectWidth := FALSE;
        this.f90velocityInterface := l90velocityInterface;
        GDGameLayer9090u90initPositionXYZ9039090hIII(this, jgetf90xP9090cGDObject(this.f90gdObject), jgetf90yP9090cGDObject(this.f90gdObject), jgetf90zOrder9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90initPosition9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90worldImage := jgetf90sharedFrame9090cGDObject(l90gdObject);
        IF jr90exc # NIL THEN RETURN END;
        l90factories := jif90N1199011();
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(l90factories);
        IF jr90exc # NIL THEN RETURN END;
        l90spriteProjection := GDCameraProjection9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90rasterLimit := jif90N1199202();
        IF jr90exc # NIL THEN RETURN END;
        l90targetWidth := jm90Width9019090hO9090cGDObject(this.f90gdObject, NullGraphics9090sget90NULL90GRAPHICS());
        IF jr90exc # NIL THEN RETURN END;
        l90targetHeight := jm90Height9019090hO9090cGDObject(this.f90gdObject, NullGraphics9090sget90NULL90GRAPHICS());
        IF jr90exc # NIL THEN RETURN END;
        l90longestSide := Math9090s90max9029090hII(l90targetWidth, l90targetHeight);
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90longestSide > l90rasterLimit) & (l90targetWidth > 0)) & (l90targetHeight > 0)) THEN
            this.f90spriteRasterWidth := Math9090s90max9029090hII(1, jr90l2i((jr90ldiv((l90targetWidth * l90rasterLimit), l90longestSide))));
            IF jr90exc # NIL THEN RETURN END;
            this.f90spriteRasterHeight := Math9090s90max9029090hII(1, jr90l2i((jr90ldiv((l90targetHeight * l90rasterLimit), l90longestSide))));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90spriteRasterWidth := 0;
            this.f90spriteRasterHeight := 0;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90animationName := jm90getAnimationFromIndex9019090hI9090cGDObject(this.f90gdObject, l90index);
            IF jr90exc # NIL THEN RETURN END;
            l90scaleProperties := ScaleProperties9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90scaleX9090cScaleProperties(l90scaleProperties), (jgetf90initScaleX9090cGDObject(this.f90gdObject) * jgetf90customScale9090cGDObject(this.f90gdObject)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90scaleY9090cScaleProperties(l90scaleProperties), (jgetf90initScaleY9090cGDObject(this.f90gdObject) * jgetf90customScale9090cGDObject(this.f90gdObject)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90scaleWidth9090cScaleProperties(l90scaleProperties), jif90N120073());
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90scaleHeight9090cScaleProperties(l90scaleProperties), jif90N120141());
            IF jr90exc # NIL THEN RETURN END;
            IF (((this.f90spriteRasterWidth = 0) & (l90animationName # jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()))) & (jm90indexOf9019090hT9090cString(l90animationName, GDGameLayer9090sget90HACK90ANIMATION90NAME()) >= 0)) THEN
                jr90setget(jgetf90shouldScale9090cScaleProperties(l90scaleProperties), TRUE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~(jisa90CustomTextBoxIndexedAnimationFactory(l90factories.a[l90index]))) THEN
                jm90setInitialScale9019090hO9090cAnimationInterfaceFactoryInterface(l90factories.a[l90index], l90scaleProperties);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90initIndexedAnimationInterfaceArrayP := jm90init9029090hOAO9090cGDAnimationBehaviorBase(l90animationBehavior, this.f90gdObject, l90factories);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N120560 := this.f90initIndexedAnimationInterfaceArrayP;
        jfi90N120560 := 0;
        LOOP
            IF jfi90N120560 >= jfit90N120560.jlen THEN EXIT END;
            l90animation := jfit90N120560.a[jfi90N120560]; jfi90N120560 := jfi90N120560 + 1;
            jm90prepareSprite9019090hO9090cGDCameraProjection(l90spriteProjection, l90animation);
            IF jr90exc # NIL THEN RETURN END;
        END;
        GDGameLayer9090u90setIndexedAnimationInterfaceArray9019090hAO(this, this.f90initIndexedAnimationInterfaceArrayP);
        IF jr90exc # NIL THEN RETURN END;
        IF ((jm90getSize9009090h9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[0]) >= 90) & l90rotationAdjustment) THEN
            this.f90resetAnimationBehavior := ResetRotationAnimationBehavior9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90resetAnimationBehavior := ResetAnimationBehavior9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cGDAnimationBehaviorBase(l90animationBehavior, this);
        IF jr90exc # NIL THEN RETURN END;
        
        IF ((jr90alen(this.f90initIndexedAnimationInterfaceArrayP) > 0) & jm90isThreed9009090h9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[0])) THEN
            l90dimensionalBehavior := GDThreedBehavior9090new9029090hOAO(l90animationBehavior, jr90toObjArray(this.f90initIndexedAnimationInterfaceArrayP));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90dimensionalBehavior := GDTwodBehavior9090new9019090hO(l90animationBehavior);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90dimensionalBehavior := l90dimensionalBehavior;
        this.f90combatBaseBehaviorP := CombatBaseBehavior9090new9029090hOO(DamageableBaseBehavior9090s90getInstance9009090h(), GDDestroyableSimpleBehavior9090new9019090hO(this));
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9029090hOO9090cGDTwodBehavior(this.f90dimensionalBehavior, this, l90gdObject);
        IF jr90exc # NIL THEN RETURN END;
        this.f90rectangleArrayOfArrays := l90rectangleArrayOfArrays;
END GDGameLayer9090init90169090pOOOOOOAOTAOAOOAO2OOOZ;
PROCEDURE GDGameLayer9090new90169090pOOOOOOAOTAOAOOAO2OOOZ*(l90primitiveDrawing: Object; l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90behaviorList: Object; l90velocityInterface: Object; l90remoteInfo: Object; l90groupInterface: JObjArray; l90gdName: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90viewPosition: Object; l90gdObject: Object; l90animationBehavior: Object; l90rotationAdjustment: BOOLEAN): Object;
  VAR this: GDGameLayer;
BEGIN
    GDGameLayer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameLayer9090init90169090pOOOOOOAOTAOAOOAO2OOOZ(this, l90primitiveDrawing, l90gameLayerList, l90gameLayerDestroyedList, l90behaviorList, l90velocityInterface, l90remoteInfo, l90groupInterface, l90gdName, l90animationInterfaceFactoryInterfaceArray, l90proceduralAnimationInterfaceFactoryInterfaceArray, l90layerInfo, l90rectangleArrayOfArrays, l90viewPosition, l90gdObject, l90animationBehavior, l90rotationAdjustment);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameLayer9090new90169090pOOOOOOAOTAOAOOAO2OOOZ;
PROCEDURE (VAR this: GDGameLayerDesc) m90hasCollisionMask9009090p90rZ*(): BOOLEAN;
BEGIN
        IF (((this.f90rectangleArrayOfArrays # NIL) & (jr90alen(this.f90rectangleArrayOfArrays) > 0)) & (jr90alen(jr90toObjArray(this.f90rectangleArrayOfArrays.a[0])) > 0)) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90hasCollisionMask9009090p90rZ;
(*jparams GDGameLayer__m_setGDObject_1__pO_rV GDObject*)
PROCEDURE (VAR this: GDGameLayerDesc) m90setGDObject9019090pO90rV*(l90gdObject: Object);
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        this.f90assignment := this.f90assignment + 1;
        this.f90gamepadTester := GDGamepadTester9090sget90NONE();
        IF jr90exc # NIL THEN RETURN END;
        this.f90strokeSurface := GDStrokeSurface9090sget90EMPTY();
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90skeleton # GDSkeletalSprite9090sget90EMPTY()) THEN
            this.f90skeleton := GDSkeletalSprite9090sget90EMPTY();
            IF jr90exc # NIL THEN RETURN END;
            this.f90worldImage := GDGameLayer9090sget90NO90WORLD90IMAGE();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90spriteMask := this.jself;
        this.f90maskSource := FALSE;
        l90size := jr90alen(this.f90initIndexedAnimationInterfaceArrayP);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            GDGameLayer9090u90resetFrameTime9019090hO(this.jself, this.f90initIndexedAnimationInterfaceArrayP.a[l90index]);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFrame9019090hI9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[l90index], jm90getFrameForAngle9029090hII9090cFrameUtil(this.f90frameUtil, jr90i16(0), 1));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90angleP9090cGDObject(l90gdObject), jgetf90angleP9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        jm90setAnimationArray9019090hAO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(this.f90dimensionalBehavior), this.f90initIndexedAnimationInterfaceArrayP);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setIndexedAnimationInterfaceArray9019090hAO(this.jself, this.f90initIndexedAnimationInterfaceArrayP);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9029090hOO9090cGDTwodBehavior(this.f90dimensionalBehavior, this.jself, l90gdObject);
        IF jr90exc # NIL THEN RETURN END;
        this.f90gdObject := l90gdObject;
        this.f90animationPaused := FALSE;
        this.f90projectWidth := FALSE;
        this.f90recolorizer := GDRecolorizer9090sget90EMPTY();
        IF jr90exc # NIL THEN RETURN END;
        this.f90mirrored := FALSE;
        this.f90emitters := GDGameLayer9090sget90NO90EMITTERS();
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90initPositionXYZ9039090hIII(this.jself, jgetf90xP9090cGDObject(this.f90gdObject), jgetf90yP9090cGDObject(this.f90gdObject), jgetf90zOrder9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90initPosition9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setDestroyed9019090hZ(this.jself, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90setGDObject9019090pO90rV;
(*jparams GDGameLayer__m_set_1__pO_rV GL*)
PROCEDURE (VAR this: GDGameLayerDesc) m90set9019090pO90rV*(l90gl: Object);
  VAR
    l90size: INTEGER;
    l90openGLSurfaceChangedInterface: Object;
    l90index: INTEGER;
BEGIN
        l90size := jr90alen(this.f90initIndexedAnimationInterfaceArrayP);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90openGLSurfaceChangedInterface := jcast90OpenGLSurfaceChangedInterface(this.f90initIndexedAnimationInterfaceArrayP.a[l90index]);
            IF jr90exc # NIL THEN RETURN END;
            jm90set9019090hO9090cOpenGLSurfaceChangedInterface(l90openGLSurfaceChangedInterface, l90gl);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90set9019090pO90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90getVelocityProperties9009090p90rO*(): Object;
BEGIN
        RETURN this.f90velocityInterface;
    RETURN NIL;
END m90getVelocityProperties9009090p90rO;
PROCEDURE (VAR this: GDGameLayerDesc) m90setRotation9019090pI90rV*(l90angleAdjustment: INTEGER);
BEGIN
        jm90setRotation9029090hOI9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(this.f90dimensionalBehavior), this.jself, l90angleAdjustment);
        IF jr90exc # NIL THEN RETURN END;
END m90setRotation9019090pI90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90getInitIndexedAnimationInterfaceArray9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90initIndexedAnimationInterfaceArrayP;
    RETURN NIL;
END m90getInitIndexedAnimationInterfaceArray9009090p90rAO;
PROCEDURE (VAR this: GDGameLayerDesc) m90setIndexedAnimationInterfaceArray9019090pAO90rV*(l90animationInterface: JObjArray);
BEGIN
        this.f90indexedAnimationInterfaceArrayP := l90animationInterface;
END m90setIndexedAnimationInterfaceArray9019090pAO90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90getIndexedAnimationInterfaceArray9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90indexedAnimationInterfaceArrayP;
    RETURN NIL;
END m90getIndexedAnimationInterfaceArray9009090p90rAO;
PROCEDURE (VAR this: GDGameLayerDesc) m90getIndexedAnimationInterface9009090p90rO*(): Object;
BEGIN
        RETURN this.f90indexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(this.f90gdObject)];
    RETURN NIL;
END m90getIndexedAnimationInterface9009090p90rO;
PROCEDURE (VAR this: GDGameLayerDesc) m90getCombatBaseBehavior9009090p90rO*(): Object;
BEGIN
        RETURN this.f90combatBaseBehaviorP;
    RETURN NIL;
END m90getCombatBaseBehavior9009090p90rO;
PROCEDURE (VAR this: GDGameLayerDesc) m90damage9029090pII90rV*(l90damage: INTEGER; l90damageType: INTEGER);
BEGIN
        jm90damage9029090hII9090cDamageableBaseBehavior(jm90getDamageableBaseBehavior9009090h9090cCombatBaseBehavior(this.f90combatBaseBehaviorP), l90damage, l90damageType);
        IF jr90exc # NIL THEN RETURN END;
END m90damage9029090pII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90getDamage9019090pI90rI*(l90damageType: INTEGER): INTEGER;
BEGIN
        RETURN jm90getDamage9019090hI9090cDamageableBaseBehavior(jm90getDamageableBaseBehavior9009090h9090cCombatBaseBehavior(this.f90combatBaseBehaviorP), l90damageType);
    RETURN 0;
END m90getDamage9019090pI90rI;
PROCEDURE (VAR this: GDGameLayerDesc) m90isDestroyed9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN jm90isDestroyed9009090h9090cDestroyableBaseBehavior(jm90getDestroyableBaseBehavior9009090h9090cCombatBaseBehavior(this.f90combatBaseBehaviorP));
    RETURN FALSE;
END m90isDestroyed9009090p90rZ;
PROCEDURE (VAR this: GDGameLayerDesc) m90setDestroyed9019090pZ90rV*(l90destroyed: BOOLEAN);
BEGIN
        jm90remove9019090hO9090cBasicArrayList(this.f90gameLayerList, this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90gameLayerDestroyedList, this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90setDestroyed9019090hZ9090cDestroyableBaseBehavior(jm90getDestroyableBaseBehavior9009090h9090cCombatBaseBehavior(this.f90combatBaseBehaviorP), l90destroyed);
        IF jr90exc # NIL THEN RETURN END;
END m90setDestroyed9019090pZ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90move9009090p90rV*();
  VAR
    l90velocityX: LONGINT;
    l90velocityY: LONGINT;
    l90scaleFactorValue: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        l90velocityX := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(this.f90velocityInterface));
        IF jr90exc # NIL THEN RETURN END;
        l90velocityY := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(this.f90velocityInterface));
        IF jr90exc # NIL THEN RETURN END;
        this.f90realX := (this.f90realX + l90velocityX);
        IF jr90exc # NIL THEN RETURN END;
        this.f90realY := (this.f90realY + l90velocityY);
        IF jr90exc # NIL THEN RETURN END;
        l90scaleFactorValue := jgetf90DEFAULT90SCALE90VALUE9090cScaleFactorFactory(this.f90scaleFactorFactory);
        IF jr90exc # NIL THEN RETURN END;
        l90x := jr90l2i((jr90ldiv(this.f90realX, l90scaleFactorValue)));
        IF jr90exc # NIL THEN RETURN END;
        l90y := jr90l2i((jr90ldiv(this.f90realY, l90scaleFactorValue)));
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090super90setPosition9039090hIII(this.jself, l90x, l90y, this.f90z);
        IF jr90exc # NIL THEN RETURN END;
END m90move9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90isMovingX9009090p90rI*(): INTEGER;
BEGIN
        RETURN (jr90idiv(jm90getScaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(this.f90velocityInterface)), this.f90SCALE90FACTOR));
    RETURN 0;
END m90isMovingX9009090p90rI;
PROCEDURE (VAR this: GDGameLayerDesc) m90isMovingY9009090p90rI*(): INTEGER;
BEGIN
        RETURN (jr90idiv(jm90getScaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(this.f90velocityInterface)), this.f90SCALE90FACTOR));
    RETURN 0;
END m90isMovingY9009090p90rI;
PROCEDURE (VAR this: GDGameLayerDesc) m90setPosition9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90z: INTEGER);
  VAR
    l90scaleFactorValue: INTEGER;
BEGIN
        GDGameLayer9090super90setPosition9039090hIII(this.jself, l90x, l90y, l90z);
        IF jr90exc # NIL THEN RETURN END;
        l90scaleFactorValue := jgetf90DEFAULT90SCALE90VALUE9090cScaleFactorFactory(ScaleFactorFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        this.f90realX := (l90x * l90scaleFactorValue);
        IF jr90exc # NIL THEN RETURN END;
        this.f90realY := (l90y * l90scaleFactorValue);
        IF jr90exc # NIL THEN RETURN END;
END m90setPosition9039090pIII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90AddForceUsingPolarCoordinates9039090pDDD90rV*(l90angle90j1: LONGREAL; l90length: LONGREAL; l90clearing: LONGREAL);
BEGIN
        GDGameLayer9090u90AddForceUsingPolarCoordinates9039090hFFF(this.jself, jr90d2f(l90angle90j1), jr90d2f(l90length), jr90d2f(l90clearing));
        IF jr90exc # NIL THEN RETURN END;
END m90AddForceUsingPolarCoordinates9039090pDDD90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90AddForceUsingPolarCoordinates9039090pFFF90rV*(l90angle90j2: REAL; l90length90j1: REAL; l90clearing90j1: REAL);
  VAR
    l90adjustedAngle: INTEGER;
BEGIN
        l90adjustedAngle := jr90i16(jr90d2i(l90angle90j2));
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90adjustedAngle > 359) DO
            IF jr90exc # NIL THEN RETURN END;
            l90adjustedAngle := jr90i16((l90adjustedAngle - 360));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90adjustedAngle < 0) DO
            IF jr90exc # NIL THEN RETURN END;
            l90adjustedAngle := jr90i16((l90adjustedAngle + 360));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90forceAngle9090cGDObject(this.f90gdObject), l90adjustedAngle);
        IF jr90exc # NIL THEN RETURN END;
        jm90setVelocityi9039090hJII9090cVelocityProperties(this.f90velocityInterface, (jr90d2l(l90length90j1) * this.f90SCALE90FACTOR2), l90adjustedAngle, 0);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90clearing90j1 = jr90d2f(jr90d(1.0E0))) THEN
            IF (this.f90processor = this.f90moveProcessor) THEN
                this.f90processor := MoveAndUpdateProcessor9090new9029090hOO(this.jself, this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90AddForceUsingPolarCoordinates9039090pFFF90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90linearVelocityAngle9009090p90rI*(): INTEGER;
  VAR
    l90vx: LONGINT;
    l90vy: LONGINT;
BEGIN
        l90vx := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(GDGameLayer9090u90getVelocityProperties9009090h(this.jself)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90vy := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(GDGameLayer9090u90getVelocityProperties9009090h(this.jself)));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90l2i(Math9090s90round9019090hD(Math9090s90toDegrees9019090hD(Math9090s90atan29029090hJJ(l90vy, l90vx))));
    RETURN 0;
END m90linearVelocityAngle9009090p90rI;
PROCEDURE (VAR this: GDGameLayerDesc) m90StopForce9009090p90rV*();
BEGIN
        jm90setVelocityi9039090hIII9090cVelocityProperties(this.f90velocityInterface, 0, 0, 0);
        IF jr90exc # NIL THEN RETURN END;
END m90StopForce9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90AddForce9029090pDD90rV*(l90x90j1: LONGREAL; l90y90j1: LONGREAL);
BEGIN
        GDGameLayer9090u90AddForce9029090hII(this.jself, jr90l2i(Math9090s90round9019090hD(l90x90j1)), jr90l2i(Math9090s90round9019090hD(l90y90j1)));
        IF jr90exc # NIL THEN RETURN END;
END m90AddForce9029090pDD90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90AddForce9029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
BEGIN
        jm90setint9019090hI9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(this.f90velocityInterface), (l90x * this.f90SCALE90FACTOR2));
        IF jr90exc # NIL THEN RETURN END;
        jm90setint9019090hI9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(this.f90velocityInterface), (l90y * this.f90SCALE90FACTOR2));
        IF jr90exc # NIL THEN RETURN END;
END m90AddForce9029090pII90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90rememberPlacement9009090p90rV*();
BEGIN
        this.f90placementX := jgetf90xP9090cGDObject(this.f90gdObject);
        IF jr90exc # NIL THEN RETURN END;
        this.f90placementY := jgetf90yP9090cGDObject(this.f90gdObject);
        IF jr90exc # NIL THEN RETURN END;
        this.f90hasPlacement := TRUE;
END m90rememberPlacement9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90restorePlacement9009090p90rV*();
BEGIN
        IF (this.f90titleMenu # GDTitleMenu9090sget90EMPTY()) THEN
            jm90reset9019090hO9090cGDTitleMenu(this.f90titleMenu, this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90upgradePicker # GDUpgradePicker9090sget90EMPTY()) THEN
            jm90reset9009090h9090cGDUpgradePicker(this.f90upgradePicker);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90characterSelector # GDCharacterSelector9090sget90EMPTY()) THEN
            jm90reset9009090h9090cGDCharacterSelector(this.f90characterSelector);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90gameOverDialog # GDGameOverDialog9090sget90EMPTY()) THEN
            jm90reset9009090h9090cGDGameOverDialog(this.f90gameOverDialog);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90dialogueBox # GDDialogueBox9090sget90EMPTY()) THEN
            jm90reset9009090h9090cGDDialogueBox(this.f90dialogueBox);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90transition := GDFlashTransition9090sget90NONE();
        IF jr90exc # NIL THEN RETURN END;
        this.f90textEntryActive := FALSE;
        this.f90textEntryValue := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90dialog # GDSettingsDialog9090sget90EMPTY()) THEN
            jm90reset9019090hO9090cGDSettingsDialog(this.f90dialog, this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90shop # GDShopDialog9090sget90EMPTY()) THEN
            jm90reset9019090hO9090cGDShopDialog(this.f90shop, this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90floatingLabel := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90hasPlacement THEN
            jm90setX9019090hI9090cGDObject(this.f90gdObject, this.f90placementX);
            IF jr90exc # NIL THEN RETURN END;
            jm90setY9019090hI9090cGDObject(this.f90gdObject, this.f90placementY);
            IF jr90exc # NIL THEN RETURN END;
            GDGameLayer9090u90updatePosition9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90restorePlacement9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90updatePosition9009090p90rV*();
BEGIN
        GDGameLayer9090u90setPosition9039090hIII(this.jself, jgetf90xP9090cGDObject(this.f90gdObject), jgetf90yP9090cGDObject(this.f90gdObject), jgetf90zOrder9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
END m90updatePosition9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90updateSize9009090p90rV*();
BEGIN
        GDGameLayer9090u90setWidth9019090hI(this.jself, jgetf90width9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90setHeight9019090hI(this.jself, jgetf90height9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
END m90updateSize9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90process9019090pJ90rV*(l90timeDelta: LONGINT);
BEGIN
        jm90processt9019090hJ9090cProcessor(this.f90processor, l90timeDelta);
        IF jr90exc # NIL THEN RETURN END;
END m90process9019090pJ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90updateGDObject9019090pJ90rV*(l90timeDelta: LONGINT);
  VAR
    l90opacity: INTEGER;
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        jm90setX9019090hI9090cGDObject(this.f90gdObject, this.f90x);
        IF jr90exc # NIL THEN RETURN END;
        jm90setY9019090hI9090cGDObject(this.f90gdObject, this.f90y);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90updateRotation9019090hJ(this.jself, l90timeDelta);
        IF jr90exc # NIL THEN RETURN END;
        l90opacity := jr90d2i(jgetf90opacity9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90opacity < 0) THEN
            l90opacity := 0;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(this.f90initIndexedAnimationInterfaceArrayP);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90setAlpha9019090hI9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[l90index], l90opacity);
            IF jr90exc # NIL THEN RETURN END;
            jm90process9029090hOO9090cScalableBaseProcessor(this.f90scalableProcessor, this.jself, this.f90initIndexedAnimationInterfaceArrayP.a[l90index]);
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90basicColor9090cGDObject(this.f90gdObject) # jgetf90NULL90COLOR9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())) THEN
                jm90changeBasicColor9019090hO9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[l90index], jgetf90basicColor9090cGDObject(this.f90gdObject));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateGDObject9019090pJ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90hasAnimationEnded9009090p90rZ*(): BOOLEAN;
  VAR
    l90current: Object;
BEGIN
        l90current := this.f90initIndexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(this.f90gdObject)];
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN GDIndividualAnimationBehavior9090s90hasAnimationEnded9019090hO(l90current);
    RETURN FALSE;
END m90hasAnimationEnded9009090p90rZ;
(*jparams GDGameLayer__m_resetFrameTime_1__pO_rV IndexedAnimation*)
PROCEDURE (VAR this: GDGameLayerDesc) m90resetFrameTime9019090pO90rV*(l90animation: Object);
  VAR
    l90behavior: Object;
BEGIN
        IF jisa90IndexedAnimationBehavior(jm90getAnimationBehavior9009090h9090cIndexedAnimation(l90animation)) THEN
            l90behavior := jcast90IndexedAnimationBehavior(jm90getAnimationBehavior9009090h9090cIndexedAnimation(l90animation));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90elapsedTime9090cIndexedAnimationBehavior(l90behavior), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90resetFrameTime9019090pO90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90pauseAnimation9009090p90rV*();
BEGIN
        this.f90pausedFrame := jm90getFrame9009090h9090cIndexedAnimation(GDGameLayer9090u90getIndexedAnimationInterface9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
        this.f90animationPaused := TRUE;
END m90pauseAnimation9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90changeFrame9019090pI90rV*(l90frame: INTEGER);
BEGIN
        jm90setFrame9019090hI9090cIndexedAnimation(GDGameLayer9090u90getIndexedAnimationInterface9009090h(this.jself), l90frame);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pausedFrame := l90frame;
END m90changeFrame9019090pI90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90advanceSingleFrame9029090pJI90rV*(l90delta: LONGINT; l90duration: INTEGER);
BEGIN
        IF (this.f90timedAnimation # jgetf90animation9090cGDObject(this.f90gdObject)) THEN
            this.f90timedAnimation := jgetf90animation9090cGDObject(this.f90gdObject);
            IF jr90exc # NIL THEN RETURN END;
            this.f90singleFrameElapsed := 0;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90singleFrameDuration := l90duration;
        IF (((~this.f90animationPaused) & (l90duration >= 0)) & (this.f90singleFrameElapsed < l90duration)) THEN
            this.f90singleFrameElapsed := (this.f90singleFrameElapsed + Math9090s90round9019090hD((jr90d(l90delta) * Math9090s90abs9019090hD(jr90d(jgetf90timeScale9090cGDObject(this.f90gdObject))))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90advanceSingleFrame9029090pJI90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90singleFrameEnded9009090p90rZ*(): BOOLEAN;
BEGIN
        IF (this.f90timedAnimation # jgetf90animation9090cGDObject(this.f90gdObject)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((this.f90singleFrameDuration >= 0) & (this.f90singleFrameElapsed >= this.f90singleFrameDuration));
    RETURN FALSE;
END m90singleFrameEnded9009090p90rZ;
PROCEDURE (VAR this: GDGameLayerDesc) m90resetAnimation9009090p90rV*();
BEGIN
        this.f90pausedFrame := 0;
        this.f90timedAnimation := (-1);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90resetFrameTime9019090hO(this.jself, this.f90initIndexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(this.f90gdObject)]);
        IF jr90exc # NIL THEN RETURN END;
        jm90resetAnimation9029090hAOI9090cResetAnimationBehavior(this.f90resetAnimationBehavior, this.f90indexedAnimationInterfaceArrayP, jgetf90animation9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
END m90resetAnimation9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90animate9019090pJ90rV*(l90timeDelta: LONGINT);
  VAR
    l90current: Object;
    l90clip: Object;
BEGIN
        jm90reduce9039090hOII9090cVelocityBehaviorBase(this.f90velocityBehavior, this.f90velocityInterface, 30, 100);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90video9090cGDObject(this.f90gdObject) # GDVideoTimeline9090sget90EMPTY()) THEN
            l90clip := jgetf90video9090cGDObject(this.f90gdObject);
            IF jr90exc # NIL THEN RETURN END;
            jm90advance9019090hJ9090cGDVideoTimeline(l90clip, l90timeDelta);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90animation9090cGDObject(this.f90gdObject), jm90strip9009090h9090cGDVideoTimeline(l90clip));
            IF jr90exc # NIL THEN RETURN END;
            GDGameLayer9090u90changeFrame9019090hI(this.jself, jm90offset9009090h9090cGDVideoTimeline(l90clip));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF this.f90animationPaused THEN
            l90current := GDGameLayer9090u90getIndexedAnimationInterface9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            IF (((jm90getFrame9009090h9090cIndexedAnimation(l90current) # this.f90pausedFrame) & (this.f90pausedFrame >= 0)) & (this.f90pausedFrame < jm90getSize9009090h9090cIndexedAnimation(l90current))) THEN
                jm90setFrame9019090hI9090cIndexedAnimation(l90current, this.f90pausedFrame);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90animate9039090hOAOJ9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(this.f90dimensionalBehavior), this.f90gdObject, this.f90initIndexedAnimationInterfaceArrayP, l90timeDelta);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90nextFrame9009090h9090cAnimation(this.f90primitiveDrawing);
        IF jr90exc # NIL THEN RETURN END;
END m90animate9019090pJ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90updateRotation9019090pJ90rV*(l90timeDelta: LONGINT);
BEGIN
        jm90updateRotation9029090hOJ9090cGDTwodBehavior(this.f90dimensionalBehavior, this.jself, l90timeDelta);
        IF jr90exc # NIL THEN RETURN END;
END m90updateRotation9019090pJ90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90setScaleWidth9019090pF90rV*(l90value90j1: REAL);
BEGIN
        jr90setget(jgetf90scaleX9090cGDObject(this.f90gdObject), l90value90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90projectWidth := (jm90supportsWidthScale9009090h9090cGDCameraProjection(GDCameraProjection9090s90getInstance9009090h()) & (this.f90scalableProcessor = ScalableBaseProcessor9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        IF (~this.f90projectWidth) THEN
            GDGameLayer9090u90setScalable9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            GDGameLayer9090u90updateGDObject9019090hI(this.jself, 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090u90updateSize9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90setScaleWidth9019090pF90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90setScalable9009090p90rV*();
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        this.f90projectWidth := FALSE;
        IF (this.f90scalableProcessor = ScalableBaseProcessor9090s90getInstance9009090h()) THEN
            l90size := jr90alen(this.f90initIndexedAnimationInterfaceArrayP);
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                jm90setMaxScale9029090hFF9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[l90index], 5.0E0, 5.0E0);
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90scalableProcessor := ScalableProcessor9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
END m90setScalable9009090p90rV;
(*jparams GDGameLayer__m_isDestination_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDGameLayerDesc) m90isDestination9019090pO90rZ*(l90gdGameLayer: Object): BOOLEAN;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isDestination9019090pO90rZ;
PROCEDURE (VAR this: GDGameLayerDesc) m90AnimationFrameCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getSize9009090h9090cIndexedAnimation(GDGameLayer9090u90getIndexedAnimationInterface9009090h(this.jself));
    RETURN 0;
END m90AnimationFrameCount9009090p90rI;
(*jparams GDGameLayer__m_paint_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameLayerDesc) m90paint9019090pO90rV*(l90graphics: Object);
BEGIN
        GDGameLayer9090u90paintView9049090hOIIZ(this.jself, l90graphics, this.f90viewOriginX, this.f90viewOriginY, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9019090pO90rV;
(*jparams GDGameLayer__m_paintView_4__pOIIZ_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90paintView9049090pOIIZ90rV*(l90graphics: Object; l90originX90j1: INTEGER; l90originY90j1: INTEGER; l90captured: BOOLEAN);
  VAR
    l90source: Object;
    l90mask: Object;
    l90width90j1: INTEGER;
    l90height90j1: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90clipX: INTEGER;
    l90clipY: INTEGER;
    l90clipWidth: INTEGER;
    l90clipHeight: INTEGER;
    l90projection: Object;
    l90saved: INTEGER;
    jres90N132105: Object;
    jexc90N132105: Object;
    jtbrk90N132105: BOOLEAN;
    jtcont90N132105: BOOLEAN;
  PROCEDURE ^ jif90N131523(): INTEGER;
  PROCEDURE ^ jif90N131675(): INTEGER;
  PROCEDURE ^ jtry90N132105();
  PROCEDURE jif90N131523(): INTEGER;
  BEGIN
    IF l90captured THEN RETURN l90originX90j1 ELSE RETURN jgetf90viewOriginX9090cGDGameLayer(l90source) END;
  END jif90N131523;
  PROCEDURE jif90N131675(): INTEGER;
  BEGIN
    IF l90captured THEN RETURN l90originY90j1 ELSE RETURN jgetf90viewOriginY9090cGDGameLayer(l90source) END;
  END jif90N131675;
  PROCEDURE jtry90N132105();
  BEGIN
            GDGameLayer9090u90paintContents9049090hOIIZ(this.jself, l90graphics, l90originX90j1, l90originY90j1, l90captured);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N132105;
BEGIN
        IF this.f90maskSource THEN
            RETURN;
        END;
        l90source := this.f90spriteMask;
        IF (((l90source = this.jself) OR (~jgetf90maskSource9090cGDGameLayer(l90source))) OR (jgetf90assignment9090cGDGameLayer(l90source) # this.f90maskAssignment)) THEN
            GDGameLayer9090u90paintContents9049090hOIIZ(this.jself, l90graphics, l90originX90j1, l90originY90j1, l90captured);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90mask := jgetf90gdObject9090cGDGameLayer(l90source);
        IF jr90exc # NIL THEN RETURN END;
        l90width90j1 := Math9090s90round9019090hF((jr90d2f(jr90d(jgetf90width9090cGDObject(l90mask))) * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(l90mask))));
        IF jr90exc # NIL THEN RETURN END;
        l90height90j1 := Math9090s90round9019090hF((jr90d2f(jr90d(jgetf90height9090cGDObject(l90mask))) * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(l90mask))));
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90width90j1 <= 0) OR (l90height90j1 <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90x := ((jm90getXP9009090h9090cGDGameLayer(l90source) - (jif90N131523())) - jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90width90j1)) * jgetf90maskAnchorX9090cGDObject(l90mask)))));
        IF jr90exc # NIL THEN RETURN END;
        l90y := ((jm90getYP9009090h9090cGDGameLayer(l90source) - (jif90N131675())) - jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90height90j1)) * jgetf90maskAnchorY9090cGDObject(l90mask)))));
        IF jr90exc # NIL THEN RETURN END;
        l90clipX := jm90getClipX9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90clipY := jm90getClipY9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90clipWidth := jm90getClipWidth9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90clipHeight := jm90getClipHeight9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90projection := GDCameraProjection9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90saved := jm90clipViewport9059090hOIIII9090cGDCameraProjection(l90projection, l90graphics, l90x, l90y, l90width90j1, l90height90j1);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N132105 := FALSE; jtcont90N132105 := FALSE; jres90N132105 := NIL;
        jtry90N132105(); jres90N132105 := jr90takeExc();
        IF jres90N132105 # NIL THEN
            jexc90N132105 := jr90excObj(jres90N132105);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90restoreViewport9069090hOIIIII9090cGDCameraProjection(l90projection, l90graphics, l90saved, l90clipX, l90clipY, l90clipWidth, l90clipHeight);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N132105);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90restoreViewport9069090hOIIIII9090cGDCameraProjection(l90projection, l90graphics, l90saved, l90clipX, l90clipY, l90clipWidth, l90clipHeight);
            IF jr90exc # NIL THEN RETURN END;
END m90paintView9049090pOIIZ90rV;
(*jparams GDGameLayer__m_paintContents_4__pOIIZ_rV Graphics,_,_,_*)
PROCEDURE (VAR this: GDGameLayerDesc) m90paintContents9049090pOIIZ90rV*(l90graphics: Object; l90originX90j1: INTEGER; l90originY90j1: INTEGER; l90captured: BOOLEAN);
  VAR
    l90viewPosition90j1: Object;
    l90x: INTEGER;
    l90y: INTEGER;
    l90zoom: LONGREAL;
    l90projection: Object;
    l90widthScale: REAL;
    l90spriteGraphics: Object;
    l90palette: Object;
    l90fade: BOOLEAN;
    l90previousAlpha: REAL;
    l90width90j1: INTEGER;
    l90height90j1: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90clipWidth: INTEGER;
    l90clipHeight: INTEGER;
    l90saved: INTEGER;
    l90transformed: BOOLEAN;
    l90text: Object;
    l90textX: INTEGER;
    l90textY: INTEGER;
    l90image90j1: Object;
    l90rgb: INTEGER;
    l90opacity: INTEGER;
    l90sx90j1: REAL;
    l90sy90j1: REAL;
    l90e: Object;
    jres90N132626: Object;
    jexc90N132626: Object;
    jtbrk90N132626: BOOLEAN;
    jtcont90N132626: BOOLEAN;
    jres90N1340998: Object;
    jexc90N1340998: Object;
    jtbrk90N1340998: BOOLEAN;
    jtcont90N1340998: BOOLEAN;
    jres90N136674: Object;
    jexc90N136674: Object;
    jtbrk90N136674: BOOLEAN;
    jtcont90N136674: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE ^ jif90N1330994(): LONGREAL;
  PROCEDURE ^ jif90N133205(): REAL;
  PROCEDURE ^ jif90N133323(): Object;
  PROCEDURE ^ jif90N133855(): BOOLEAN;
  PROCEDURE ^ jif90N13399992(): REAL;
  PROCEDURE ^ jif90N1369951(): INTEGER;
  PROCEDURE ^ jif90N1369975(): INTEGER;
  PROCEDURE ^ jif90N1373994(): Object;
  PROCEDURE ^ jif90N137601(): INTEGER;
  PROCEDURE ^ jtry90N132626();
  PROCEDURE ^ jtry90N1340998();
  PROCEDURE ^ jtry90N136674();
  PROCEDURE jif90N1330994(): LONGREAL;
  BEGIN
    IF l90captured THEN RETURN 1.0D0 ELSE RETURN this.f90viewZoom END;
  END jif90N1330994;
  PROCEDURE jif90N133205(): REAL;
  BEGIN
    IF this.f90projectWidth THEN RETURN Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(this.f90gdObject)) ELSE RETURN 1.0E0 END;
  END jif90N133205;
  PROCEDURE jif90N133323(): Object;
  BEGIN
    IF (l90widthScale = 1.0E0) THEN RETURN l90graphics ELSE RETURN jm90scaleWidth9039090hOFI9090cGDCameraProjection(l90projection, l90graphics, l90widthScale, l90x) END;
  END jif90N133323;
  PROCEDURE jif90N133855(): BOOLEAN;
  BEGIN
    IF (l90palette = GDRecolorizer9090sget90EMPTY()) THEN RETURN (jr90alen(this.f90worldImage) = 0) ELSE RETURN (this.f90tiledImage OR (jr90alen(this.f90panelMargins) > 0)) END;
  END jif90N133855;
  PROCEDURE jif90N13399992(): REAL;
  BEGIN
    IF l90fade THEN RETURN jm90beginOpacity9029090hOF9090cGDCameraProjection(l90projection, l90graphics, Math9090s90max9029090hFF(0.0E0, (jgetf90opacity9090cGDObject(this.f90gdObject) / 255.0E0))) ELSE RETURN 1.0E0 END;
  END jif90N13399992;
  PROCEDURE jif90N1369951(): INTEGER;
  BEGIN
    IF l90transformed THEN RETURN 0 ELSE RETURN l90x END;
  END jif90N1369951;
  PROCEDURE jif90N1369975(): INTEGER;
  BEGIN
    IF l90transformed THEN RETURN 0 ELSE RETURN l90y END;
  END jif90N1369975;
  PROCEDURE jif90N1373994(): Object;
  BEGIN
    IF (l90palette = GDRecolorizer9090sget90EMPTY()) THEN RETURN this.f90worldImage.a[0] ELSE RETURN jm90frame9029090hII9090cGDRecolorizer(l90palette, jgetf90animation9090cGDObject(this.f90gdObject), jm90getFrame9009090h9090cIndexedAnimation(GDGameLayer9090u90getIndexedAnimationInterface9009090h(this.jself))) END;
  END jif90N1373994;
  PROCEDURE jif90N137601(): INTEGER;
  BEGIN
    IF (jgetf90basicColor9090cGDObject(this.f90gdObject) = jgetf90NULL90COLOR9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())) THEN RETURN 16777215 ELSE RETURN jr90bandI(jm90intValue9009090h9090cBasicColor(jgetf90basicColor9090cGDObject(this.f90gdObject)), 16777215) END;
  END jif90N137601;
  PROCEDURE jtry90N132626();
  BEGIN
            GDGameLayer9090super90paintFirst9019090hO(this.jself, l90graphics);
            IF jr90exc # NIL THEN RETURN END;
            l90viewPosition90j1 := GDGameLayer9090u90getViewPosition9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            l90x := (jm90getX9009090h9090cViewPositionBase(l90viewPosition90j1) - l90originX90j1);
            IF jr90exc # NIL THEN RETURN END;
            l90y := (jm90getY9009090h9090cViewPositionBase(l90viewPosition90j1) - l90originY90j1);
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90strokeSurface # GDStrokeSurface9090sget90EMPTY()) THEN
                jm90paint9039090hOII9090cGDStrokeSurface(this.f90strokeSurface, l90graphics, l90x, l90y);
                IF jr90exc # NIL THEN RETURN END;
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (((~l90captured) & (this.f90renderView # GDRenderView9090sget90EMPTY())) & jm90paint9059090hOIIII9090cGDRenderView(this.f90renderView, l90graphics, l90x, l90y, jgetf90width9090cGDObject(this.f90gdObject), jgetf90height9090cGDObject(this.f90gdObject))) THEN
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90zoom := jif90N1330994();
            IF jr90exc # NIL THEN RETURN END;
            l90projection := GDCameraProjection9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90widthScale := jif90N133205();
            IF jr90exc # NIL THEN RETURN END;
            IF (l90widthScale = jr90d2f(jr90d(0.0E0))) THEN
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90spriteGraphics := jif90N133323();
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90mirrored THEN
                jm90reflect9049090hODII9090cGDCameraProjection(l90projection, l90graphics, l90zoom, l90y, jgetf90height9090cGDObject(this.f90gdObject));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (l90zoom # 1.0D0) THEN
                jm90transform9029090hOD9090cGDCameraProjection(l90projection, l90graphics, l90zoom);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90sliderAngle # 0) THEN
                jm90rotateSlider9059090hODIII9090cGDCameraProjection(l90projection, l90graphics, l90zoom, this.f90sliderAngle, (l90x + jr90idiv(((GDGameLayer9090u90getX29009090h(this.jself) - GDGameLayer9090u90getXP9009090h(this.jself))), 2)), (l90y + jr90idiv(((GDGameLayer9090u90getY29009090h(this.jself) - GDGameLayer9090u90getYP9009090h(this.jself))), 2)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90palette := this.f90recolorizer;
            l90fade := ((jgetf90opacity9090cGDObject(this.f90gdObject) < jr90d2f(jr90d(255))) & (jif90N133855()));
            IF jr90exc # NIL THEN RETURN END;
            l90previousAlpha := jif90N13399992();
            IF jr90exc # NIL THEN RETURN END;
            jtbrk90N1340998 := FALSE; jtcont90N1340998 := FALSE; jres90N1340998 := NIL;
            jtry90N1340998(); jres90N1340998 := jr90takeExc();
            IF jres90N1340998 # NIL THEN
                jexc90N1340998 := jr90excObj(jres90N1340998);
                IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                IF l90fade THEN
                    jm90endOpacity9029090hOF9090cGDCameraProjection(l90projection, l90graphics, l90previousAlpha);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF (((this.f90sliderAngle # 0) OR this.f90mirrored) OR (l90zoom # 1.0D0)) THEN
                    jm90transform9029090hOD9090cGDCameraProjection(l90projection, l90graphics, 1.0D0);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    jr90throw(jres90N1340998);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
                IF l90fade THEN
                    jm90endOpacity9029090hOF9090cGDCameraProjection(l90projection, l90graphics, l90previousAlpha);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF (((this.f90sliderAngle # 0) OR this.f90mirrored) OR (l90zoom # 1.0D0)) THEN
                    jm90transform9029090hOD9090cGDCameraProjection(l90projection, l90graphics, 1.0D0);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            IF jret THEN RETURN END;
            IF (this.f90titleMenu # GDTitleMenu9090sget90EMPTY()) THEN
                jm90paint9039090hOII9090cGDTitleMenu(this.f90titleMenu, l90graphics, l90x, l90y);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90dialog # GDSettingsDialog9090sget90EMPTY()) THEN
                jm90paint9039090hOII9090cGDSettingsDialog(this.f90dialog, l90graphics, l90x, l90y);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90shop # GDShopDialog9090sget90EMPTY()) THEN
                jm90paint9039090hOII9090cGDShopDialog(this.f90shop, l90graphics, l90x, l90y);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cString(this.f90floatingLabel)) THEN
                GDShopDialog9090s90paintNotice9049090hOIIT(l90graphics, l90x, l90y, this.f90floatingLabel);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90selector # GDLevelSelector9090sget90NONE()) THEN
                jm90paint9039090hOII9090cGDLevelSelector(this.f90selector, l90graphics, l90x, l90y);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90minimap # GDMinimap9090sget90NONE()) THEN
                jm90paint9039090hOII9090cGDMinimap(this.f90minimap, l90graphics, l90x, l90y);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((((~l90captured) & (~AndroidUtil9090s90isAndroid9009090h())) & (this.f90bitmapText = GDBitmapText9090sget90EMPTY())) & (jr90alen(this.f90worldImage) = 0)) THEN
                GDGameLayer9090u90paintDebug9019090hO(this.jself, l90graphics);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N132626;
  PROCEDURE jtry90N1340998();
  BEGIN
                IF (this.f90field # GDMarchingField9090sget90EMPTY()) THEN
                    jm90paintFill9019090hO9090cGDMarchingField(this.f90field, l90graphics);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((this.f90fieldMask # GDMarchingField9090sget90EMPTY()) & (jr90alen(this.f90worldImage) > 0)) THEN
                    jm90paint9049090hOOII9090cGDMarchingField(this.f90fieldMask, l90spriteGraphics, this.f90worldImage.a[0], l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (jr90alen(this.f90emitters) # 0) THEN
                    jm90paint9039090hOII9090cGDParticleEmitter(this.f90emitters.a[0], l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90pathOverlay # GDPathMotion9090sget90EMPTY()) THEN
                    jm90paint9049090hOOII9090cGDPathMotion(this.f90pathOverlay, this.jself, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90viewControl # GDViewControl9090sget90EMPTY()) THEN
                    jm90paint9039090hOII9090cGDViewControl(this.f90viewControl, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90dialogueBox # GDDialogueBox9090sget90EMPTY()) THEN
                    jm90paint9059090hOIIII9090cGDDialogueBox(this.f90dialogueBox, l90graphics, l90x, l90y, jgetf90width9090cGDObject(this.f90gdObject), jgetf90height9090cGDObject(this.f90gdObject));
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90gameOverDialog # GDGameOverDialog9090sget90EMPTY()) THEN
                    jm90paint9059090hOIIII9090cGDGameOverDialog(this.f90gameOverDialog, l90graphics, l90x, l90y, jgetf90width9090cGDObject(this.f90gdObject), jgetf90height9090cGDObject(this.f90gdObject));
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90questPanel # Panel9090sget90EMPTY()) THEN
                    jm90paint9039090hOII9090cPanel(this.f90questPanel, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90characterSelector # GDCharacterSelector9090sget90EMPTY()) THEN
                    jm90paint9039090hOII9090cGDCharacterSelector(this.f90characterSelector, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90weaponHud # GDWeaponHud9090sget90EMPTY()) THEN
                    jm90paint9049090hOIIJ9090cGDWeaponHud(this.f90weaponHud, l90graphics, l90x, l90y, System9090s90currentTimeMillis9009090h());
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (jr90alen(this.f90gamepadTester) > 0) THEN
                    jm90paint9049090hOOII9090cGDGamepadTester(this.f90gamepadTester.a[0], l90graphics, this.jself, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90upgradePicker # GDUpgradePicker9090sget90EMPTY()) THEN
                    jm90paint9059090hOIIII9090cGDUpgradePicker(this.f90upgradePicker, l90graphics, l90x, l90y, jgetf90width9090cGDObject(this.f90gdObject), jgetf90height9090cGDObject(this.f90gdObject));
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90abilities # GDAbilityBar9090sget90EMPTY()) THEN
                    jm90paint9039090hOII9090cGDAbilityBar(this.f90abilities, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((this.f90buttonEffect # GDButtonEffect9090sget90EMPTY()) & jm90paint9039090hOII9090cGDButtonEffect(this.f90buttonEffect, l90graphics, l90x, l90y)) THEN
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90scrollView # GDScrollView9090sget90EMPTY()) THEN
                    jm90paint9039090hOII9090cGDScrollView(this.f90scrollView, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((this.f90styledText # GDRichText9090sget90NONE()) & jm90paint9049090hOOII9090cGDRichText(this.f90styledText, l90graphics, this.jself, l90x, l90y)) THEN
                    jm90paintXY9039090hOII9090cAnimation(this.f90primitiveDrawing, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF ((jr90alen(this.f90worldImage) > 0) OR (l90palette # GDRecolorizer9090sget90EMPTY())) THEN
                    l90image90j1 := jif90N1373994();
                    IF jr90exc # NIL THEN RETURN END;
                    IF this.f90pathFrame THEN
                        l90sx90j1 := Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(this.f90gdObject));
                        IF jr90exc # NIL THEN RETURN END;
                        l90sy90j1 := Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(this.f90gdObject));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90draw9069090hOIIIUU9090cGDWorldImage(l90image90j1, l90graphics, (l90x - jr90l2i(Math9090s90round9019090hD((this.f90pathOriginX * jr90d(l90sx90j1))))), (l90y - jr90l2i(Math9090s90round9019090hD((this.f90pathOriginY * jr90d(l90sy90j1))))), jm90Angle9009090h9090cGDObject(this.f90gdObject), Math9090s90round9019090hF((jr90d2f(jr90d(jgetf90width9090cGDObject(this.f90gdObject))) * l90sx90j1)), Math9090s90round9019090hF((jr90d2f(jr90d(jgetf90height9090cGDObject(this.f90gdObject))) * l90sy90j1)));
                        IF jr90exc # NIL THEN RETURN END;
                    ELSIF (jr90alen(this.f90panelMargins) > 0) THEN
                        jm90panel9079090hOIIIIAIZ9090cGDWorldImage(l90image90j1, l90graphics, l90x, l90y, jgetf90width9090cGDObject(this.f90gdObject), jgetf90height9090cGDObject(this.f90gdObject), this.f90panelMargins, this.f90panelTiled);
                        IF jr90exc # NIL THEN RETURN END;
                    ELSIF this.f90tiledImage THEN
                        jm90tile9089090hOIIIIIII9090cGDWorldImage(l90image90j1, l90graphics, l90x, l90y, jgetf90width9090cGDObject(this.f90gdObject), jgetf90height9090cGDObject(this.f90gdObject), jr90d2i(Math9090s90floor9019090hD(this.f90textureOffsetX)), jr90d2i(Math9090s90floor9019090hD(this.f90textureOffsetY)), jr90d2i(jgetf90opacity9090cGDObject(this.f90gdObject)));
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        l90rgb := jif90N137601();
                        IF jr90exc # NIL THEN RETURN END;
                        l90opacity := Math9090s90max9029090hII(0, Math9090s90min9029090hII(255, jr90d2i(jgetf90opacity9090cGDObject(this.f90gdObject))));
                        IF jr90exc # NIL THEN RETURN END;
                        IF ((((((((this.f90worldImage = jgetf90sharedFrame9090cGDObject(this.f90gdObject)) & (jr90alen(this.f90worldImage) > 0)) & (l90palette = GDRecolorizer9090sget90EMPTY())) & (l90rgb = 16777215)) & (l90opacity = 255)) & (jm90Angle9009090h9090cGDObject(this.f90gdObject) = 0)) & (jgetf90width9090cGDObject(this.f90gdObject) = jm90getWidth9009090h9090cImage(jm90getSource9009090h9090cGDWorldImage(l90image90j1)))) & (jgetf90height9090cGDObject(this.f90gdObject) = jm90getHeight9009090h9090cImage(jm90getSource9009090h9090cGDWorldImage(l90image90j1)))) THEN
                            jm90drawImage9049090hOIII9090cGraphics(l90graphics, jm90getSource9009090h9090cGDWorldImage(l90image90j1), l90x, l90y, jr90borI(Graphics9090sget90LEFT(), Graphics9090sget90TOP()));
                            IF jr90exc # NIL THEN RETURN END;
                        ELSE
                            jm90draw9079090hOIIIIII9090cGDWorldImage(l90image90j1, l90graphics, (l90x - jm90offsetX9019090hI9090cGDSkeletalSprite(this.f90skeleton, jgetf90width9090cGDObject(this.f90gdObject))), (l90y - jm90offsetY9019090hI9090cGDSkeletalSprite(this.f90skeleton, jgetf90height9090cGDObject(this.f90gdObject))), jm90Angle9009090h9090cGDObject(this.f90gdObject), jgetf90width9090cGDObject(this.f90gdObject), jgetf90height9090cGDObject(this.f90gdObject), jr90borI(jr90ishl(l90opacity, 24), l90rgb));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF (this.f90bitmapText = GDBitmapText9090sget90EMPTY()) THEN
                    IF this.f90centeredTextBox THEN
                        l90text := jcast90TextInterface(this.f90initIndexedAnimationInterfaceArrayP.a[0]);
                        IF jr90exc # NIL THEN RETURN END;
                        l90textX := (l90x + jr90idiv(((jgetf90width9090cGDObject(this.f90gdObject) - jm90getWidth9009090h9090cTextInterface(l90text))), 2));
                        IF jr90exc # NIL THEN RETURN END;
                        l90textY := (l90y - jr90idiv(jm90getFontHeight9009090h9090cTextInterface(l90text), 2));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90paintXY9039090hOII9090cIndexedAnimation(this.f90indexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(this.f90gdObject)], l90spriteGraphics, l90textX, l90textY);
                        IF jr90exc # NIL THEN RETURN END;
                    ELSIF (this.f90spriteRasterWidth > 0) THEN
                        l90width90j1 := jgetf90width9090cGDObject(this.f90gdObject);
                        IF jr90exc # NIL THEN RETURN END;
                        l90height90j1 := jgetf90height9090cGDObject(this.f90gdObject);
                        IF jr90exc # NIL THEN RETURN END;
                        l90left := jm90getClipX9009090h9090cGraphics(l90spriteGraphics);
                        IF jr90exc # NIL THEN RETURN END;
                        l90top := jm90getClipY9009090h9090cGraphics(l90spriteGraphics);
                        IF jr90exc # NIL THEN RETURN END;
                        l90clipWidth := jm90getClipWidth9009090h9090cGraphics(l90spriteGraphics);
                        IF jr90exc # NIL THEN RETURN END;
                        l90clipHeight := jm90getClipHeight9009090h9090cGraphics(l90spriteGraphics);
                        IF jr90exc # NIL THEN RETURN END;
                        l90saved := jm90clipViewport9059090hOIIII9090cGDCameraProjection(l90projection, l90spriteGraphics, l90x, l90y, l90width90j1, l90height90j1);
                        IF jr90exc # NIL THEN RETURN END;
                        jtbrk90N136674 := FALSE; jtcont90N136674 := FALSE; jres90N136674 := NIL;
                        jtry90N136674(); jres90N136674 := jr90takeExc();
                        IF jres90N136674 # NIL THEN
                            jexc90N136674 := jr90excObj(jres90N136674);
                            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                            jm90restoreViewport9069090hOIIIII9090cGDCameraProjection(l90projection, l90spriteGraphics, l90saved, l90left, l90top, l90clipWidth, l90clipHeight);
                            IF jr90exc # NIL THEN RETURN END;
                                jr90throw(jres90N136674);
                                IF jr90exc # NIL THEN RETURN END;
                            END;
                        END;
                            jm90restoreViewport9069090hOIIIII9090cGDCameraProjection(l90projection, l90spriteGraphics, l90saved, l90left, l90top, l90clipWidth, l90clipHeight);
                            IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        jm90paintXY9039090hOII9090cIndexedAnimation(this.f90indexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(this.f90gdObject)], l90spriteGraphics, l90x, l90y);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jm90paintXY9039090hOII9090cAnimation(this.f90primitiveDrawing, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF (jgetf90opacity9090cGDObject(this.f90gdObject) > jr90d2f(jr90d(0))) THEN
                    jm90paint9039090hOII9090cGDBitmapText(this.f90bitmapText, l90graphics, l90x, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N1340998;
  PROCEDURE jtry90N136674();
  BEGIN
                            l90transformed := jm90viewport9059090hOIIFF9090cGDCameraProjection(l90projection, l90spriteGraphics, l90x, l90y, (jr90d2f(l90width90j1) / jr90d2f(jr90d(jr90d2f(this.f90spriteRasterWidth)))), (jr90d2f(l90height90j1) / jr90d2f(jr90d(jr90d2f(this.f90spriteRasterHeight)))));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90paintXY9039090hOII9090cIndexedAnimation(this.f90indexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(this.f90gdObject)], l90spriteGraphics, jif90N1369951(), jif90N1369975());
                            IF jr90exc # NIL THEN RETURN END;
  END jtry90N136674;
BEGIN
        IF (~this.f90sceneLayerVisible) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90transition) # 0) THEN
            jm90paint9019090hO9090cGDFlashTransition(this.f90transition.a[0], l90graphics);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90lightMap # GDLightMap9090sget90NONE()) THEN
            jm90paint9019090hO9090cGDLightMap(this.f90lightMap, l90graphics);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90chatBubble # GDChatBubble9090sget90NONE()) THEN
            jm90paint9029090hOO9090cGDChatBubble(this.f90chatBubble, l90graphics, this.jself);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N132626 := FALSE; jtcont90N132626 := FALSE; jres90N132626 := NIL;
        jtry90N132626(); jres90N132626 := jr90takeExc();
        IF jres90N132626 # NIL THEN
            jexc90N132626 := jr90excObj(jres90N132626);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N132626) THEN
                l90e := jexc90N132626;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("paint"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N132626);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90paintContents9049090pOIIZ90rV;
(*jparams GDGameLayer__m_paintThreed_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameLayerDesc) m90paintThreed9019090pO90rV*(l90graphics: Object);
  VAR
    l90viewPosition90j1: Object;
    l90x: INTEGER;
    l90y: INTEGER;
    l90z: INTEGER;
    l90e: Object;
    jres90N140182: Object;
    jexc90N140182: Object;
    jtbrk90N140182: BOOLEAN;
    jtcont90N140182: BOOLEAN;
  PROCEDURE jtry90N140182();
  BEGIN
            l90viewPosition90j1 := GDGameLayer9090u90getViewPosition9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            l90x := (jm90getX9009090h9090cViewPositionBase(l90viewPosition90j1) - this.f90viewOriginX);
            IF jr90exc # NIL THEN RETURN END;
            l90y := (jm90getY9009090h9090cViewPositionBase(l90viewPosition90j1) - this.f90viewOriginY);
            IF jr90exc # NIL THEN RETURN END;
            l90z := jm90getZ9009090h9090cViewPositionBase(l90viewPosition90j1);
            IF jr90exc # NIL THEN RETURN END;
            jm90paintThreedXYZ9049090hOIII9090cIndexedAnimation(this.f90indexedAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(this.f90gdObject)], l90graphics, l90x, l90y, l90z);
            IF jr90exc # NIL THEN RETURN END;
            jm90paintThreedXYZ9049090hOIII9090cAnimation(this.f90primitiveDrawing, l90graphics, l90x, l90y, l90z);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N140182;
BEGIN
        IF (~this.f90sceneLayerVisible) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N140182 := FALSE; jtcont90N140182 := FALSE; jres90N140182 := NIL;
        jtry90N140182(); jres90N140182 := jr90takeExc();
        IF jres90N140182 # NIL THEN
            jexc90N140182 := jr90excObj(jres90N140182);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N140182) THEN
                l90e := jexc90N140182;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("paintThreed"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N140182);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90paintThreed9019090pO90rV;
(*jparams GDGameLayer__m_paintPoints_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameLayerDesc) m90paintPoints9019090pO90rV*(l90graphics: Object);
BEGIN
END m90paintPoints9019090pO90rV;
(*jparams GDGameLayer__m_paintAngle_2__pIO_rV _,Graphics*)
PROCEDURE (VAR this: GDGameLayerDesc) m90paintAngle9029090pIO90rV*(l90angle90j3: INTEGER; l90graphics: Object);
  VAR
    l90adjustedAngle90j1: INTEGER;
BEGIN
        l90adjustedAngle90j1 := l90angle90j3;
END m90paintAngle9029090pIO90rV;
(*jparams GDGameLayer__m_paintDebug_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameLayerDesc) m90paintDebug9019090pO90rV*(l90graphics: Object);
BEGIN
        IF (~this.f90sceneLayerVisible) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayer9090super90paintDebug9019090hO(this.jself, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9029090hOO9090cCollidableBaseBehavior(GDGameLayer9090u90getCollidableInferface9009090h(this.jself), this.jself, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
END m90paintDebug9019090pO90rV;
(*jparams GDGameLayer__m_setBasicColor_1__pO_rV BasicColor*)
PROCEDURE (VAR this: GDGameLayerDesc) m90setBasicColor9019090pO90rV*(l90basicColor: Object);
BEGIN
        jm90setBasicColorP9019090hO9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[0], l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
END m90setBasicColor9019090pO90rV;
(*jparams GDGameLayer__m_setBackgroundBasicColor_1__pO_rV BasicColor*)
PROCEDURE (VAR this: GDGameLayerDesc) m90setBackgroundBasicColor9019090pO90rV*(l90basicColor: Object);
BEGIN
        jm90setBackgroundBasicColorP9019090hO9090cIndexedAnimation(this.f90initIndexedAnimationInterfaceArrayP.a[0], l90basicColor);
        IF jr90exc # NIL THEN RETURN END;
END m90setBackgroundBasicColor9019090pO90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90setText9019090pI90rV*(l90value90j2: INTEGER);
BEGIN
        GDGameLayer9090u90setText9019090hT(this.jself, Integer9090s90toString9019090hI(l90value90j2));
        IF jr90exc # NIL THEN RETURN END;
END m90setText9019090pI90rV;
(*jparams GDGameLayer__m_setText_1__pT_rV String*)
PROCEDURE (VAR this: GDGameLayerDesc) m90setText9019090pT90rV*(l90text90j1: Object);
  VAR
    l90textInterface: Object;
BEGIN
        l90textInterface := (jcast90TextInterface(this.f90initIndexedAnimationInterfaceArrayP.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90text90j1 = NIL) THEN
            jm90setTextWithOnMeasure9029090hTO9090cTextInterface(l90textInterface, jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil), this.f90textChangeListener);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90setTextWithOnMeasure9029090hTO9090cTextInterface(l90textInterface, l90text90j1, this.f90textChangeListener);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setText9019090pT90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90onMeasure9009090p90rV*();
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90onMeasure9009090p90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90Text9009090p90rT*(): Object;
  VAR
    l90textInterface: Object;
BEGIN
        IF this.f90textEntryActive THEN
            RETURN this.f90textEntryValue;
        END;
        l90textInterface := (jcast90TextInterface(this.f90initIndexedAnimationInterfaceArrayP.a[0]));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90getText9009090h9090cTextInterface(l90textInterface);
    RETURN NIL;
END m90Text9009090p90rT;
PROCEDURE (VAR this: GDGameLayerDesc) m90getDimensionalBehavior9009090p90rO*(): Object;
BEGIN
        RETURN this.f90dimensionalBehavior;
    RETURN NIL;
END m90getDimensionalBehavior9009090p90rO;
PROCEDURE (VAR this: GDGameLayerDesc) m90setValue9019090pI90rV*(l90value90j2: INTEGER);
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90setValue9019090pI90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90Value9009090p90rI*(): INTEGER;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90Value9009090p90rI;
(*jparams GDGameLayer__m_toStringAppend_1__pO_rV StringMaker*)
PROCEDURE (VAR this: GDGameLayerDesc) m90toStringAppend9019090pO90rV*(l90stringBuffer: Object);
BEGIN
        GDGameLayer9090super90toStringAppend9019090hO(this.jself, l90stringBuffer);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90dimensionalBehavior # NIL) THEN
            jm90toString9029090hOO9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(this.f90dimensionalBehavior), this.f90gdObject, l90stringBuffer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90append9019090hT9090cStringMaker(l90stringBuffer, jm90toString9009090h9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
END m90toStringAppend9019090pO90rV;
PROCEDURE (VAR this: GDGameLayerDesc) m90toString9009090p90rT*(): Object;
  VAR
    l90stringBuffer: Object;
BEGIN
        l90stringBuffer := StringMaker9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        GDGameLayer9090u90toStringAppend9019090hO(this.jself, l90stringBuffer);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(l90stringBuffer);
    RETURN NIL;
END m90toString9009090p90rT;

(*jclass MoveProcessor extends Processor*)
(*jouter MoveProcessor GDGameLayer inner*)
TYPE
  MoveProcessor* = POINTER TO MoveProcessorDesc;
  MoveProcessorDesc* = RECORD (ProcessorDesc)
    f90jouter90MoveProcessor*: Object;
    f90gameLayer*: Object;
  END;
VAR
  MoveProcessor9090sinit: BOOLEAN;
PROCEDURE MoveProcessor9090clinit*();
BEGIN
    IF MoveProcessor9090sinit THEN RETURN END;
    MoveProcessor9090sinit := TRUE;
    Processor9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END MoveProcessor9090clinit;
PROCEDURE MoveProcessor9090initFields*(this: MoveProcessor);
BEGIN
END MoveProcessor9090initFields;
PROCEDURE MoveProcessor9090init9029090pOO*(this: MoveProcessor; l90jouter: Object; l90gameLayer: Object);
BEGIN
    this.f90jouter90MoveProcessor := l90jouter;
    Processor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    MoveProcessor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90gameLayer := l90gameLayer;
END MoveProcessor9090init9029090pOO;
PROCEDURE MoveProcessor9090new9029090pOO*(l90jouter: Object; l90gameLayer: Object): Object;
  VAR this: MoveProcessor;
BEGIN
    MoveProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    MoveProcessor9090init9029090pOO(this, l90jouter, l90gameLayer);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END MoveProcessor9090new9029090pOO;
PROCEDURE (VAR this: MoveProcessorDesc) m90processt9019090pJ90rV*(l90timeDelta: LONGINT);
BEGIN
            jm90move9009090h9090cGDGameLayer(this.f90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
END m90processt9019090pJ90rV;

(*jclass MoveAndUpdateProcessor extends Processor*)
(*jouter MoveAndUpdateProcessor GDGameLayer inner*)
TYPE
  MoveAndUpdateProcessor* = POINTER TO MoveAndUpdateProcessorDesc;
  MoveAndUpdateProcessorDesc* = RECORD (ProcessorDesc)
    f90jouter90MoveAndUpdateProcessor*: Object;
    f90gameLayer*: Object;
  END;
VAR
  MoveAndUpdateProcessor9090sinit: BOOLEAN;
PROCEDURE MoveAndUpdateProcessor9090clinit*();
BEGIN
    IF MoveAndUpdateProcessor9090sinit THEN RETURN END;
    MoveAndUpdateProcessor9090sinit := TRUE;
    Processor9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END MoveAndUpdateProcessor9090clinit;
PROCEDURE MoveAndUpdateProcessor9090initFields*(this: MoveAndUpdateProcessor);
BEGIN
END MoveAndUpdateProcessor9090initFields;
PROCEDURE MoveAndUpdateProcessor9090init9029090pOO*(this: MoveAndUpdateProcessor; l90jouter: Object; l90gameLayer: Object);
BEGIN
    this.f90jouter90MoveAndUpdateProcessor := l90jouter;
    Processor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    MoveAndUpdateProcessor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90gameLayer := l90gameLayer;
END MoveAndUpdateProcessor9090init9029090pOO;
PROCEDURE MoveAndUpdateProcessor9090new9029090pOO*(l90jouter: Object; l90gameLayer: Object): Object;
  VAR this: MoveAndUpdateProcessor;
BEGIN
    MoveAndUpdateProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    MoveAndUpdateProcessor9090init9029090pOO(this, l90jouter, l90gameLayer);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END MoveAndUpdateProcessor9090new9029090pOO;
PROCEDURE (VAR this: MoveAndUpdateProcessorDesc) m90processt9019090pJ90rV*(l90timeDelta: LONGINT);
BEGIN
            jm90move9009090h9090cGDGameLayer(this.f90gameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hJ9090cGDGameLayer(this.f90gameLayer, l90timeDelta);
            IF jr90exc # NIL THEN RETURN END;
END m90processt9019090pJ90rV;

(*jclass GDTextChangeListener extends TextChangeListener*)
(*jouter GDTextChangeListener GDGameLayer inner*)
TYPE
  GDTextChangeListener* = POINTER TO GDTextChangeListenerDesc;
  GDTextChangeListenerDesc* = RECORD (TextChangeListenerDesc)
    f90jouter90GDTextChangeListener*: Object;
    f90gameLayer*: Object;
  END;
VAR
  GDTextChangeListener9090sinit: BOOLEAN;
PROCEDURE GDTextChangeListener9090clinit*();
BEGIN
    IF GDTextChangeListener9090sinit THEN RETURN END;
    GDTextChangeListener9090sinit := TRUE;
    TextChangeListener9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTextChangeListener9090clinit;
PROCEDURE GDTextChangeListener9090initFields*(this: GDTextChangeListener);
BEGIN
END GDTextChangeListener9090initFields;
PROCEDURE GDTextChangeListener9090init9029090pOO*(this: GDTextChangeListener; l90jouter: Object; l90gameLayer: Object);
BEGIN
    this.f90jouter90GDTextChangeListener := l90jouter;
    TextChangeListener9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTextChangeListener9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90gameLayer := l90gameLayer;
END GDTextChangeListener9090init9029090pOO;
PROCEDURE GDTextChangeListener9090new9029090pOO*(l90jouter: Object; l90gameLayer: Object): Object;
  VAR this: GDTextChangeListener;
BEGIN
    GDTextChangeListener9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTextChangeListener9090init9029090pOO(this, l90jouter, l90gameLayer);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTextChangeListener9090new9029090pOO;
PROCEDURE (VAR this: GDTextChangeListenerDesc) m90onMeasure9009090p90rV*();
BEGIN
            IF (~jgetf90centeredTextBox9090cGDGameLayer(this.f90gameLayer)) THEN
                jm90onMeasure9009090h9090cGDGameLayer(this.f90gameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90onMeasure9009090p90rV;

