(* Generated Code Do Not Modify *)

(*jclass GDGameDesktopMIDlet extends GDGameMIDlet implements MidletJOGLInterface*)
TYPE
  GDGameDesktopMIDlet* = POINTER TO GDGameDesktopMIDletDesc;
  GDGameDesktopMIDletDesc* = RECORD (GDGameMIDletDesc)
    f90DEVICE90ID*: INTEGER;
    f90motionRecognizer*: Object;
    f90dragged*: BOOLEAN;
  END;
VAR
  GDGameDesktopMIDlet9090sinit: BOOLEAN;
PROCEDURE GDGameDesktopMIDlet9090clinit*();
BEGIN
    IF GDGameDesktopMIDlet9090sinit THEN RETURN END;
    GDGameDesktopMIDlet9090sinit := TRUE;
    GDGameMIDlet9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameDesktopMIDlet9090clinit;
PROCEDURE GDGameDesktopMIDlet9090initFields*(this: GDGameDesktopMIDlet);
BEGIN
    this.f90DEVICE90ID := 0;
    this.f90motionRecognizer := AllMotionRecognizer9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dragged := FALSE;
END GDGameDesktopMIDlet9090initFields;
PROCEDURE GDGameDesktopMIDlet9090init9009090p*(this: GDGameDesktopMIDlet);
  VAR
    l90motionGesturesHandler: Object;
