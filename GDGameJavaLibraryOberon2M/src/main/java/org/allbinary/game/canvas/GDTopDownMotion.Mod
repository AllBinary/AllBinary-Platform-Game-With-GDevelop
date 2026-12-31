(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDTopDownMotion extends Object*)
TYPE
  GDTopDownMotion* = POINTER TO GDTopDownMotionDesc;
  GDTopDownMotionDesc* = RECORD (ObjectDesc)
    f90motions*: Object;
    f90bounds*: Object;
  END;
VAR
  GDTopDownMotion9090sinit: BOOLEAN;
PROCEDURE GDTopDownMotion9090clinit*();
BEGIN
    IF GDTopDownMotion9090sinit THEN RETURN END;
    GDTopDownMotion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTopDownMotion9090clinit;
PROCEDURE GDTopDownMotion9090initFields*(this: GDTopDownMotion);
BEGIN
    this.f90motions := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90bounds := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDTopDownMotion9090initFields;
PROCEDURE GDTopDownMotion9090init9009090p*(this: GDTopDownMotion);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTopDownMotion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDTopDownMotion9090init9009090p;
PROCEDURE GDTopDownMotion9090new9009090p*(): Object;
  VAR this: GDTopDownMotion;
BEGIN
    GDTopDownMotion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTopDownMotion9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTopDownMotion9090new9009090p;
PROCEDURE (VAR this: GDTopDownMotionDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cWeakHashMap(this.f90motions);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90bounds);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
(*jparams GDTopDownMotion__m_grid_4__pOIII_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90grid9049090pOIII90rV*(l90layer: Object; l90cellSize: INTEGER; l90offsetX: INTEGER; l90offsetY: INTEGER);
  VAR
    l90motion: Object;
BEGIN
        l90motion := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90cellSize9090cGDTopDownMotion90Motion(l90motion), l90cellSize);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90offsetX9090cGDTopDownMotion90Motion(l90motion), l90offsetX);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90offsetY9090cGDTopDownMotion90Motion(l90motion), l90offsetY);
        IF jr90exc # NIL THEN RETURN END;
END m90grid9049090pOIII90rV;
(*jparams GDTopDownMotion__m_usesGrid_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90usesGrid9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, l90layer) & (jgetf90cellSize9090cGDTopDownMotion90Motion(jm90get9019090hO9090cWeakHashMap(this.f90motions, l90layer)) > 0));
    RETURN FALSE;