BEGIN
        GDGameMIDlet9090init9019090hO(this, GDGameClientInformationInterfaceFactory9090s90getFactoryInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDGameDesktopMIDlet9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        GDGameSoftwareInfo9090s90setTempClientInformation9019090hU(jm90getInstance9009090h9090cClientInformationFactory(GDGameClientInformationInterfaceFactory9090s90getFactoryInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90motionGesturesHandler := jm90getMotionGesturesHandler9009090h(jm90getMotionGestureRecognizer9009090h9090cAllMotionRecognizer(this.f90motionRecognizer));
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerInterface9019090hO9090cBasicMotionGesturesHandler(l90motionGesturesHandler, GameMotionGestureListener9090new9019090hU(MotionGestureReceiveInterfaceFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerInterface9019090hO9090cBasicMotionGesturesHandler(l90motionGesturesHandler, GDGameMotionGestureListener9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
        DefaultGameInitializationListener9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
END GDGameDesktopMIDlet9090init9009090p;
PROCEDURE GDGameDesktopMIDlet9090new9009090p*(): Object;
  VAR this: GDGameDesktopMIDlet;
BEGIN
    GDGameDesktopMIDlet9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameDesktopMIDlet9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameDesktopMIDlet9090new9009090p;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90init9009090p90rV*();
  VAR
    l90logUtil: Object;
    l90features: Object;
    l90gameFeatureFactory: Object;
    l90inputFeatureFactory: Object;
    l90graphicsFeatureFactory: Object;
    l90sensorFeatureFactory: Object;
    l90gameConfigurationCentral: Object;
    l90smallIntegerSingletonFactory: Object;
    l90e: Object;
    jres90N67065: Object;
    jexc90N67065: Object;
    jtbrk90N67065: BOOLEAN;
    jtcont90N67065: BOOLEAN;
  PROCEDURE jtry90N67065();
  BEGIN
            l90logUtil := LogUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hUOU9090cLogUtil(l90logUtil, jgetf90START(this.f90commonStrings), this.jself, jgetf90INIT(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90setClassLoader9019090hU9090cResourceUtil(ResourceUtil9090s90getInstance9009090h(), jm90getClassLoader9009090h(jr90classOf(this.jself)));
            IF jr90exc # NIL THEN RETURN END;
            l90features := Features9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90gameFeatureFactory := GameFeatureFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90inputFeatureFactory := InputFeatureFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90graphicsFeatureFactory := GraphicsFeatureFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90sensorFeatureFactory := SensorFeatureFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90removeDefault9019090hU9090cFeatures(l90features, jgetf90ORIENTATION90SENSORS9090cSensorFeatureFactory(l90sensorFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90NO90ORIENTATION9090cSensorFeatureFactory(l90sensorFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(l90graphicsFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90SPRITE90FULL90GRAPHICS9090cGraphicsFeatureFactory(l90graphicsFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90HEALTH90BARS9090cGameFeatureFactory(l90gameFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90DAMAGE90FLOATERS9090cGameFeatureFactory(l90gameFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90DROPPED90ITEMS9090cGameFeatureFactory(l90gameFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90SOUND9090cGameFeatureFactory(l90gameFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90MULTI90KEY90PRESS9090cInputFeatureFactory(l90inputFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            jm90addDefault9019090hU9090cFeatures(l90features, jgetf90REMOVE90DUPLICATE90KEY90PRESSES9090cInputFeatureFactory(l90inputFeatureFactory));
            IF jr90exc # NIL THEN RETURN END;
            l90gameConfigurationCentral := GameConfigurationCentral9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefaultValue9019090hU(jgetf90VIBRATION9090cGameConfigurationCentral(l90gameConfigurationCentral), jm90getAt9019090hI9090cSmallIntegerSingletonFactory(l90smallIntegerSingletonFactory, 0));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefault9009090h(jgetf90VIBRATION9090cGameConfigurationCentral(l90gameConfigurationCentral));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefaultValue9019090hU(jgetf90SPEED90CHALLENGE90LEVEL9090cGameConfigurationCentral(l90gameConfigurationCentral), jm90getAt9019090hI9090cSmallIntegerSingletonFactory(l90smallIntegerSingletonFactory, 4));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefault9009090h(jgetf90SPEED90CHALLENGE90LEVEL9090cGameConfigurationCentral(l90gameConfigurationCentral));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefaultValue9019090hU(jgetf90SPEED9090cGameConfigurationCentral(l90gameConfigurationCentral), jm90getAt9019090hI9090cSmallIntegerSingletonFactory(l90smallIntegerSingletonFactory, 9));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefault9009090h(jgetf90SPEED9090cGameConfigurationCentral(l90gameConfigurationCentral));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefaultValue9019090hU(jgetf90PLAYER90INPUT90WAIT9090cGameConfigurationCentral(l90gameConfigurationCentral), jm90getAt9019090hI9090cSmallIntegerSingletonFactory(l90smallIntegerSingletonFactory, 0));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefault9009090h(jgetf90PLAYER90INPUT90WAIT9090cGameConfigurationCentral(l90gameConfigurationCentral));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefaultValue9019090hU(jgetf90SCALE9090cGameConfigurationCentral(l90gameConfigurationCentral), jm90getAt9019090hI9090cSmallIntegerSingletonFactory(l90smallIntegerSingletonFactory, 3));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDefault9009090h(jgetf90SCALE9090cGameConfigurationCentral(l90gameConfigurationCentral));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N67065;
BEGIN
        jtbrk90N67065 := FALSE; jtcont90N67065 := FALSE; jres90N67065 := NIL;
        jtry90N67065(); jres90N67065 := jr90takeExc();
        IF jres90N67065 # NIL THEN
            jexc90N67065 := jr90excObj(jres90N67065);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N67065) THEN
                l90e := jexc90N67065;
            jm90put9049090hUOUU(this.f90logUtil, jgetf90EXCEPTION(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N67065);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9009090p90rV;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90stopAll9009090p90rV*();
  VAR
    l90e: Object;
    jres90N68544: Object;
    jexc90N68544: Object;
    jtbrk90N68544: BOOLEAN;
    jtcont90N68544: BOOLEAN;
  PROCEDURE jtry90N68544();
  BEGIN
            jm90stopAll9009090h9090cSounds(Sounds9090new9019090hU(EarlySoundsFactory9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            jm90stopAll9009090h9090cSounds(Sounds9090new9019090hO(GDGameSoundsFactory9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N68544;
BEGIN
        jtbrk90N68544 := FALSE; jtcont90N68544 := FALSE; jres90N68544 := NIL;
        jtry90N68544(); jres90N68544 := jr90takeExc();
        IF jres90N68544 # NIL THEN
            jexc90N68544 := jr90excObj(jres90N68544);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N68544) THEN
                l90e := jexc90N68544;
            jm90put9049090hUOTU(this.f90logUtil, jgetf90EXCEPTION(this.f90commonStrings), this.jself, jr90str("stopAll"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N68544);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90stopAll9009090p90rV;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90mouseClicked9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90button: INTEGER);
BEGIN
END m90mouseClicked9039090pIII90rV;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90mousePressed9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90button: INTEGER);
  VAR
    l90e: Object;
    jres90N68867: Object;
    jexc90N68867: Object;
    jtbrk90N68867: BOOLEAN;
    jtcont90N68867: BOOLEAN;
  PROCEDURE jtry90N68867();
  BEGIN
            jm90processStartMotionEvent9049090hIIII9090cAllMotionRecognizer(this.f90motionRecognizer, l90x, l90y, this.f90DEVICE90ID, l90button);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N68867;
BEGIN
        jtbrk90N68867 := FALSE; jtcont90N68867 := FALSE; jres90N68867 := NIL;
        jtry90N68867(); jres90N68867 := jr90takeExc();
        IF jres90N68867 # NIL THEN
            jexc90N68867 := jr90excObj(jres90N68867);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N68867) THEN
                l90e := jexc90N68867;
            jm90put9049090hUOTU(this.f90logUtil, jgetf90EXCEPTION(this.f90commonStrings), this.jself, jr90str("mousePressed"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N68867);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90mousePressed9039090pIII90rV;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90mouseReleased9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90button: INTEGER);
  VAR
    l90e: Object;
    jres90N699137: Object;
    jexc90N699137: Object;
    jtbrk90N699137: BOOLEAN;
    jtcont90N699137: BOOLEAN;
  PROCEDURE jtry90N699137();
  BEGIN
            this.f90dragged := FALSE;
            jm90processEndMotionEvent9049090hIIII9090cAllMotionRecognizer(this.f90motionRecognizer, l90x, l90y, this.f90DEVICE90ID, l90button);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N699137;
BEGIN
        jtbrk90N699137 := FALSE; jtcont90N699137 := FALSE; jres90N699137 := NIL;
        jtry90N699137(); jres90N699137 := jr90takeExc();
        IF jres90N699137 # NIL THEN
            jexc90N699137 := jr90excObj(jres90N699137);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N699137) THEN
                l90e := jexc90N699137;
            jm90put9049090hUOTU(this.f90logUtil, jgetf90EXCEPTION(this.f90commonStrings), this.jself, jr90str("mouseReleased"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N699137);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90mouseReleased9039090pIII90rV;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90mouseMoved9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90button: INTEGER);
  VAR
    l90e: Object;
    jres90N699455: Object;
    jexc90N699455: Object;
    jtbrk90N699455: BOOLEAN;
    jtcont90N699455: BOOLEAN;
  PROCEDURE jtry90N699455();
  BEGIN
            IF this.f90dragged THEN
                jm90processDraggedMotionEvent9049090hIIII9090cAllMotionRecognizer(this.f90motionRecognizer, l90x, l90y, this.f90DEVICE90ID, l90button);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90processMovedMotionEvent9049090hIIII9090cAllMotionRecognizer(this.f90motionRecognizer, l90x, l90y, this.f90DEVICE90ID, l90button);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N699455;
BEGIN
        jtbrk90N699455 := FALSE; jtcont90N699455 := FALSE; jres90N699455 := NIL;
        jtry90N699455(); jres90N699455 := jr90takeExc();
        IF jres90N699455 # NIL THEN
            jexc90N699455 := jr90excObj(jres90N699455);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N699455) THEN
                l90e := jexc90N699455;
            jm90put9049090hUOTU(this.f90logUtil, jgetf90EXCEPTION(this.f90commonStrings), this.jself, jr90str("mouseMoved"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N699455);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90mouseMoved9039090pIII90rV;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90mouseDragged9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90button: INTEGER);
  VAR
    l90e: Object;
    jres90N699845: Object;
    jexc90N699845: Object;
    jtbrk90N699845: BOOLEAN;
    jtcont90N699845: BOOLEAN;
  PROCEDURE jtry90N699845();
  BEGIN
            this.f90dragged := TRUE;
            jm90processDraggedMotionEvent9049090hIIII9090cAllMotionRecognizer(this.f90motionRecognizer, l90x, l90y, this.f90DEVICE90ID, l90button);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N699845;
BEGIN
        jtbrk90N699845 := FALSE; jtcont90N699845 := FALSE; jres90N699845 := NIL;
        jtry90N699845(); jres90N699845 := jr90takeExc();
        IF jres90N699845 # NIL THEN
            jexc90N699845 := jr90excObj(jres90N699845);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N699845) THEN
                l90e := jexc90N699845;
            jm90put9049090hUOTU(this.f90logUtil, jgetf90EXCEPTION(this.f90commonStrings), this.jself, jr90str("mouseDragged"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N699845);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90mouseDragged9039090pIII90rV;
PROCEDURE (VAR this: GDGameDesktopMIDletDesc) m90mouseWheelMoved9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90button: INTEGER);
  VAR
    l90e: Object;
    jres90N701399: Object;
    jexc90N701399: Object;
    jtbrk90N701399: BOOLEAN;
    jtcont90N701399: BOOLEAN;
  PROCEDURE jtry90N701399();
  BEGIN
            jm90processScrolledMotionEvent9049090hIIII9090cAllMotionRecognizer(this.f90motionRecognizer, l90x, l90y, this.f90DEVICE90ID, l90button);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N701399;
BEGIN
        jtbrk90N701399 := FALSE; jtcont90N701399 := FALSE; jres90N701399 := NIL;
        jtry90N701399(); jres90N701399 := jr90takeExc();
        IF jres90N701399 # NIL THEN
            jexc90N701399 := jr90excObj(jres90N701399);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N701399) THEN
                l90e := jexc90N701399;
            jm90put9049090hUOTU(this.f90logUtil, jgetf90EXCEPTION(this.f90commonStrings), this.jself, jr90str("mouseWheelMoved"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N701399);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90mouseWheelMoved9039090pIII90rV;