END m90usesGrid9019090pO90rZ;
(*jparams GDTopDownMotion__m_velocity_2__pOZ_rD GDGameLayer,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90velocity9029090pOZ90rD*(l90layer: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90motion: Object;
  PROCEDURE jif90N990838(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90vx9090cGDTopDownMotion90Motion(l90motion) ELSE RETURN jgetf90vy9090cGDTopDownMotion90Motion(l90motion) END;
  END jif90N990838;
BEGIN
        l90motion := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N990838();
    RETURN 0.0D0;
END m90velocity9029090pOZ90rD;
(*jparams GDTopDownMotion__m_angle_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90angle9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jgetf90movementAngle9090cGDTopDownMotion90Motion(GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer));
    RETURN 0.0D0;
END m90angle9019090pO90rD;
PROCEDURE GDTopDownMotion9090s90stoppingCell9059090pIDDII*(l90position: INTEGER; l90speed: LONGREAL; l90deceleration: LONGREAL; l90cellSize: INTEGER; l90offset: INTEGER): INTEGER;
  VAR
    l90distance: LONGREAL;
    l90index: LONGREAL;
  PROCEDURE ^ jif90N991047(): LONGREAL;
  PROCEDURE ^ jif90N991264(): LONGREAL;
  PROCEDURE jif90N991047(): LONGREAL;
  BEGIN
    IF (l90deceleration > jr90d(0.0D0)) THEN RETURN ((l90speed * Math9090s90abs9019090hD(l90speed)) / ((jr90d(2.0D0) * l90deceleration))) ELSE RETURN 0 END;
  END jif90N991047;
  PROCEDURE jif90N991264(): LONGREAL;
  BEGIN
    IF (l90speed < jr90d(0.0D0)) THEN RETURN Math9090s90floor9019090hD(l90index) ELSE RETURN Math9090s90ceil9019090hD(l90index) END;
  END jif90N991264;
BEGIN
    GDTopDownMotion9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        l90distance := jif90N991047();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90index := (((jr90d(jr90d((l90position - l90offset))) + l90distance)) / jr90d(jr90d(l90cellSize)));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (l90offset + (l90cellSize * jr90d2i((jif90N991264()))));
    RETURN 0;
END GDTopDownMotion9090s90stoppingCell9059090pIDDII;
PROCEDURE GDTopDownMotion9090s90arrivalVelocity9049090pIDDD*(l90distance90j1: INTEGER; l90limit: LONGREAL; l90deceleration: LONGREAL; l90dt: LONGREAL): LONGREAL;
  VAR
    l90speed: LONGREAL;
  PROCEDURE jif90N991535(): LONGREAL;
  BEGIN
    IF (l90deceleration > jr90d(0.0D0)) THEN RETURN Math9090s90min9029090hDD(l90limit, Math9090s90sqrt9019090hD(((jr90d(2.0D0) * l90deceleration) * jr90d(Math9090s90abs9019090hI(l90distance90j1))))) ELSE RETURN l90limit END;
  END jif90N991535;
BEGIN
    GDTopDownMotion9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90dt <= jr90d(0.0D0)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90speed := jif90N991535();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90copySign9029090hDI(Math9090s90min9029090hDD(l90speed, (jr90d(Math9090s90abs9019090hI(l90distance90j1)) / l90dt)), l90distance90j1);
    RETURN 0.0D0;
END GDTopDownMotion9090s90arrivalVelocity9049090pIDDD;
(*jparams GDTopDownMotion__m_animateDirection_4__pOTID_rV GDGameLayer,String,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90animateDirection9049090pOTID90rV*(l90layer: Object; l90prefix: Object; l90directions: INTEGER; l90offset90j1: LONGREAL);
  VAR
    l90body: Object;
    l90degrees: LONGREAL;
    l90heading: INTEGER;
    l90animation: Object;
BEGIN
        l90body := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90directions < 1) OR (~GDTopDownMotion9090u90moving9019090hO(this.jself, l90layer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90degrees := (Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(jgetf90vy9090cGDTopDownMotion90Motion(l90body), jgetf90vx9090cGDTopDownMotion90Motion(l90body))) - l90offset90j1);
        IF jr90exc # NIL THEN RETURN END;
        l90heading := Math9090s90floorMod9029090hII(jr90l2i(Math9090s90round9019090hD(((l90degrees * jr90d(jr90d(l90directions))) / 360.0D0))), l90directions);
        IF jr90exc # NIL THEN RETURN END;
        l90animation := jm90getAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90concat(l90prefix, jr90strI(l90heading)));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90animation) THEN
            jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90animateDirection9049090pOTID90rV;
(*jparams GDTopDownMotion__m_active_3__pOOT_rZ GDGameLayer,GDInstructionState,String*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90active9039090pOOT90rZ*(l90layer: Object; l90state: Object; l90behavior: Object): BOOLEAN;
  VAR
    l90body: Object;
BEGIN
        IF jm90enabled9029090hOT9090cGDInstructionState(l90state, l90layer, l90behavior) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90body := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90controls9090cGDTopDownMotion90Motion(l90body), 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90vx9090cGDTopDownMotion90Motion(l90body), 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90vy9090cGDTopDownMotion90Motion(l90body), 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90remainderX9090cGDTopDownMotion90Motion(l90body), 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90remainderY9090cGDTopDownMotion90Motion(l90body), 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90brakingX9090cGDTopDownMotion90Motion(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90brakingY9090cGDTopDownMotion90Motion(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90clear9009090h9090cArrayList(jgetf90barriers9090cGDTopDownMotion90Motion(l90body));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90active9039090pOOT90rZ;
(*jparams GDTopDownMotion__m_usePixelIsometry_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90usePixelIsometry9019090pO90rV*(l90layer: Object);
BEGIN
        jr90setget(jgetf90pixelIsometric9090cGDTopDownMotion90Motion(GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer)), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90usePixelIsometry9019090pO90rV;
PROCEDURE (VAR this: GDTopDownMotionDesc) m90needsBounds9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN jm90isEmpty9009090h9090cHashMap(this.f90bounds);
    RETURN FALSE;
END m90needsBounds9009090p90rZ;
(*jparams GDTopDownMotion__m_registerBounds_5__pTIDDAD2_rV String,_,_,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90registerBounds9059090pTIDDAD290rV*(l90name: Object; l90animation90j1: INTEGER; l90originX: LONGREAL; l90originY: LONGREAL; l90polygons: JObjArray);
  VAR
    l90rectangles: Object;
    l90left: LONGREAL;
    l90right: LONGREAL;
    l90top: LONGREAL;
    l90bottom: LONGREAL;
    l90i: INTEGER;
    l90points: JDoubleArray;
    jfi90N993157: INTEGER;
    jfit90N993157: JObjArray;
BEGIN
        l90rectangles := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jfit90N993157 := l90polygons;
        jfi90N993157 := 0;
        LOOP
            IF jfi90N993157 >= jfit90N993157.jlen THEN EXIT END;
            LOOP
                l90points := jr90toDoubleArray(jfit90N993157.a[jfi90N993157]); jfi90N993157 := jfi90N993157 + 1;
                IF jr90exc # NIL THEN RETURN END;
            IF (jr90alen(l90points) < 6) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90left := l90points.a[0];
            l90right := l90left;
            l90top := l90points.a[1];
            l90bottom := l90top;
            l90i := 2;
            WHILE (l90i < jr90alen(l90points)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90left := Math9090s90min9029090hDD(l90left, l90points.a[l90i]);
                IF jr90exc # NIL THEN RETURN END;
                l90right := Math9090s90max9029090hDD(l90right, l90points.a[l90i]);
                IF jr90exc # NIL THEN RETURN END;
                l90top := Math9090s90min9029090hDD(l90top, l90points.a[(l90i + 1)]);
                IF jr90exc # NIL THEN RETURN END;
                l90bottom := Math9090s90max9029090hDD(l90bottom, l90points.a[(l90i + 1)]);
                IF jr90exc # NIL THEN RETURN END;
                l90i := (l90i + 2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90right > l90left) & (l90bottom > l90top)) THEN
                jm90add9019090hAI9090cArrayList(l90rectangles, jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(4), 0, jr90d2i(Math9090s90floor9019090hD((l90left - l90originX)))), 1, jr90d2i(Math9090s90floor9019090hD((l90top - l90originY)))), 2, jr90d2i(Math9090s90ceil9019090hD((l90right - l90originX)))), 3, jr90d2i(Math9090s90ceil9019090hD((l90bottom - l90originY)))));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
        jm90put9029090hTAO9090cHashMap(this.f90bounds, jr90concat(jr90concat(l90name, jr90str("/")), jr90strI(l90animation90j1)), jm90toArray9019090hAI29090cArrayList(l90rectangles, jr90newObjArray(0)));
        IF jr90exc # NIL THEN RETURN END;
END m90registerBounds9059090pTIDDAD290rV;
(*jparams GDTopDownMotion__m_motion_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90motion9019090pO90rO*(l90layer: Object): Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, l90layer)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90motions, l90layer, GDTopDownMotion90Motion9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cWeakHashMap(this.f90motions, l90layer);
    RETURN NIL;
END m90motion9019090pO90rO;
(*jparams GDTopDownMotion__m_movingAround_3__pODD_rZ GDGameLayer,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90movingAround9039090pODD90rZ*(l90layer: Object; l90center: LONGREAL; l90tolerance: LONGREAL): BOOLEAN;
  VAR
    l90body: Object;
    l90delta: LONGREAL;
BEGIN
        IF (~GDTopDownMotion9090u90moving9019090hO(this.jself, l90layer)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90body := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90delta := (Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(jgetf90vy9090cGDTopDownMotion90Motion(l90body), jgetf90vx9090cGDTopDownMotion90Motion(l90body))) - l90center);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (Math9090s90abs9019090hU(Math9090s90IEEEremainder9029090hDD(l90delta, 360.0D0)) <= l90tolerance);
    RETURN FALSE;
END m90movingAround9039090pODD90rZ;
(*jparams GDTopDownMotion__m_moving_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90moving9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90body: Object;
BEGIN
        l90body := jm90get9019090hO9090cWeakHashMap(this.f90motions, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((l90body # NIL) & (((jgetf90vx9090cGDTopDownMotion90Motion(l90body) # jr90d(0)) OR (jgetf90vy9090cGDTopDownMotion90Motion(l90body) # jr90d(0)))));
    RETURN FALSE;
END m90moving9019090pO90rZ;
(*jparams GDTopDownMotion__m_remappedControls_7__pOOTTTTT_rV GDGameLayer,GDInstructionState,String,String,String,String,String*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90remappedControls9079090pOOTTTTT90rV*(l90layer: Object; l90state: Object; l90behavior: Object; l90up: Object; l90left90j1: Object; l90down: Object; l90right90j1: Object);
BEGIN
        IF (~jm90enabled9029090hOT9090cGDInstructionState(l90state, l90layer, l90behavior)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jm90isEmpty9009090h9090cString(l90up)) & jm90held9019090hT9090cGDInstructionState(l90state, l90up)) THEN
            GDTopDownMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Up"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jm90isEmpty9009090h9090cString(l90left90j1)) & jm90held9019090hT9090cGDInstructionState(l90state, l90left90j1)) THEN
            GDTopDownMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Left"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jm90isEmpty9009090h9090cString(l90down)) & jm90held9019090hT9090cGDInstructionState(l90state, l90down)) THEN
            GDTopDownMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Down"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jm90isEmpty9009090h9090cString(l90right90j1)) & jm90held9019090hT9090cGDInstructionState(l90state, l90right90j1)) THEN
            GDTopDownMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Right"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90remappedControls9079090pOOTTTTT90rV;
(*jparams GDTopDownMotion__m_control_2__pOT_rV GDGameLayer,String*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90control9029090pOT90rV*(l90layer: Object; l90name: Object);
  VAR
    l90body: Object;
BEGIN
        l90body := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Left"), l90name) THEN
            jr90setget(jgetf90controls9090cGDTopDownMotion90Motion(l90body), jr90borI(jgetf90controls9090cGDTopDownMotion90Motion(l90body), 1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Right"), l90name) THEN
            jr90setget(jgetf90controls9090cGDTopDownMotion90Motion(l90body), jr90borI(jgetf90controls9090cGDTopDownMotion90Motion(l90body), 2));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Up"), l90name) THEN
            jr90setget(jgetf90controls9090cGDTopDownMotion90Motion(l90body), jr90borI(jgetf90controls9090cGDTopDownMotion90Motion(l90body), 4));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Down"), l90name) THEN
            jr90setget(jgetf90controls9090cGDTopDownMotion90Motion(l90body), jr90borI(jgetf90controls9090cGDTopDownMotion90Motion(l90body), 8));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90control9029090pOT90rV;
(*jparams GDTopDownMotion__m_useNavigationCollision_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90useNavigationCollision9019090pO90rV*(l90layer: Object);
BEGIN
        jr90setget(jgetf90navigationCollision9090cGDTopDownMotion90Motion(GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer)), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90useNavigationCollision9019090pO90rV;
(*jparams GDTopDownMotion__m_separate_2__pOO_rV GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90separate9029090pOO90rV*(l90layer: Object; l90obstacle: Object);
  VAR
    l90body: Object;
BEGIN
        l90body := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90contains9019090hO9090cArrayList(jgetf90barriers9090cGDTopDownMotion90Motion(l90body), l90obstacle)) THEN
            jm90add9019090hO9090cArrayList(jgetf90barriers9090cGDTopDownMotion90Motion(l90body), l90obstacle);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDTopDownMotion9090u90pushOut9039090hOOO(this.jself, l90layer, l90obstacle, l90body);
        IF jr90exc # NIL THEN RETURN END;
END m90separate9029090pOO90rV;
(*jparams GDTopDownMotion__m_pushOut_3__pOOO_rV GDGameLayer,GDGameLayer,GDTopDownMotion_Motion*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90pushOut9039090pOOO90rV*(l90layer: Object; l90obstacle: Object; l90body: Object);
  VAR
    l90surfaces: JIntArray;
    l90i: INTEGER;
    l90key: Object;
    l90rectangle: JIntArray;
    jfi90N997074: INTEGER;
    jfit90N997074: Object;
BEGIN
        l90surfaces := jgetf90tileSurfaces9090cGDGameLayer(l90obstacle);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90surfaces # GDGameLayer9090sget90NO90TILE90SURFACES()) THEN
            l90i := 0;
            WHILE (l90i < jr90alen(l90surfaces)) DO
                IF jr90exc # NIL THEN RETURN END;
                GDTopDownMotion9090u90separateRectangle9069090hOOIIII(this.jself, l90layer, l90body, (jm90getXP9009090h9090cGDGameLayer(l90obstacle) + l90surfaces.a[l90i]), (jm90getYP9009090h9090cGDGameLayer(l90obstacle) + l90surfaces.a[(l90i + 1)]), (jm90getXP9009090h9090cGDGameLayer(l90obstacle) + l90surfaces.a[(l90i + 2)]), (jm90getYP9009090h9090cGDGameLayer(l90obstacle) + l90surfaces.a[(l90i + 3)]));
                IF jr90exc # NIL THEN RETURN END;
                l90i := (l90i + 4);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90key := jr90concat(jr90concat(jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle)), jr90str("/")), jr90strI(jgetf90animation9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle))));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90containsKey9019090hT9090cHashMap(this.f90bounds, l90key) THEN
            jfit90N997074 := jm90iterator9009090h(jm90get9019090hT9090cHashMap(this.f90bounds, l90key));
            IF jr90exc # NIL THEN RETURN END;
            jfi90N997074 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N997074) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90rectangle := jr90toIntArray(jm90next9009090h9090cIterator(jfit90N997074));
                IF jr90exc # NIL THEN RETURN END;
                GDTopDownMotion9090u90separateRectangle9069090hOOIIII(this.jself, l90layer, l90body, (jm90getXP9009090h9090cGDGameLayer(l90obstacle) + l90rectangle.a[0]), (jm90getYP9009090h9090cGDGameLayer(l90obstacle) + l90rectangle.a[1]), (jm90getXP9009090h9090cGDGameLayer(l90obstacle) + l90rectangle.a[2]), (jm90getYP9009090h9090cGDGameLayer(l90obstacle) + l90rectangle.a[3]));
                IF jr90exc # NIL THEN RETURN END;
            END;
        ELSE
            GDTopDownMotion9090u90separateRectangle9069090hOOIIII(this.jself, l90layer, l90body, jm90getXP9009090h9090cGDGameLayer(l90obstacle), jm90getYP9009090h9090cGDGameLayer(l90obstacle), (jm90getXP9009090h9090cGDGameLayer(l90obstacle) + jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle))), (jm90getYP9009090h9090cGDGameLayer(l90obstacle) + jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90pushOut9039090pOOO90rV;
(*jparams GDTopDownMotion__m_separateRectangle_6__pOOIIII_rV GDGameLayer,GDTopDownMotion_Motion,_,_,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90separateRectangle9069090pOOIIII90rV*(l90layer: Object; l90body: Object; l90minX: INTEGER; l90minY: INTEGER; l90maxX: INTEGER; l90maxY: INTEGER);
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
    l90key: Object;
    l90shapes: JObjArray;
    l90shape: JIntArray;
    jfi90N9978996: INTEGER;
    jfit90N9978996: JObjArray;
BEGIN
        l90x := jm90getXP9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jm90getYP9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90key := jr90concat(jr90concat(jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90str("/")), jr90strI(jgetf90animation9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
        IF jr90exc # NIL THEN RETURN END;
        l90shapes := jr90toObjArray(jm90get9019090hT9090cHashMap(this.f90bounds, l90key));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90shapes # NIL) THEN
            jfit90N9978996 := l90shapes;
            jfi90N9978996 := 0;
            LOOP
                IF jfi90N9978996 >= jfit90N9978996.jlen THEN EXIT END;
                l90shape := jr90toIntArray(jfit90N9978996.a[jfi90N9978996]); jfi90N9978996 := jfi90N9978996 + 1;
                IF jr90exc # NIL THEN RETURN END;
                GDTopDownMotion9090u90resolveOverlap9069090hOOIIII(this.jself, l90layer, l90body, ((jm90getXP9009090h9090cGDGameLayer(l90layer) + l90shape.a[2]) - l90minX), ((l90maxX - jm90getXP9009090h9090cGDGameLayer(l90layer)) - l90shape.a[0]), ((jm90getYP9009090h9090cGDGameLayer(l90layer) + l90shape.a[3]) - l90minY), ((l90maxY - jm90getYP9009090h9090cGDGameLayer(l90layer)) - l90shape.a[1]));
                IF jr90exc # NIL THEN RETURN END;
            END;
        ELSE
            GDTopDownMotion9090u90resolveOverlap9069090hOOIIII(this.jself, l90layer, l90body, ((l90x + jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) - l90minX), (l90maxX - l90x), ((l90y + jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) - l90minY), (l90maxY - l90y));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90separateRectangle9069090pOOIIII90rV;
(*jparams GDTopDownMotion__m_resolveOverlap_6__pOOIIII_rV GDGameLayer,GDTopDownMotion_Motion,_,_,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90resolveOverlap9069090pOOIIII90rV*(l90layer: Object; l90body: Object; l90left90j2: INTEGER; l90right90j2: INTEGER; l90top90j1: INTEGER; l90bottom90j1: INTEGER);
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
  PROCEDURE ^ jif90N998658(): INTEGER;
  PROCEDURE ^ jif90N998825(): INTEGER;
  PROCEDURE jif90N998658(): INTEGER;
  BEGIN
    IF (l90top90j1 < l90bottom90j1) THEN RETURN (-l90top90j1) ELSE RETURN l90bottom90j1 END;
  END jif90N998658;
  PROCEDURE jif90N998825(): INTEGER;
  BEGIN
    IF (l90left90j2 < l90right90j2) THEN RETURN (-l90left90j2) ELSE RETURN l90right90j2 END;
  END jif90N998825;
BEGIN
        l90x := jm90getXP9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jm90getYP9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF ((((l90left90j2 <= 0) OR (l90right90j2 <= 0)) OR (l90top90j1 <= 0)) OR (l90bottom90j1 <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (Math9090s90min9029090hII(l90left90j2, l90right90j2) < Math9090s90min9029090hII(l90top90j1, l90bottom90j1)) THEN
            jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (l90x + (jif90N998825())), l90y, jm90getZP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vx9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderX9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90x, (l90y + (jif90N998658())), jm90getZP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
        IF jr90exc # NIL THEN RETURN END;
END m90resolveOverlap9069090pOOIIII90rV;
(*jparams GDTopDownMotion__m_ignoreDefaultControls_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90ignoreDefaultControls9029090pOZ90rV*(l90layer: Object; l90ignore: BOOLEAN);
  PROCEDURE jif90N9999181(): INTEGER;
  BEGIN
    IF l90ignore THEN RETURN 0 ELSE RETURN 1 END;
  END jif90N9999181;
BEGIN
        jr90setget(jgetf90defaultControls9090cGDTopDownMotion90Motion(GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer)), jif90N9999181());
        IF jr90exc # NIL THEN RETURN END;
END m90ignoreDefaultControls9029090pOZ90rV;
(*jparams GDTopDownMotion__m_setting_3__pOZD_rD GDGameLayer,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90setting9039090pOZD90rD*(l90layer: Object; l90speed90j1: BOOLEAN; l90initial: LONGREAL): LONGREAL;
  VAR
    l90motion: Object;
    l90setting: LONGREAL;
  PROCEDURE ^ jif90N9999342(): LONGREAL;
  PROCEDURE ^ jif90N9999401(): LONGREAL;
  PROCEDURE jif90N9999342(): LONGREAL;
  BEGIN
    IF l90speed90j1 THEN RETURN jgetf90speedSetting9090cGDTopDownMotion90Motion(l90motion) ELSE RETURN jgetf90decelerationSetting9090cGDTopDownMotion90Motion(l90motion) END;
  END jif90N9999342;
  PROCEDURE jif90N9999401(): LONGREAL;
  BEGIN
    IF (l90setting < jr90d(0.0D0)) THEN RETURN l90initial ELSE RETURN l90setting END;
  END jif90N9999401;
BEGIN
        l90motion := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90setting := jif90N9999342();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N9999401();
    RETURN 0.0D0;
END m90setting9039090pOZD90rD;
(*jparams GDTopDownMotion__m_configure_3__pOZD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90configure9039090pOZD90rV*(l90layer: Object; l90speed90j1: BOOLEAN; l90value: LONGREAL);
BEGIN
        IF l90speed90j1 THEN
            jr90setget(jgetf90speedSetting9090cGDTopDownMotion90Motion(GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer)), Math9090s90max9029090hID(0, l90value));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90setget(jgetf90decelerationSetting9090cGDTopDownMotion90Motion(GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer)), Math9090s90max9029090hID(0, l90value));
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90configure9039090pOZD90rV;
(*jparams GDTopDownMotion__m_step_12__pOOJZZDDDZDDD_rV GDGameLayer,GDInstructionState,_,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDTopDownMotionDesc) m90step90129090pOOJZZDDDZDDD90rV*(l90layer: Object; l90state: Object; l90elapsed: LONGINT; l90initialControls: BOOLEAN; l90diagonals: BOOLEAN; l90defaultSpeed: LONGREAL; l90acceleration: LONGREAL; l90defaultDeceleration: LONGREAL; l90rotate: BOOLEAN; l90turnRate: LONGREAL; l90offset90j1: LONGREAL; l90movementOffset: LONGREAL);
  VAR
    l90body: Object;
    l90speed: LONGREAL;
    l90defaults: BOOLEAN;
    l90deceleration: LONGREAL;
    l90dt: LONGREAL;
    l90keys: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90grid: BOOLEAN;
    l90brakeX: BOOLEAN;
    l90brakeY: BOOLEAN;
    l90active: BOOLEAN;
    l90heading90j1: LONGREAL;
    l90goalX: LONGREAL;
    l90goalY: LONGREAL;
    l90difference: LONGREAL;
    l90limit: LONGREAL;
    l90projected: LONGREAL;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90diff: LONGREAL;
    l90change: INTEGER;
    l90nextX: INTEGER;
    l90nextY: INTEGER;
    l90barrier: Object;
    jfi90N104570: INTEGER;
    jfit90N104570: Object;
  PROCEDURE ^ jif90N9999850(): LONGREAL;
  PROCEDURE ^ jif90N99999933(): BOOLEAN;
  PROCEDURE ^ jif90N100025(): LONGREAL;
  PROCEDURE ^ jif90N100260(): INTEGER;
  PROCEDURE ^ jif90N100347(): INTEGER;
  PROCEDURE ^ jif90N100462(): INTEGER;
  PROCEDURE ^ jif90N100507(): INTEGER;
  PROCEDURE ^ jif90N1005994(): INTEGER;
  PROCEDURE ^ jif90N101563(): LONGREAL;
  PROCEDURE ^ jif90N1016499(): LONGREAL;
  PROCEDURE ^ jif90N101857(): LONGREAL;
  PROCEDURE jif90N9999850(): LONGREAL;
  BEGIN
    IF (jgetf90speedSetting9090cGDTopDownMotion90Motion(l90body) < jr90d(0)) THEN RETURN l90defaultSpeed ELSE RETURN jgetf90speedSetting9090cGDTopDownMotion90Motion(l90body) END;
  END jif90N9999850;
  PROCEDURE jif90N99999933(): BOOLEAN;
  BEGIN
    IF (jgetf90defaultControls9090cGDTopDownMotion90Motion(l90body) < 0) THEN RETURN l90initialControls ELSE RETURN (jgetf90defaultControls9090cGDTopDownMotion90Motion(l90body) = 1) END;
  END jif90N99999933;
  PROCEDURE jif90N100025(): LONGREAL;
  BEGIN
    IF (jgetf90decelerationSetting9090cGDTopDownMotion90Motion(l90body) < jr90d(0)) THEN RETURN l90defaultDeceleration ELSE RETURN jgetf90decelerationSetting9090cGDTopDownMotion90Motion(l90body) END;
  END jif90N100025;
  PROCEDURE jif90N100260(): INTEGER;
  BEGIN
    IF (((jr90bandI(l90keys, 2)) # 0) OR (l90defaults & jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Right")))) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N100260;
  PROCEDURE jif90N100347(): INTEGER;
  BEGIN
    IF (((jr90bandI(l90keys, 1)) # 0) OR (l90defaults & jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Left")))) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N100347;
  PROCEDURE jif90N100462(): INTEGER;
  BEGIN
    IF ((~l90diagonals) & (l90x # 0)) THEN RETURN 0 ELSE RETURN ((jif90N100507()) - (jif90N1005994())) END;
  END jif90N100462;
  PROCEDURE jif90N100507(): INTEGER;
  BEGIN
    IF (((jr90bandI(l90keys, 8)) # 0) OR (l90defaults & jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Down")))) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N100507;
  PROCEDURE jif90N1005994(): INTEGER;
  BEGIN
    IF (((jr90bandI(l90keys, 4)) # 0) OR (l90defaults & jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Up")))) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N1005994;
  PROCEDURE jif90N101563(): LONGREAL;
  BEGIN
    IF l90active THEN RETURN (l90speed * Math9090s90cos9019090hD(l90heading90j1)) ELSE RETURN 0 END;
  END jif90N101563;
  PROCEDURE jif90N1016499(): LONGREAL;
  BEGIN
    IF l90active THEN RETURN (l90speed * Math9090s90sin9019090hD(l90heading90j1)) ELSE RETURN 0 END;
  END jif90N1016499;
  PROCEDURE jif90N101857(): LONGREAL;
  BEGIN
    IF l90active THEN RETURN l90acceleration ELSE RETURN l90deceleration END;
  END jif90N101857;
BEGIN
        l90body := GDTopDownMotion9090u90motion9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90speed := jif90N9999850();
        IF jr90exc # NIL THEN RETURN END;
        l90defaults := jif90N99999933();
        IF jr90exc # NIL THEN RETURN END;
        l90deceleration := jif90N100025();
        IF jr90exc # NIL THEN RETURN END;
        l90dt := (jr90d(Math9090s90max9029090hIJ(0, l90elapsed)) * 0.001D0);
        IF jr90exc # NIL THEN RETURN END;
        l90keys := jgetf90controls9090cGDTopDownMotion90Motion(l90body);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90controls9090cGDTopDownMotion90Motion(l90body), 0);
        IF jr90exc # NIL THEN RETURN END;
        l90x := ((jif90N100260()) - (jif90N100347()));
        IF jr90exc # NIL THEN RETURN END;
        l90y := jif90N100462();
        IF jr90exc # NIL THEN RETURN END;
        l90grid := ((jgetf90cellSize9090cGDTopDownMotion90Motion(l90body) > 0) & (l90movementOffset = jr90d(0.0D0)));
        IF jr90exc # NIL THEN RETURN END;
        l90brakeX := ((l90grid & (l90x = 0)) & (Math9090s90abs9019090hD(jgetf90vx9090cGDTopDownMotion90Motion(l90body)) > 0.00001D0));
        IF jr90exc # NIL THEN RETURN END;
        l90brakeY := ((l90grid & (l90y = 0)) & (Math9090s90abs9019090hD(jgetf90vy9090cGDTopDownMotion90Motion(l90body)) > 0.00001D0));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90brakeX & (~jgetf90brakingX9090cGDTopDownMotion90Motion(l90body))) THEN
            jr90setget(jgetf90targetX9090cGDTopDownMotion90Motion(l90body), GDTopDownMotion9090s90stoppingCell9059090hIDDII(jm90getXP9009090h9090cGDGameLayer(l90layer), jgetf90vx9090cGDTopDownMotion90Motion(l90body), l90deceleration, jgetf90cellSize9090cGDTopDownMotion90Motion(l90body), jgetf90offsetX9090cGDTopDownMotion90Motion(l90body)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (l90brakeY & (~jgetf90brakingY9090cGDTopDownMotion90Motion(l90body))) THEN
            jr90setget(jgetf90targetY9090cGDTopDownMotion90Motion(l90body), GDTopDownMotion9090s90stoppingCell9059090hIDDII(jm90getYP9009090h9090cGDGameLayer(l90layer), jgetf90vy9090cGDTopDownMotion90Motion(l90body), l90deceleration, jgetf90cellSize9090cGDTopDownMotion90Motion(l90body), jgetf90offsetY9090cGDTopDownMotion90Motion(l90body)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90brakingX9090cGDTopDownMotion90Motion(l90body), l90brakeX);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90brakingY9090cGDTopDownMotion90Motion(l90body), l90brakeY);
        IF jr90exc # NIL THEN RETURN END;
        l90active := ((l90x # 0) OR (l90y # 0));
        IF jr90exc # NIL THEN RETURN END;
        l90heading90j1 := (Math9090s90atan29029090hII(l90y, l90x) + Math9090s90toRadians9019090hD(l90movementOffset));
        IF jr90exc # NIL THEN RETURN END;
        l90goalX := jif90N101563();
        IF jr90exc # NIL THEN RETURN END;
        l90goalY := jif90N1016499();
        IF jr90exc # NIL THEN RETURN END;
        l90difference := Math9090s90hypot9029090hDD((l90goalX - jgetf90vx9090cGDTopDownMotion90Motion(l90body)), (l90goalY - jgetf90vy9090cGDTopDownMotion90Motion(l90body)));
        IF jr90exc # NIL THEN RETURN END;
        l90limit := (l90dt * (jif90N101857()));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90difference <= l90limit) THEN
            jr90setget(jgetf90vx9090cGDTopDownMotion90Motion(l90body), l90goalX);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDTopDownMotion90Motion(l90body), l90goalY);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90setget(jgetf90vx9090cGDTopDownMotion90Motion(l90body), (jgetf90vx9090cGDTopDownMotion90Motion(l90body) + ((((l90goalX - jgetf90vx9090cGDTopDownMotion90Motion(l90body))) * l90limit) / l90difference)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDTopDownMotion90Motion(l90body), (jgetf90vy9090cGDTopDownMotion90Motion(l90body) + ((((l90goalY - jgetf90vy9090cGDTopDownMotion90Motion(l90body))) * l90limit) / l90difference)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF l90brakeX THEN
            jr90setget(jgetf90vx9090cGDTopDownMotion90Motion(l90body), GDTopDownMotion9090s90arrivalVelocity9049090hIDDD((jgetf90targetX9090cGDTopDownMotion90Motion(l90body) - jm90getXP9009090h9090cGDGameLayer(l90layer)), l90speed, l90deceleration, l90dt));
            IF jr90exc # NIL THEN RETURN END;
            IF (~l90diagonals) THEN
                jr90setget(jgetf90vy9090cGDTopDownMotion90Motion(l90body), 0);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF l90brakeY THEN
            jr90setget(jgetf90vy9090cGDTopDownMotion90Motion(l90body), GDTopDownMotion9090s90arrivalVelocity9049090hIDDD((jgetf90targetY9090cGDTopDownMotion90Motion(l90body) - jm90getYP9009090h9090cGDGameLayer(l90layer)), l90speed, l90deceleration, l90dt));
            IF jr90exc # NIL THEN RETURN END;
            IF (~l90diagonals) THEN
                jr90setget(jgetf90vx9090cGDTopDownMotion90Motion(l90body), 0);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF (~GDTopDownMotion9090u90moving9019090hO(this.jself, l90layer)) THEN
            jm90clear9009090h9090cArrayList(jgetf90barriers9090cGDTopDownMotion90Motion(l90body));
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90movementAngle9090cGDTopDownMotion90Motion(l90body), Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(jgetf90vy9090cGDTopDownMotion90Motion(l90body), jgetf90vx9090cGDTopDownMotion90Motion(l90body))));
        IF jr90exc # NIL THEN RETURN END;
        IF jgetf90pixelIsometric9090cGDTopDownMotion90Motion(l90body) THEN
            l90projected := (Math9090s90sqrt9019090hD(0.5D0) * l90dt);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderX9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderX9090cGDTopDownMotion90Motion(l90body) + (((jgetf90vx9090cGDTopDownMotion90Motion(l90body) - jgetf90vy9090cGDTopDownMotion90Motion(l90body))) * l90projected)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderY9090cGDTopDownMotion90Motion(l90body) + ((((jgetf90vx9090cGDTopDownMotion90Motion(l90body) + jgetf90vy9090cGDTopDownMotion90Motion(l90body))) * l90projected) * 0.5D0)));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90setget(jgetf90remainderX9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderX9090cGDTopDownMotion90Motion(l90body) + (jgetf90vx9090cGDTopDownMotion90Motion(l90body) * l90dt)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderY9090cGDTopDownMotion90Motion(l90body) + (jgetf90vy9090cGDTopDownMotion90Motion(l90body) * l90dt)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90dx := jr90d2i(jgetf90remainderX9090cGDTopDownMotion90Motion(l90body));
        IF jr90exc # NIL THEN RETURN END;
        l90dy := jr90d2i(jgetf90remainderY9090cGDTopDownMotion90Motion(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90remainderX9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderX9090cGDTopDownMotion90Motion(l90body) - l90dx));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90remainderY9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderY9090cGDTopDownMotion90Motion(l90body) - l90dy));
        IF jr90exc # NIL THEN RETURN END;
        IF l90rotate THEN
            l90diff := Math9090s90IEEEremainder9029090hDI(((Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(jgetf90vy9090cGDTopDownMotion90Motion(l90body), jgetf90vx9090cGDTopDownMotion90Motion(l90body))) + l90offset90j1) - jr90d(jr90d(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))), 360);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderAngle9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderAngle9090cGDTopDownMotion90Motion(l90body) + Math9090s90max9029090hDD(((-l90turnRate) * l90dt), Math9090s90min9029090hDD(l90diff, (l90turnRate * l90dt)))));
            IF jr90exc # NIL THEN RETURN END;
            l90change := jr90d2i(jgetf90remainderAngle9090cGDTopDownMotion90Motion(l90body));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderAngle9090cGDTopDownMotion90Motion(l90body), (jgetf90remainderAngle9090cGDTopDownMotion90Motion(l90body) - l90change));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90change # 0) THEN
                jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(((jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + l90change))), l90layer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF (l90brakeX & ((jm90getXP9009090h9090cGDGameLayer(l90layer) + l90dx) = jgetf90targetX9090cGDTopDownMotion90Motion(l90body))) THEN
            jr90setget(jgetf90vx9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderX9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (l90brakeY & ((jm90getYP9009090h9090cGDGameLayer(l90layer) + l90dy) = jgetf90targetY9090cGDTopDownMotion90Motion(l90body))) THEN
            jr90setget(jgetf90vy9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDTopDownMotion90Motion(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90nextX := (jm90getXP9009090h9090cGDGameLayer(l90layer) + l90dx);
        IF jr90exc # NIL THEN RETURN END;
        l90nextY := (jm90getYP9009090h9090cGDGameLayer(l90layer) + l90dy);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90navigationCollision9090cGDTopDownMotion90Motion(l90body) & (~jm90traversable9029090hII9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(l90state), l90nextX, l90nextY))) THEN
            IF jm90traversable9029090hII9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(l90state), l90nextX, jm90getYP9009090h9090cGDGameLayer(l90layer)) THEN
                l90nextY := jm90getYP9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90traversable9029090hII9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(l90state), jm90getXP9009090h9090cGDGameLayer(l90layer), l90nextY) THEN
                l90nextX := jm90getXP9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90nextX := jm90getXP9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                l90nextY := jm90getYP9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90navigationCollision9090cGDTopDownMotion90Motion(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90nextX, l90nextY, jm90getZP9009090h9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateGDObject9019090hJ9090cGDGameLayer(l90layer, l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N104570 := jm90iterator9009090h(jgetf90barriers9090cGDTopDownMotion90Motion(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N104570 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N104570) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90barrier := jm90next9009090h9090cIterator(jfit90N104570);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90barrier)) THEN
                GDTopDownMotion9090u90pushOut9039090hOOO(this.jself, l90layer, l90barrier, l90body);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90clear9009090h9090cArrayList(jgetf90barriers9090cGDTopDownMotion90Motion(l90body));
        IF jr90exc # NIL THEN RETURN END;
END m90step90129090pOOJZZDDDZDDD90rV;

(*jclass GDTopDownMotion_Motion extends Object*)
(*jouter GDTopDownMotion_Motion GDTopDownMotion static*)
TYPE
  GDTopDownMotion90Motion* = POINTER TO GDTopDownMotion90MotionDesc;
  GDTopDownMotion90MotionDesc* = RECORD (ObjectDesc)
    f90vx*: LONGREAL;
    f90vy*: LONGREAL;
    f90remainderX*: LONGREAL;
    f90remainderY*: LONGREAL;
    f90remainderAngle*: LONGREAL;
    f90movementAngle*: LONGREAL;
    f90speedSetting*: LONGREAL;
    f90decelerationSetting*: LONGREAL;
    f90defaultControls*: INTEGER;
    f90controls*: INTEGER;
    f90cellSize*: INTEGER;
    f90offsetX*: INTEGER;
    f90offsetY*: INTEGER;
    f90brakingX*: BOOLEAN;
    f90brakingY*: BOOLEAN;
    f90pixelIsometric*: BOOLEAN;
    f90navigationCollision*: BOOLEAN;
    f90targetX*: INTEGER;
    f90targetY*: INTEGER;
    f90barriers*: Object;
  END;
VAR
  GDTopDownMotion90Motion9090sinit: BOOLEAN;
PROCEDURE GDTopDownMotion90Motion9090clinit*();
BEGIN
    IF GDTopDownMotion90Motion9090sinit THEN RETURN END;
    GDTopDownMotion90Motion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTopDownMotion90Motion9090clinit;
PROCEDURE GDTopDownMotion90Motion9090initFields*(this: GDTopDownMotion90Motion);
BEGIN
    this.f90speedSetting := jr90d((-1));
    IF jr90exc # NIL THEN RETURN END;
    this.f90decelerationSetting := jr90d((-1));
    IF jr90exc # NIL THEN RETURN END;
    this.f90defaultControls := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90barriers := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDTopDownMotion90Motion9090initFields;
PROCEDURE GDTopDownMotion90Motion9090init9009090p*(this: GDTopDownMotion90Motion);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTopDownMotion90Motion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDTopDownMotion90Motion9090init9009090p;
PROCEDURE GDTopDownMotion90Motion9090new9009090p*(): Object;
  VAR this: GDTopDownMotion90Motion;
BEGIN
    GDTopDownMotion90Motion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTopDownMotion90Motion9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTopDownMotion90Motion9090new9009090p;

