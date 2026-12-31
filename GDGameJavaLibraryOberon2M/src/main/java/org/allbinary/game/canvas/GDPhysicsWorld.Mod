(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPhysicsWorld extends Object*)
TYPE
  GDPhysicsWorld* = POINTER TO GDPhysicsWorldDesc;
  GDPhysicsWorldDesc* = RECORD (ObjectDesc)
    f90pool*: Object;
    f90world*: Object;
    f90fixed*: Object;
    f90bodies*: Object;
    f90contactQueries*: Object;
    f90joints*: Object;
    f90cameraTargets*: Object;
    f90templates*: Object;
    f90sequence*: INTEGER;
    f90scale*: REAL;
    f90rate*: LONGREAL;
    f90frame*: INTEGER;
    f90drives*: Object;
    f90inverseStep*: REAL;
  END;
VAR
  GDPhysicsWorld9090sinit: BOOLEAN;
PROCEDURE GDPhysicsWorld9090clinit*();
BEGIN
    IF GDPhysicsWorld9090sinit THEN RETURN END;
    GDPhysicsWorld9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld9090clinit;
PROCEDURE GDPhysicsWorld9090initFields*(this: GDPhysicsWorld);
BEGIN
    this.f90pool := GDPhysicsPool9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90world := World9090s90withPool9029090hOO(Vec29090s90of9029090hIF(0, 9.8E0), this.f90pool);
    IF jr90exc # NIL THEN RETURN END;
    this.f90fixed := jm90createBody9019090hO9090cWorld(this.f90world, BodyDef9090new9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90bodies := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90contactQueries := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90joints := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cameraTargets := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90templates := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := 100.0E0;
    this.f90rate := 1.0D0;
    this.f90drives := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90inverseStep := 60.0E0;
END GDPhysicsWorld9090initFields;
PROCEDURE GDPhysicsWorld9090init9009090p*(this: GDPhysicsWorld);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPhysicsWorld9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld9090init9009090p;
PROCEDURE GDPhysicsWorld9090new9009090p*(): Object;
  VAR this: GDPhysicsWorld;
BEGIN
    GDPhysicsWorld9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPhysicsWorld9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPhysicsWorld9090new9009090p;
(*jparams GDPhysicsWorld__m_followCamera_2__pTO_rV String,GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90followCamera9029090pTO90rV*(l90name: Object; l90layer: Object);
BEGIN
        jm90put9029090hTO9090cHashMap(this.f90cameraTargets, l90name, l90layer);
        IF jr90exc # NIL THEN RETURN END;
END m90followCamera9029090pTO90rV;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90timeScale9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90rate;
    RETURN 0.0D0;
END m90timeScale9009090p90rD;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90timeScale9019090pD90rV*(l90rate: LONGREAL);
BEGIN
        IF (l90rate >= jr90d(0.0D0)) THEN
            this.f90rate := l90rate;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90timeScale9019090pD90rV;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90gravity9029090pDD90rV*(l90x90j1: LONGREAL; l90y90j1: LONGREAL);
  VAR
    l90entry: Object;
    jfi90N1034993: INTEGER;
    jfit90N1034993: Object;
BEGIN
        jm90setGravity9019090hO9090cWorld(this.f90world, Vec29090s90of9029090hFF(jr90d2f(l90x90j1), jr90d2f(l90y90j1)));
        IF jr90exc # NIL THEN RETURN END;
        jfit90N1034993 := jm90iterator9009090h(jm90values9009090h9090cIdentityHashMap(this.f90bodies));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N1034993 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1034993) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90entry := jm90next9009090h9090cIterator(jfit90N1034993);
            IF jr90exc # NIL THEN RETURN END;
            jm90setAwake9019090hZ9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90gravity9029090pDD90rV;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90ready9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (this.f90frame > 0);
    RETURN FALSE;
END m90ready9009090p90rZ;
(*jparams GDPhysicsWorld__m_restorePlacement_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90restorePlacement9019090pO90rV*(l90layer: Object);
  VAR
    l90entry: Object;
    l90anyType: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90entry := jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90x9090cGDPhysicsWorld90Entry(l90entry), jm90X9009090h9090cGDObject(l90anyType));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90y9090cGDPhysicsWorld90Entry(l90entry), jm90Y9009090h9090cGDObject(l90anyType));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90angle9090cGDPhysicsWorld90Entry(l90entry), jm90Angle9009090h9090cGDObject(l90anyType));
        IF jr90exc # NIL THEN RETURN END;
        jm90setTransform9029090hOF9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), GDPhysicsWorld9090u90center9019090hO(this.jself, l90anyType), jr90d2f(Math9090s90toRadians9019090hI(jgetf90angle9090cGDPhysicsWorld90Entry(l90entry))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setLinearVelocity9019090hO9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), Vec29090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90setAngularVelocity9019090hI9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), 0);
        IF jr90exc # NIL THEN RETURN END;
        jm90setAwake9019090hZ9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90restorePlacement9019090pO90rV;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90begin9039090pDDD90rV*(l90scale90j1: LONGREAL; l90gravityX: LONGREAL; l90gravityY: LONGREAL);
  PROCEDURE jif90N1052799(): REAL;
  BEGIN
    IF (l90scale90j1 > jr90d(0.0D0)) THEN RETURN jr90d2f(l90scale90j1) ELSE RETURN 100 END;
  END jif90N1052799;
BEGIN
        jm90clear9009090h9090cHashMap(this.f90cameraTargets);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90frame = 0) THEN
            this.f90scale := jif90N1052799();
            IF jr90exc # NIL THEN RETURN END;
            jm90setGravity9019090hO9090cWorld(this.f90world, Vec29090s90of9029090hFF(jr90d2f(l90gravityX), jr90d2f(l90gravityY)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAutoClearForces9019090hZ9090cWorld(this.f90world, FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90frame := this.f90frame + 1;
END m90begin9039090pDDD90rV;
(*jparams GDPhysicsWorld__m_bind_24__pOTTTDDDDDDDDDDZZZIIZTDDD_rV BasicArrayList,String,String,String,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,String,_,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90bind90249090pOTTTDDDDDDDDDDZZZIIZTDDD90rV*(l90layers: Object; l90name: Object; l90bodyType: Object; l90shape: Object; l90width: LONGREAL; l90height: LONGREAL; l90offsetX: LONGREAL; l90offsetY: LONGREAL; l90density: LONGREAL; l90friction: LONGREAL; l90restitution: LONGREAL; l90gravityScale: LONGREAL; l90linearDamping: LONGREAL; l90angularDamping: LONGREAL; l90fixedRotation: BOOLEAN; l90bullet: BOOLEAN; l90canSleep: BOOLEAN; l90category: INTEGER; l90mask: INTEGER; l90draggable: BOOLEAN; l90button: Object; l90force90j1: LONGREAL; l90frequency: LONGREAL; l90damping: LONGREAL);
  VAR
    l90config: Object;
    l90layer: Object;
    l90entry: Object;
    l90anyType: Object;
    l90i: INTEGER;
  PROCEDURE ^ jif90N105660(): Object;
  PROCEDURE ^ jif90N105686(): Object;
  PROCEDURE jif90N105660(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("Static"), l90bodyType) THEN RETURN BodyType9090sget90STATIC() ELSE RETURN jif90N105686() END;
  END jif90N105660;
  PROCEDURE jif90N105686(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("Kinematic"), l90bodyType) THEN RETURN BodyType9090sget90KINEMATIC() ELSE RETURN BodyType9090sget90DYNAMIC() END;
  END jif90N105686;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90templates, l90name)) THEN
            l90config := GDPhysicsWorld90Config9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90type9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), jif90N105660());
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90bullet9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), l90bullet);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90fixedRotation9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), l90fixedRotation);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90allowSleep9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), l90canSleep);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90gravityScale9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), jr90d2f(l90gravityScale));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90linearDamping9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), jr90d2f(l90linearDamping));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90angularDamping9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), jr90d2f(l90angularDamping));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90categoryBits9090cFilter(jgetf90filter9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(l90config))), l90category);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90maskBits9090cFilter(jgetf90filter9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(l90config))), l90mask);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90density9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(l90config)), jr90d2f(Math9090s90max9029090hID(0, l90density)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90friction9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(l90config)), jr90d2f(Math9090s90max9029090hID(0, l90friction)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90restitution9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(l90config)), jr90d2f(Math9090s90max9029090hID(0, l90restitution)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90circle9090cGDPhysicsWorld90Config(l90config), jm90equals9019090hT9090cString(jr90str("Circle"), l90shape));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90width9090cGDPhysicsWorld90Config(l90config), l90width);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90height9090cGDPhysicsWorld90Config(l90config), l90height);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90offsetX9090cGDPhysicsWorld90Config(l90config), l90offsetX);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90offsetY9090cGDPhysicsWorld90Config(l90config), l90offsetY);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90draggable9090cGDPhysicsWorld90Config(l90config), l90draggable);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90button9090cGDPhysicsWorld90Config(l90config), l90button);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90force9090cGDPhysicsWorld90Config(l90config), l90force90j1);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90frequency9090cGDPhysicsWorld90Config(l90config), l90frequency);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90damping9090cGDPhysicsWorld90Config(l90config), l90damping);
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTO9090cHashMap(this.f90templates, l90name, l90config);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90layers))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90entry := GDPhysicsWorld9090u90attach9029090hOT(this.jself, l90layer, l90name);
            IF jr90exc # NIL THEN RETURN END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90seen9090cGDPhysicsWorld90Entry(l90entry), this.f90frame);
            IF jr90exc # NIL THEN RETURN END;
            IF (((jgetf90x9090cGDPhysicsWorld90Entry(l90entry) # jm90X9009090h9090cGDObject(l90anyType)) OR (jgetf90y9090cGDPhysicsWorld90Entry(l90entry) # jm90Y9009090h9090cGDObject(l90anyType))) OR (jgetf90angle9090cGDPhysicsWorld90Entry(l90entry) # jm90Angle9009090h9090cGDObject(l90anyType))) THEN
                jm90setTransform9029090hOF9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), GDPhysicsWorld9090u90center9019090hO(this.jself, l90anyType), jr90d2f(Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(l90anyType))));
                IF jr90exc # NIL THEN RETURN END;
                jm90setAwake9019090hZ9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), TRUE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90bind90249090pOTTTDDDDDDDDDDZZZIIZTDDD90rV;
(*jparams GDPhysicsWorld__m_configureActivation_2__pTT_rV String,String*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90configureActivation9029090pTT90rV*(l90anyType90j1: Object; l90behavior: Object);
BEGIN
        jr90setget(jgetf90activationName9090cGDPhysicsWorld90Config(jm90get9019090hT9090cHashMap(this.f90templates, l90anyType90j1)), l90behavior);
        IF jr90exc # NIL THEN RETURN END;
END m90configureActivation9029090pTT90rV;
(*jparams GDPhysicsWorld__m_anchor_4__pTTDD_rV String,String,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90anchor9049090pTTDD90rV*(l90anyType90j1: Object; l90point: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL);
BEGIN
        IF (this.f90frame = 1) THEN
            jm90put9029090hTO9090cHashMap(jgetf90anchors9090cGDPhysicsWorld90Config(jm90get9019090hT9090cHashMap(this.f90templates, l90anyType90j1)), l90point, Vec29090s90of9029090hFF(jr90d2f(l90x90j1), jr90d2f(l90y90j1)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90anchor9049090pTTDD90rV;
(*jparams GDPhysicsWorld__m_hasAnchor_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90hasAnchor9029090pOT90rZ*(l90layer: Object; l90name: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer) & (((jm90containsKey9019090hT(jgetf90anchors9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer))), l90name) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("Centre"), l90name)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("Center"), l90name))));
    RETURN FALSE;
END m90hasAnchor9029090pOT90rZ;
(*jparams GDPhysicsWorld__m_anchorValue_3__pOTZ_rD GDGameLayer,String,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90anchorValue9039090pOTZ90rD*(l90layer: Object; l90name: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90entry: Object;
    l90anyType: Object;
    l90point90j1: Object;
    l90local: Object;
    l90worldPoint: Object;
  PROCEDURE ^ jif90N108672(): LONGREAL;
  PROCEDURE ^ jif90N1099107(): REAL;
  PROCEDURE jif90N108672(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jm90CenterX9009090h9090cGDObject(l90anyType) ELSE RETURN jm90CenterY9009090h9090cGDObject(l90anyType) END;
  END jif90N108672;
  PROCEDURE jif90N1099107(): REAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90x9090cVec2(l90worldPoint) ELSE RETURN jgetf90y9090cVec2(l90worldPoint) END;
  END jif90N1099107;
BEGIN
        l90entry := jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (~jm90containsKey9019090hT9090cHashMap(jgetf90anchors9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(l90entry)), l90name)) THEN
            RETURN jr90d(jif90N108672());
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90point90j1 := jm90get9019090hT9090cHashMap(jgetf90anchors9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(l90entry)), l90name);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90local := GDPhysicsWorld9090u90point9029090hDD(this.jself, ((jgetf90x9090cVec2(l90point90j1) * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(l90anyType))) - (jr90d(jr90d(jgetf90width9090cGDObject(l90anyType))) * 0.5D0)), ((jgetf90y9090cVec2(l90point90j1) * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(l90anyType))) - (jr90d(jr90d(jgetf90height9090cGDObject(l90anyType))) * 0.5D0)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90worldPoint := jm90getWorldPoint9019090hO9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), l90local);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90d((this.f90scale * (jif90N1099107())));
    RETURN 0.0D0;
END m90anchorValue9039090pOTZ90rD;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90point9029090pDD90rO*(l90x90j1: LONGREAL; l90y90j1: LONGREAL): Object;
BEGIN
        RETURN Vec29090s90of9029090hFF(jr90d2f(((l90x90j1 / jr90d(this.f90scale)))), jr90d2f(((l90y90j1 / jr90d(this.f90scale)))));
    RETURN NIL;
END m90point9029090pDD90rO;
(*jparams GDPhysicsWorld__m_center_1__pO_rO GDObject*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90center9019090pO90rO*(l90anyType: Object): Object;
BEGIN
        RETURN GDPhysicsWorld9090u90point9029090hDD(this.jself, (jr90d(jr90d(jm90X9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90width9090cGDObject(l90anyType))) * 0.5D0)), (jr90d(jr90d(jm90Y9009090h9090cGDObject(l90anyType))) + (jr90d(jr90d(jgetf90height9090cGDObject(l90anyType))) * 0.5D0)));
    RETURN NIL;
END m90center9019090pO90rO;
(*jparams GDPhysicsWorld__m_attach_2__pOT_rO GDGameLayer,String*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90attach9029090pOT90rO*(l90layer: Object; l90name: Object): Object;
  VAR
    l90config: Object;
    l90anyType: Object;
    l90body90j1: Object;
    l90rectangle: Object;
    l90w: LONGREAL;
    l90h: LONGREAL;
    l90circle90j1: Object;
    l90radius: LONGREAL;
    l90entry: Object;
  PROCEDURE ^ jif90N110128(): LONGREAL;
  PROCEDURE ^ jif90N1102199(): LONGREAL;
  PROCEDURE ^ jif90N1106990(): LONGREAL;
  PROCEDURE jif90N110128(): LONGREAL;
  BEGIN
    IF (jgetf90width9090cGDPhysicsWorld90Config(l90config) > jr90d(0)) THEN RETURN jgetf90width9090cGDPhysicsWorld90Config(l90config) ELSE RETURN jgetf90width9090cGDObject(l90anyType) END;
  END jif90N110128;
  PROCEDURE jif90N1102199(): LONGREAL;
  BEGIN
    IF (jgetf90height9090cGDPhysicsWorld90Config(l90config) > jr90d(0)) THEN RETURN jgetf90height9090cGDPhysicsWorld90Config(l90config) ELSE RETURN jgetf90height9090cGDObject(l90anyType) END;
  END jif90N1102199;
  PROCEDURE jif90N1106990(): LONGREAL;
  BEGIN
    IF (jgetf90width9090cGDPhysicsWorld90Config(l90config) > jr90d(0)) THEN RETURN jgetf90width9090cGDPhysicsWorld90Config(l90config) ELSE RETURN (jr90d(jr90d(((jgetf90width9090cGDObject(l90anyType) + jgetf90height9090cGDObject(l90anyType))))) * 0.25D0) END;
  END jif90N1106990;
BEGIN
        IF jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer) THEN
            RETURN jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90config := jm90get9019090hT9090cHashMap(this.f90templates, l90name);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90config = NIL) THEN
            jr90throw(IllegalStateException9090new9019090hT(jr90concat(jr90str("Missing Physics2 definition "), l90name)));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90set9019090hO9090cVec2(jgetf90position9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), GDPhysicsWorld9090u90center9019090hO(this.jself, l90anyType));
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90angle9090cBodyDef(jgetf90body9090cGDPhysicsWorld90Config(l90config)), jr90d2f(Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(l90anyType))));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90body90j1 := jm90createBody9019090hO9090cWorld(this.f90world, jgetf90body9090cGDPhysicsWorld90Config(l90config));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jgetf90circle9090cGDPhysicsWorld90Config(l90config) THEN
            l90circle90j1 := CircleShape9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90set9019090hO9090cVec2(jgetf90m90p9090cCircleShape(l90circle90j1), GDPhysicsWorld9090u90point9029090hDD(this.jself, jgetf90offsetX9090cGDPhysicsWorld90Config(l90config), jgetf90offsetY9090cGDPhysicsWorld90Config(l90config)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90radius := jif90N1106990();
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90m90radius9090cCircleShape(l90circle90j1), jr90d2f(((Math9090s90max9029090hDD(0.1D0, l90radius) / this.f90scale))));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90shape9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(l90config)), l90circle90j1);
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            l90rectangle := PolygonShape9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90w := jif90N110128();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90h := jif90N1102199();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setAsOrientedBox9049090hFFOI9090cPolygonShape(l90rectangle, jr90d2f((((Math9090s90max9029090hDD(0.1D0, l90w) * 0.5D0) / this.f90scale))), jr90d2f((((Math9090s90max9029090hDD(0.1D0, l90h) * 0.5D0) / this.f90scale))), GDPhysicsWorld9090u90point9029090hDD(this.jself, jgetf90offsetX9090cGDPhysicsWorld90Config(l90config), jgetf90offsetY9090cGDPhysicsWorld90Config(l90config)), 0);
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90setget(jgetf90shape9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(l90config)), l90rectangle);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90createFixture9019090hO9090cBody(l90body90j1, jgetf90fixture9090cGDPhysicsWorld90Config(l90config));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90entry := GDPhysicsWorld90Entry9090new9039090hOOO(l90body90j1, l90config, l90anyType);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90seen9090cGDPhysicsWorld90Entry(l90entry), this.f90frame);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90put9029090hOO9090cIdentityHashMap(this.f90bodies, l90layer, l90entry);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90entry;
    RETURN NIL;
END m90attach9029090pOT90rO;
(*jparams GDPhysicsWorld__m_connect_4__pTOOO_rI String,GDGameLayer,GDGameLayer,GDInstruction*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90connect9049090pTOOO90rI*(l90type: Object; l90first: Object; l90second: Object; l90data: Object): INTEGER;
  VAR
    l90a: Object;
    l90b: Object;
    l90link: Object;
    l90drive: Object;
    l90handle: Object;
BEGIN
        IF (l90first = l90second) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90a := GDPhysicsWorld9090u90body9019090hO(this.jself, l90first);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90b := GDPhysicsWorld9090u90body9019090hO(this.jself, l90second);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF jm90equals9019090hT9090cString(l90type, jr90str("Physics2::AddMotorJoint")) THEN
            l90link := FrictionJointDef9090new9009090h();
            IF jr90exc # NIL THEN RETURN 0 END;
            jr90setget(jgetf90bodyA9090cFrictionJointDef(l90link), l90a);
            IF jr90exc # NIL THEN RETURN 0 END;
            jr90setget(jgetf90bodyB9090cFrictionJointDef(l90link), l90b);
            IF jr90exc # NIL THEN RETURN 0 END;
            jr90setget(jgetf90collideConnected9090cFrictionJointDef(l90link), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 9)));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90drive := Drive9090new9029090hOF(l90data, this.f90scale);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90handle := jm90createJoint9019090hO9090cWorld(this.f90world, l90link);
            IF jr90exc # NIL THEN RETURN 0 END;
            jm90put9029090hOO9090cIdentityHashMap(this.f90drives, l90handle, l90drive);
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN GDPhysicsWorld9090u90add9019090hO(this.jself, l90handle);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN GDPhysicsWorld9090u90add9019090hO(this.jself, jm90createJoint9019090hO9090cWorld(this.f90world, GDPhysicsJoints9090s90create9059090hTOOOF(l90type, l90a, l90b, l90data, this.f90scale)));
    RETURN 0;
END m90connect9049090pTOOO90rI;
(*jparams GDPhysicsWorld__m_gear_1__pO_rI GDInstruction*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90gear9019090pO90rI*(l90data: Object): INTEGER;
  VAR
    l90first90j1: Object;
    l90second90j1: Object;
    l90gear: Object;
  PROCEDURE jif90N1147990(): REAL;
  BEGIN
    IF (jm90length9009090h9090cString(jm90p9019090hI9090cGDInstruction(l90data, 4)) = 0) THEN RETURN 1 ELSE RETURN jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 4)) END;
  END jif90N1147990;
BEGIN
        l90first90j1 := jm90get9019090hI9090cHashMap(this.f90joints, jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 2)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90second90j1 := jm90get9019090hI9090cHashMap(this.f90joints, jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 3)));
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (((l90first90j1 = l90second90j1) OR (~((jisa90RevoluteJoint(l90first90j1) OR jisa90PrismaticJoint(l90first90j1))))) OR (~((jisa90RevoluteJoint(l90second90j1) OR jisa90PrismaticJoint(l90second90j1))))) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90gear := GearJointDef9090new9009090h();
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90joint19090cGearJointDef(l90gear), l90first90j1);
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90joint29090cGearJointDef(l90gear), l90second90j1);
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90bodyA9090cGearJointDef(l90gear), jm90getBodyB9009090h9090cJoint(l90first90j1));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90bodyB9090cGearJointDef(l90gear), jm90getBodyB9009090h9090cJoint(l90second90j1));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90ratio9090cGearJointDef(l90gear), jif90N1147990());
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90collideConnected9090cGearJointDef(l90gear), GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 5)));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN GDPhysicsWorld9090u90add9019090hO(this.jself, jm90createJoint9019090hO9090cWorld(this.f90world, l90gear));
    RETURN 0;
END m90gear9019090pO90rI;
(*jparams GDPhysicsWorld__m_sleeping_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90sleeping9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer) & (~jm90isAwake9009090h9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer))));
    RETURN FALSE;
END m90sleeping9019090pO90rZ;
(*jparams GDPhysicsWorld__m_firstJointBody_2__pOI_rZ GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90firstJointBody9029090pOI90rZ*(l90layer: Object; l90id: INTEGER): BOOLEAN;
BEGIN
        RETURN ((jm90containsKey9019090hI9090cHashMap(this.f90joints, l90id) & jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) & (jm90getBodyA9009090h9090cJoint(jm90get9019090hI9090cHashMap(this.f90joints, l90id)) = GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer)));
    RETURN FALSE;
END m90firstJointBody9029090pOI90rZ;
(*jparams GDPhysicsWorld__m_changeGravityY_1__pO_rV GDInstruction*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90changeGravityY9019090pO90rV*(l90data: Object);
BEGIN
        GDPhysicsWorld9090u90gravity9029090hFD(this.jself, jgetf90x9090cVec2(jm90getGravity9009090h9090cWorld(this.f90world)), jm90speedValue9029090hFI9090cGDInstruction(l90data, jgetf90y9090cVec2(jm90getGravity9009090h9090cWorld(this.f90world)), 2));
        IF jr90exc # NIL THEN RETURN END;
END m90changeGravityY9019090pO90rV;
(*jparams GDPhysicsWorld__m_jointValue_2__pTI_rD String,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90jointValue9029090pTI90rD*(l90property: Object; l90id: INTEGER): LONGREAL;
  VAR
    l90joint: Object;
    l90drive: Object;
BEGIN
        l90joint := jm90get9019090hI9090cHashMap(this.f90joints, l90id);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90containsKey9019090hO9090cIdentityHashMap(this.f90drives, l90joint) THEN
            l90drive := jm90get9019090hO9090cIdentityHashMap(this.f90drives, l90joint);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MotorJointOffsetX"), l90property) THEN
                RETURN (jgetf90x9090cVec2(jgetf90offset9090cDrive(l90drive)) * this.f90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MotorJointOffsetY"), l90property) THEN
                RETURN (jgetf90y9090cVec2(jgetf90offset9090cDrive(l90drive)) * this.f90scale);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MotorJointAngularOffset"), l90property) THEN
                RETURN Math9090s90toDegrees9019090hF(jgetf90angle9090cDrive(l90drive));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MotorJointMaxForce"), l90property) THEN
                RETURN jgetf90force9090cDrive(l90drive);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MotorJointMaxTorque"), l90property) THEN
                RETURN jgetf90torque9090cDrive(l90drive);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("MotorJointCorrectionFactor"), l90property) THEN
                RETURN jgetf90correction9090cDrive(l90drive);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN GDPhysicsJointSettings9090s90read9059090hOOTFF(this.f90joints, l90joint, l90property, this.f90scale, this.f90inverseStep);
    RETURN 0.0D0;
END m90jointValue9029090pTI90rD;
(*jparams GDPhysicsWorld__m_adjustJoint_2__pTO_rV String,GDInstruction*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90adjustJoint9029090pTO90rV*(l90type: Object; l90data: Object);
  VAR
    l90id: INTEGER;
    l90joint: Object;
    l90property: Object;
    l90drive: Object;
    l90value: REAL;
    l90lower: REAL;
    l90upper: REAL;
    l90enabled: BOOLEAN;
BEGIN
        l90id := jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 2));
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90joints, l90id)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90joint := jm90get9019090hI9090cHashMap(this.f90joints, l90id);
        IF jr90exc # NIL THEN RETURN END;
        l90property := jm90substring9019090hI9090cString(l90type, jm90length9009090h9090cString(jr90str("Physics2::")));
        IF jr90exc # NIL THEN RETURN END;
        jm90setAwake9019090hZ9090cBody(jm90getBodyA9009090h9090cJoint(l90joint), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setAwake9019090hZ9090cBody(jm90getBodyB9009090h9090cJoint(l90joint), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90startsWith9019090hT9090cString(l90property, jr90str("Enable")) THEN
            l90enabled := GDPhysicsJoints9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90data, 3));
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90RevoluteJoint(l90joint) THEN
                IF jm90equals9019090hT9090cString(l90property, jr90str("EnableRevoluteJointLimits")) THEN
                    jm90enableLimit9019090hZ9090cRevoluteJoint((jcast90RevoluteJoint(l90joint)), l90enabled);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF jm90equals9019090hT9090cString(l90property, jr90str("EnableRevoluteJointMotor")) THEN
                    jm90enableMotor9019090hZ9090cRevoluteJoint((jcast90RevoluteJoint(l90joint)), l90enabled);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jisa90PrismaticJoint(l90joint) THEN
                IF jm90equals9019090hT9090cString(l90property, jr90str("EnablePrismaticJointLimits")) THEN
                    jm90enableLimit9019090hZ9090cPrismaticJoint((jcast90PrismaticJoint(l90joint)), l90enabled);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF jm90equals9019090hT9090cString(l90property, jr90str("EnablePrismaticJointMotor")) THEN
                    jm90enableMotor9019090hZ9090cPrismaticJoint((jcast90PrismaticJoint(l90joint)), l90enabled);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jisa90WheelJoint(l90joint) & jm90equals9019090hT9090cString(l90property, jr90str("EnableWheelJointMotor"))) THEN
                jm90enableMotor9019090hZ9090cWheelJoint((jcast90WheelJoint(l90joint)), l90enabled);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("RevoluteJointLimits")) & jisa90RevoluteJoint(l90joint)) THEN
            l90lower := jr90d2f(Math9090s90toRadians9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 3)));
            IF jr90exc # NIL THEN RETURN END;
            l90upper := jr90d2f(Math9090s90toRadians9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 4)));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90lower <= l90upper) THEN
                jm90setLimits9029090hFF9090cRevoluteJoint((jcast90RevoluteJoint(l90joint)), l90lower, l90upper);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("PrismaticJointLimits")) & jisa90PrismaticJoint(l90joint)) THEN
            l90lower := (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 3)) / this.f90scale);
            IF jr90exc # NIL THEN RETURN END;
            l90upper := (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 4)) / this.f90scale);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90lower <= l90upper) THEN
                jm90setLimits9029090hFF9090cPrismaticJoint((jcast90PrismaticJoint(l90joint)), l90lower, l90upper);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jm90containsKey9019090hO9090cIdentityHashMap(this.f90drives, l90joint) THEN
            l90drive := jm90get9019090hO9090cIdentityHashMap(this.f90drives, l90joint);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(l90property, jr90str("MotorJointOffset")) THEN
                jm90setXY9029090hFF9090cVec2(jgetf90offset9090cDrive(l90drive), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 3)) / this.f90scale), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 4)) / this.f90scale));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90value := jr90d2f(jm90speedValue9029090hDI9090cGDInstruction(l90data, GDPhysicsWorld9090u90jointValue9029090hTI(this.jself, l90property, l90id), 3));
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90equals9019090hT9090cString(l90property, jr90str("MotorJointMaxForce")) & (l90value >= jr90d2f(jr90d(0.0E0)))) THEN
                    jr90setget(jgetf90force9090cDrive(l90drive), l90value);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF (jm90equals9019090hT9090cString(l90property, jr90str("MotorJointMaxTorque")) & (l90value >= jr90d2f(jr90d(0.0E0)))) THEN
                    jr90setget(jgetf90torque9090cDrive(l90drive), l90value);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF ((jm90equals9019090hT9090cString(l90property, jr90str("MotorJointCorrectionFactor")) & (l90value >= jr90d2f(jr90d(0.0E0)))) & (l90value <= jr90d2f(jr90d(1.0E0)))) THEN
                    jr90setget(jgetf90correction9090cDrive(l90drive), l90value);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF jm90equals9019090hT9090cString(l90property, jr90str("MotorJointAngularOffset")) THEN
                    jr90setget(jgetf90angle9090cDrive(l90drive), jr90d2f(Math9090s90toRadians9019090hF(l90value)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDPhysicsJointSettings9090s90update9049090hOTDF(l90joint, l90property, jm90speedValue9029090hDI9090cGDInstruction(l90data, GDPhysicsWorld9090u90jointValue9029090hTI(this.jself, l90property, l90id), 3), this.f90scale);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90adjustJoint9029090pTO90rV;
(*jparams GDPhysicsWorld__m_add_1__pO_rI Joint*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90add9019090pO90rI*(l90joint: Object): INTEGER;
  VAR
    l90id: INTEGER;
BEGIN
        l90id := jr90preincI(this.f90sequence);
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90put9029090hIO9090cHashMap(this.f90joints, l90id, l90joint);
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90setAwake9019090hZ9090cBody(jm90getBodyB9009090h9090cJoint(l90joint), TRUE);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90id;
    RETURN 0;
END m90add9019090pO90rI;
(*jparams GDPhysicsWorld__m_mouse_6__pODDDDD_rI GDGameLayer,_,_,_,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90mouse9069090pODDDDD90rI*(l90layer: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90force90j1: LONGREAL; l90frequency: LONGREAL; l90damping: LONGREAL): INTEGER;
  VAR
    l90joint90j1: Object;
  PROCEDURE jif90N1199200(): REAL;
  BEGIN
    IF (l90frequency > jr90d(0.0D0)) THEN RETURN jr90d2f(l90frequency) ELSE RETURN 1 END;
  END jif90N1199200;
BEGIN
        l90joint90j1 := MouseJointDef9090new9009090h();
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90bodyA9090cMouseJointDef(l90joint90j1), this.f90fixed);
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90bodyB9090cMouseJointDef(l90joint90j1), jgetf90body9090cGDPhysicsWorld90Entry(GDPhysicsWorld9090u90attach9029090hOT(this.jself, l90layer, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90set9019090hO9090cVec2(jgetf90target9090cMouseJointDef(l90joint90j1), GDPhysicsWorld9090u90point9029090hDD(this.jself, l90x90j1, l90y90j1));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90maxForce9090cMouseJointDef(l90joint90j1), jr90d2f(Math9090s90max9029090hID(0, l90force90j1)));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90frequencyHz9090cMouseJointDef(l90joint90j1), jif90N1199200());
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90dampingRatio9090cMouseJointDef(l90joint90j1), jr90d2f(Math9090s90max9029090hID(0, l90damping)));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN GDPhysicsWorld9090u90add9019090hO(this.jself, jm90createJoint9019090hO9090cWorld(this.f90world, l90joint90j1));
    RETURN 0;
END m90mouse9069090pODDDDD90rI;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90target9039090pIDD90rV*(l90id: INTEGER; l90x90j1: LONGREAL; l90y90j1: LONGREAL);
BEGIN
        IF jisa90MouseJoint(jm90get9019090hI9090cHashMap(this.f90joints, l90id)) THEN
            jm90setTarget9019090hO9090cMouseJoint((jcast90MouseJoint(jm90get9019090hI9090cHashMap(this.f90joints, l90id))), GDPhysicsWorld9090u90point9029090hDD(this.jself, l90x90j1, l90y90j1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90target9039090pIDD90rV;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90remove9019090pI90rV*(l90id: INTEGER);
  VAR
    l90joint: Object;
BEGIN
        IF jm90containsKey9019090hI9090cHashMap(this.f90joints, l90id) THEN
            l90joint := jm90remove9019090hI9090cHashMap(this.f90joints, l90id);
            IF jr90exc # NIL THEN RETURN END;
            jm90remove9019090hO9090cIdentityHashMap(this.f90drives, l90joint);
            IF jr90exc # NIL THEN RETURN END;
            jm90destroyJoint9019090hO9090cWorld(this.f90world, l90joint);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90remove9019090pI90rV;
(*jparams GDPhysicsWorld__m_pivot_10__pODDZDDDZDD_rI GDGameLayer,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90pivot90109090pODDZDDDZDD90rI*(l90layer: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90limit: BOOLEAN; l90reference: LONGREAL; l90lower90j1: LONGREAL; l90upper90j1: LONGREAL; l90motor: BOOLEAN; l90speed90j1: LONGREAL; l90torque90j1: LONGREAL): INTEGER;
  VAR
    l90joint90j2: Object;
BEGIN
        l90joint90j2 := RevoluteJointDef9090new9009090h();
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90initialize9039090hOOO9090cRevoluteJointDef(l90joint90j2, this.f90fixed, jgetf90body9090cGDPhysicsWorld90Entry(GDPhysicsWorld9090u90attach9029090hOT(this.jself, l90layer, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))), GDPhysicsWorld9090u90point9029090hDD(this.jself, l90x90j1, l90y90j1));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90referenceAngle9090cRevoluteJointDef(l90joint90j2), jr90d2f(Math9090s90toRadians9019090hD(l90reference)));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90enableLimit9090cRevoluteJointDef(l90joint90j2), l90limit);
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90lowerAngle9090cRevoluteJointDef(l90joint90j2), jr90d2f(Math9090s90toRadians9019090hD(l90lower90j1)));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90upperAngle9090cRevoluteJointDef(l90joint90j2), jr90d2f(Math9090s90toRadians9019090hD(l90upper90j1)));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90enableMotor9090cRevoluteJointDef(l90joint90j2), l90motor);
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90motorSpeed9090cRevoluteJointDef(l90joint90j2), jr90d2f(Math9090s90toRadians9019090hD(l90speed90j1)));
        IF jr90exc # NIL THEN RETURN 0 END;
        jr90setget(jgetf90maxMotorTorque9090cRevoluteJointDef(l90joint90j2), jr90d2f(l90torque90j1));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN GDPhysicsWorld9090u90add9019090hO(this.jself, jm90createJoint9019090hO9090cWorld(this.f90world, l90joint90j2));
    RETURN 0;
END m90pivot90109090pODDZDDDZDD90rI;
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90reactionForce9019090pI90rD*(l90id: INTEGER): LONGREAL;
  VAR
    l90force90j2: Object;
BEGIN
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90joints, l90id)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90force90j2 := Vec29090new9009090h();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jm90getReactionForce9029090hIO9090cJoint(jm90get9019090hI9090cHashMap(this.f90joints, l90id), 60, l90force90j2);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90d(jm90length9009090h9090cVec2(l90force90j2));
    RETURN 0.0D0;
END m90reactionForce9019090pI90rD;
(*jparams GDPhysicsWorld__m_body_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90body9019090pO90rO*(l90layer: Object): Object;
BEGIN
        RETURN jgetf90body9090cGDPhysicsWorld90Entry(GDPhysicsWorld9090u90attach9029090hOT(this.jself, l90layer, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
    RETURN NIL;
END m90body9019090pO90rO;
(*jparams GDPhysicsWorld__m_stationary_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90stationary9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (jm90getType9009090h9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer)) = BodyType9090sget90STATIC());
    RETURN FALSE;
END m90stationary9019090pO90rZ;
(*jparams GDPhysicsWorld__m_stationaryMode_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90stationaryMode9019090pO90rV*(l90layer: Object);
BEGIN
        jm90setType9019090hO9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer), BodyType9090sget90STATIC());
        IF jr90exc # NIL THEN RETURN END;
END m90stationaryMode9019090pO90rV;
(*jparams GDPhysicsWorld__m_fixedRotation_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90fixedRotation9029090pOZ90rV*(l90layer: Object; l90fixed90j1: BOOLEAN);
  VAR
    l90body90j1: Object;
BEGIN
        l90body90j1 := GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90isFixedRotation9009090h9090cBody(l90body90j1) # l90fixed90j1) THEN
            IF l90fixed90j1 THEN
                jm90setAngularVelocity9019090hI9090cBody(l90body90j1, 0);
                IF jr90exc # NIL THEN RETURN END;
            END;
            jm90setFixedRotation9019090hZ9090cBody(l90body90j1, l90fixed90j1);
            IF jr90exc # NIL THEN RETURN END;
            jm90setAwake9019090hZ9090cBody(l90body90j1, TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90fixedRotation9029090pOZ90rV;
(*jparams GDPhysicsWorld__m_resizeCircle_2__pOI_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90resizeCircle9029090pOI90rV*(l90layer: Object; l90diameter: INTEGER);
  VAR
    l90entry: Object;
    l90circle90j1: Object;
BEGIN
        l90entry := jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90entry = NIL) OR (~jgetf90circle9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(l90entry)))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90circle90j1 := CircleShape9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90set9019090hO9090cVec2(jgetf90m90p9090cCircleShape(l90circle90j1), GDPhysicsWorld9090u90point9029090hDD(this.jself, jgetf90offsetX9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(l90entry)), jgetf90offsetY9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(l90entry))));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90m90radius9090cCircleShape(l90circle90j1), jr90d2f(((Math9090s90max9029090hDD(0.1D0, (jr90d(jr90d(l90diameter)) * 0.5D0)) / this.f90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90shape9090cFixtureDef(jgetf90fixture9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(l90entry))), l90circle90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90destroyFixture9019090hO9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), jm90getFixtureList9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry)));
        IF jr90exc # NIL THEN RETURN END;
        jm90createFixture9019090hO9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), jgetf90fixture9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(l90entry)));
        IF jr90exc # NIL THEN RETURN END;
        jm90setTransform9029090hOF9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), GDPhysicsWorld9090u90center9019090hO(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer)), jm90getAngle9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry)));
        IF jr90exc # NIL THEN RETURN END;
END m90resizeCircle9029090pOI90rV;
(*jparams GDPhysicsWorld__m_velocity_2__pOZ_rD GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90velocity9029090pOZ90rD*(l90layer: Object; l90velocityX: BOOLEAN): LONGREAL;
  VAR
    l90v: Object;
  PROCEDURE jif90N122266(): REAL;
  BEGIN
    IF l90velocityX THEN RETURN jgetf90x9090cVec2(l90v) ELSE RETURN jgetf90y9090cVec2(l90v) END;
  END jif90N122266;
BEGIN
        l90v := jm90getLinearVelocity9009090h9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90d(((jif90N122266()) * this.f90scale));
    RETURN 0.0D0;
END m90velocity9029090pOZ90rD;
(*jparams GDPhysicsWorld__m_velocity_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90velocity9039090pODD90rV*(l90layer: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL);
  VAR
    l90body90j1: Object;
BEGIN
        l90body90j1 := GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jm90setLinearVelocity9019090hO9090cBody(l90body90j1, GDPhysicsWorld9090u90point9029090hDD(this.jself, l90x90j1, l90y90j1));
        IF jr90exc # NIL THEN RETURN END;
        jm90setAwake9019090hZ9090cBody(l90body90j1, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90velocity9039090pODD90rV;
(*jparams GDPhysicsWorld__m_damping_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90damping9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jr90d(jm90getLinearDamping9009090h9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer)));
    RETURN 0.0D0;
END m90damping9019090pO90rD;
(*jparams GDPhysicsWorld__m_damping_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90damping9029090pOD90rV*(l90layer: Object; l90value90j1: LONGREAL);
BEGIN
        jm90setLinearDamping9019090hF9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer), jr90d2f(Math9090s90max9029090hID(0, l90value90j1)));
        IF jr90exc # NIL THEN RETURN END;
END m90damping9029090pOD90rV;
(*jparams GDPhysicsWorld__m_torque_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90torque9029090pOD90rV*(l90layer: Object; l90value90j1: LONGREAL);
BEGIN
        jm90applyTorque9019090hF9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer), jr90d2f(l90value90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90torque9029090pOD90rV;
(*jparams GDPhysicsWorld__m_dragging_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90dragging9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer) & (jgetf90dragId9090cGDPhysicsWorld90Entry(jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) > 0));
    RETURN FALSE;
END m90dragging9019090pO90rZ;
(*jparams GDPhysicsWorld__m_release_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90release9019090pO90rV*(l90layer: Object);
  VAR
    l90entry: Object;
BEGIN
        IF GDPhysicsWorld9090u90dragging9019090hO(this.jself, l90layer) THEN
            l90entry := jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            GDPhysicsWorld9090u90remove9019090hI(this.jself, jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90release9019090pO90rV;
(*jparams GDPhysicsWorld__m_dragButton_2__pOT_rV GDGameLayer,String*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90dragButton9029090pOT90rV*(l90layer: Object; l90name: Object);
BEGIN
        IF jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer) THEN
            jr90setget(jgetf90button9090cGDPhysicsWorld90Config(jgetf90config9090cGDPhysicsWorld90Entry(jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer))), l90name);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90dragButton9029090pOT90rV;
(*jparams GDPhysicsWorld__m_dragSetting_3__pOTD_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90dragSetting9039090pOTD90rV*(l90layer: Object; l90property: Object; l90value90j1: LONGREAL);
  VAR
    l90config: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90config := jgetf90config9090cGDPhysicsWorld90Entry(jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equals9019090hT9090cString(jr90str("SetMaxForce"), l90property) THEN
            jr90setget(jgetf90force9090cGDPhysicsWorld90Config(l90config), l90value90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equals9019090hT9090cString(jr90str("SetFrequency"), l90property) THEN
            jr90setget(jgetf90frequency9090cGDPhysicsWorld90Config(l90config), l90value90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equals9019090hT9090cString(jr90str("SetDamping"), l90property) THEN
            jr90setget(jgetf90damping9090cGDPhysicsWorld90Config(l90config), l90value90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90dragSetting9039090pOTD90rV;
(*jparams GDPhysicsWorld__m_mass_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90mass9019090pO90rD*(l90layer: Object): LONGREAL;
  VAR
    l90body90j1: Object;
BEGIN
        IF ((~jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) & (~jm90containsKey9019090hT9090cHashMap(this.f90templates, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90body90j1 := GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jm90setAwake9019090hZ9090cBody(l90body90j1, TRUE);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90d(jm90getMass9009090h9090cBody(l90body90j1));
    RETURN 0.0D0;
END m90mass9019090pO90rD;
(*jparams GDPhysicsWorld__m_massCenter_2__pOZ_rD GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90massCenter9029090pOZ90rD*(l90layer: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90center: Object;
  PROCEDURE ^ jif90N124232(): LONGREAL;
  PROCEDURE ^ jif90N124370(): REAL;
  PROCEDURE jif90N124232(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N124232;
  PROCEDURE jif90N124370(): REAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90x9090cVec2(l90center) ELSE RETURN jgetf90y9090cVec2(l90center) END;
  END jif90N124370;
BEGIN
        IF ((~jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) & (~jm90containsKey9019090hT9090cHashMap(this.f90templates, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))) THEN
            RETURN jr90d(jif90N124232());
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90center := jm90getWorldCenter9009090h9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90d(((jif90N124370()) * this.f90scale));
    RETURN 0.0D0;
END m90massCenter9029090pOZ90rD;
(*jparams GDPhysicsWorld__m_impulseToward_6__pODDDDD_rV GDGameLayer,_,_,_,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90impulseToward9069090pODDDDD90rV*(l90layer: Object; l90magnitude: LONGREAL; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90px: LONGREAL; l90py: LONGREAL);
  VAR
    l90position: Object;
    l90angle90j1: LONGREAL;
BEGIN
        l90position := jm90getPosition9009090h9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer));
        IF jr90exc # NIL THEN RETURN END;
        l90angle90j1 := Math9090s90atan29029090hDD(((l90y90j1 / jr90d(this.f90scale)) - jr90d(jgetf90y9090cVec2(l90position))), ((l90x90j1 / jr90d(this.f90scale)) - jr90d(jgetf90x9090cVec2(l90position))));
        IF jr90exc # NIL THEN RETURN END;
        GDPhysicsWorld9090u90impulseAt9059090hODDDD(this.jself, l90layer, (l90magnitude * Math9090s90cos9019090hD(l90angle90j1)), (l90magnitude * Math9090s90sin9019090hD(l90angle90j1)), l90px, l90py);
        IF jr90exc # NIL THEN RETURN END;
END m90impulseToward9069090pODDDDD90rV;
(*jparams GDPhysicsWorld__m_impulseAt_5__pODDDD_rV GDGameLayer,_,_,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90impulseAt9059090pODDDD90rV*(l90layer: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90px: LONGREAL; l90py: LONGREAL);
BEGIN
        jm90applyLinearImpulse9029090hOO9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer), Vec29090s90of9029090hFF(jr90d2f(l90x90j1), jr90d2f(l90y90j1)), GDPhysicsWorld9090u90point9029090hDD(this.jself, l90px, l90py));
        IF jr90exc # NIL THEN RETURN END;
END m90impulseAt9059090pODDDD90rV;
(*jparams GDPhysicsWorld__m_forceAt_5__pODDDD_rV GDGameLayer,_,_,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90forceAt9059090pODDDD90rV*(l90layer: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90px: LONGREAL; l90py: LONGREAL);
BEGIN
        jm90applyForce9029090hOO9090cBody(GDPhysicsWorld9090u90body9019090hO(this.jself, l90layer), Vec29090s90of9029090hFF(jr90d2f(l90x90j1), jr90d2f(l90y90j1)), GDPhysicsWorld9090u90point9029090hDD(this.jself, l90px, l90py));
        IF jr90exc # NIL THEN RETURN END;
END m90forceAt9059090pODDDD90rV;
(*jparams GDPhysicsWorld__m_dynamic_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90dynamic9019090pO90rV*(l90layer: Object);
BEGIN
        jm90setType9019090hO9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(GDPhysicsWorld9090u90attach9029090hOT(this.jself, l90layer, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))), BodyType9090sget90DYNAMIC());
        IF jr90exc # NIL THEN RETURN END;
END m90dynamic9019090pO90rV;
(*jparams GDPhysicsWorld__m_force_6__pODDDDD_rV GDGameLayer,_,_,_,_,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90force9069090pODDDDD90rV*(l90layer: Object; l90strength: LONGREAL; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90px: LONGREAL; l90py: LONGREAL);
  VAR
    l90body90j1: Object;
    l90direction: Object;
BEGIN
        l90body90j1 := jgetf90body9090cGDPhysicsWorld90Entry(GDPhysicsWorld9090u90attach9029090hOT(this.jself, l90layer, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
        IF jr90exc # NIL THEN RETURN END;
        l90direction := jm90sub9019090hO9090cVec2(GDPhysicsWorld9090u90point9029090hDD(this.jself, l90x90j1, l90y90j1), jm90getPosition9009090h9090cBody(l90body90j1));
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90normalize9009090h9090cVec2(l90direction) > jr90d2f(jr90d(0.0E0))) THEN
            jm90applyForce9029090hOO9090cBody(l90body90j1, jm90mulLocal9019090hF9090cVec2(l90direction, jr90d2f(l90strength)), GDPhysicsWorld9090u90point9029090hDD(this.jself, l90px, l90py));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90force9069090pODDDDD90rV;
(*jparams GDPhysicsWorld__m_touching_3__pOOZ_rZ GDGameLayer,ArrayList,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90touching9039090pOOZ90rZ*(l90layer: Object; l90others: Object; l90started: BOOLEAN): BOOLEAN;
  VAR
    l90other: Object;
    jfi90N126028: INTEGER;
    jfit90N126028: Object;
BEGIN
        jfit90N126028 := jm90iterator9009090h(l90others);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N126028 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N126028) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90other := jm90next9009090h9090cIterator(jfit90N126028);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF GDPhysicsWorld9090u90touching9039090hOOZ(this.jself, l90layer, l90other, l90started) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90touching9039090pOOZ90rZ;
(*jparams GDPhysicsWorld__m_b_touching_3__pOOZ_rZ GDGameLayer,GDGameLayer,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90b90touching9039090pOOZ90rZ*(l90layer: Object; l90other: Object; l90started: BOOLEAN): BOOLEAN;
  VAR
    l90entry: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90layer)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90entry := jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jgetf90trackingContacts9090cGDPhysicsWorld90Entry(l90entry)) THEN
            jr90setget(jgetf90trackingContacts9090cGDPhysicsWorld90Entry(l90entry), TRUE);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90sample9019090hO9090cGDPhysicsContacts(jgetf90contacts9090cGDPhysicsWorld90Entry(l90entry), jgetf90body9090cGDPhysicsWorld90Entry(l90entry));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90other) & jm90touching9029090hUZ9090cGDPhysicsContacts(jgetf90contacts9090cGDPhysicsWorld90Entry(l90entry), jgetf90body9090cGDPhysicsWorld90Entry(jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90other)), l90started));
    RETURN FALSE;
END m90b90touching9039090pOOZ90rZ;
(*jparams GDPhysicsWorld__m_step_2__pOJ_rV GDInstructionState,_*)
PROCEDURE (VAR this: GDPhysicsWorldDesc) m90step9029090pOJ90rV*(l90state: Object; l90elapsed: LONGINT);
  VAR
    l90it: Object;
    l90layer: Object;
    l90entry: Object;
    l90anyType: Object;
    l90moved: BOOLEAN;
    l90position: Object;
    l90joints90j1: Object;
    l90joint: Object;
    l90config: Object;
    l90active: BOOLEAN;
    l90seconds: REAL;
    l90steps: INTEGER;
    l90frameIndex: INTEGER;
    l90target90j1: Object;
    l90focus: Object;
    l90util: Object;
    l90camera: Object;
    jfi90N1299481: INTEGER;
    jfit90N1299481: Object;
    jfi90N1299740: INTEGER;
    jfit90N1299740: Object;
    jfi90N130012: INTEGER;
    jfit90N130012: Object;
    jfi90N130200: INTEGER;
    jfit90N130200: Object;
    jfi90N1310799: INTEGER;
    jfit90N1310799: Object;
  PROCEDURE jif90N127242(): Object;
  BEGIN
    IF l90moved THEN RETURN GDPhysicsWorld9090u90center9019090hO(this.jself, l90anyType) ELSE RETURN jm90getPosition9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry)) END;
  END jif90N127242;
BEGIN
        jm90clear9009090h9090cArrayList(this.f90contactQueries);
        IF jr90exc # NIL THEN RETURN END;
        l90it := jm90iterator9009090h(jm90keySet9009090h9090cIdentityHashMap(this.f90bodies));
        IF jr90exc # NIL THEN RETURN END;
        LOOP
            IF ~(jm90hasNext9009090h9090cIterator(l90it)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jm90next9009090h9090cIterator(l90it);
            IF jr90exc # NIL THEN RETURN END;
            l90entry := jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            IF ((jgetf90seen9090cGDPhysicsWorld90Entry(l90entry) = this.f90frame) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90layer))) THEN
                l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                l90moved := ((((jgetf90x9090cGDPhysicsWorld90Entry(l90entry) # jm90X9009090h9090cGDObject(l90anyType)) OR (jgetf90y9090cGDPhysicsWorld90Entry(l90entry) # jm90Y9009090h9090cGDObject(l90anyType)))) & (jm90speed9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(l90state), l90layer) > jr90d(0.0D0)));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90moved OR (jgetf90angle9090cGDPhysicsWorld90Entry(l90entry) # jm90Angle9009090h9090cGDObject(l90anyType))) THEN
                    l90position := jif90N127242();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setTransform9029090hOF9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), l90position, jr90d2f(Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(l90anyType))));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setAwake9019090hZ9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), TRUE);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((jgetf90seen9090cGDPhysicsWorld90Entry(l90entry) # this.f90frame) OR jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) THEN
                l90joints90j1 := jm90iterator9009090h9090cCollection(jm90values9009090h9090cHashMap(this.f90joints));
                IF jr90exc # NIL THEN RETURN END;
                WHILE jm90hasNext9009090h9090cIterator(l90joints90j1) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90joint := jm90next9009090h9090cIterator(l90joints90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((jm90getBodyB9009090h9090cJoint(l90joint) = jgetf90body9090cGDPhysicsWorld90Entry(l90entry)) OR (jm90getBodyA9009090h9090cJoint(l90joint) = jgetf90body9090cGDPhysicsWorld90Entry(l90entry))) THEN
                        jm90remove9019090hO9090cIdentityHashMap(this.f90drives, l90joint);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90remove9009090h9090cIterator(l90joints90j1);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90destroyBody9019090hO9090cWorld(this.f90world, jgetf90body9090cGDPhysicsWorld90Entry(l90entry));
                IF jr90exc # NIL THEN RETURN END;
                jm90remove9009090h9090cIterator(l90it);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90config := jgetf90config9090cGDPhysicsWorld90Entry(l90entry);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90length9009090h9090cString(jgetf90activationName9090cGDPhysicsWorld90Config(l90config)) > 0) THEN
                l90active := jm90enabled9029090hOT9090cGDInstructionState(l90state, l90layer, jgetf90activationName9090cGDPhysicsWorld90Config(l90config));
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90isActive9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry)) # l90active) THEN
                    IF l90active THEN
                        jm90setTransform9029090hOF9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), GDPhysicsWorld9090u90center9019090hO(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2f(Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setAwake9019090hZ9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), TRUE);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    jm90setActive9019090hZ9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry), l90active);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (~l90active) THEN
                    IF (jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry) > 0) THEN
                        GDPhysicsWorld9090u90remove9019090hI(this.jself, jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry));
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry), 0);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jm90begin9019090hO9090cGDPhysicsContacts(jgetf90contacts9090cGDPhysicsWorld90Entry(l90entry), jgetf90body9090cGDPhysicsWorld90Entry(l90entry));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jgetf90trackingContacts9090cGDPhysicsWorld90Entry(l90entry) THEN
                jm90add9019090hO9090cArrayList(this.f90contactQueries, l90entry);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~jgetf90draggable9090cGDPhysicsWorld90Config(l90config)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (((jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry) = 0) & jgetf90touchStarted9090cGDInstructionState(l90state)) & jm90pointerDown9019090hT9090cGDInstructionState(l90state, jgetf90button9090cGDPhysicsWorld90Config(l90config))) THEN
                jr90setget(jgetf90dragPointer9090cGDPhysicsWorld90Entry(l90entry), jm90physicsPress9019090hO9090cGDInstructionState(l90state, l90layer));
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90dragPointer9090cGDPhysicsWorld90Entry(l90entry) # GDInstructionState9090sget90NO90PHYSICS90POINTER()) THEN
                    jr90setget(jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry), GDPhysicsWorld9090u90mouse9069090hODDDDD(this.jself, l90layer, jm90physicsPointer9049090hOIZZ9090cGDInstructionState(l90state, l90layer, jgetf90dragPointer9090cGDPhysicsWorld90Entry(l90entry), TRUE, TRUE), jm90physicsPointer9049090hOIZZ9090cGDInstructionState(l90state, l90layer, jgetf90dragPointer9090cGDPhysicsWorld90Entry(l90entry), TRUE, FALSE), jgetf90force9090cGDPhysicsWorld90Config(l90config), jgetf90frequency9090cGDPhysicsWorld90Config(l90config), jgetf90damping9090cGDPhysicsWorld90Config(l90config)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry) > 0) THEN
                IF (jm90pointerDown9019090hT9090cGDInstructionState(l90state, jgetf90button9090cGDPhysicsWorld90Config(l90config)) & jm90physicsHeld9019090hI9090cGDInstructionState(l90state, jgetf90dragPointer9090cGDPhysicsWorld90Entry(l90entry))) THEN
                    GDPhysicsWorld9090u90target9039090hIDD(this.jself, jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry), jm90physicsPointer9049090hOIZZ9090cGDInstructionState(l90state, l90layer, jgetf90dragPointer9090cGDPhysicsWorld90Entry(l90entry), FALSE, TRUE), jm90physicsPointer9049090hOIZZ9090cGDInstructionState(l90state, l90layer, jgetf90dragPointer9090cGDPhysicsWorld90Entry(l90entry), FALSE, FALSE));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    GDPhysicsWorld9090u90remove9019090hI(this.jself, jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90dragId9090cGDPhysicsWorld90Entry(l90entry), 0);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
        IF (l90elapsed <= 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90rate = jr90d(0.0D0)) THEN
            jm90clearForces9009090h9090cWorld(this.f90world);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90seconds := jr90d2f((((jr90d(Math9090s90min9029090hIJ(100, l90elapsed)) * this.f90rate) / jr90d(1000))));
        IF jr90exc # NIL THEN RETURN END;
        jfit90N1299481 := jm90iterator9009090h(this.f90contactQueries);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N1299481 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1299481) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90entry := jm90next9009090h9090cIterator(jfit90N1299481);
            IF jr90exc # NIL THEN RETURN END;
            jm90begin9019090hO9090cGDPhysicsContacts(jgetf90contacts9090cGDPhysicsWorld90Entry(l90entry), jgetf90body9090cGDPhysicsWorld90Entry(l90entry));
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90steps := Math9090s90min9029090hII(60, Math9090s90max9029090hII(1, jr90d2i(Math9090s90ceil9019090hF((l90seconds * jr90d2f(jr90d(60.0E0)))))));
        IF jr90exc # NIL THEN RETURN END;
        l90frameIndex := 0;
        WHILE (l90frameIndex < l90steps) DO
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cIdentityHashMap(this.f90drives)) THEN
                jfit90N1299740 := jm90iterator9009090h(jm90keySet9009090h9090cIdentityHashMap(this.f90drives));
                IF jr90exc # NIL THEN RETURN END;
                jfi90N1299740 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N1299740) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90joint := jm90next9009090h9090cIterator(jfit90N1299740);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90step9029090hOF9090cDrive(jm90get9019090hO9090cIdentityHashMap(this.f90drives, l90joint), l90joint, (l90seconds / jr90d2f(jr90d(jr90d2f(l90steps)))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90seconds > jr90d2f(jr90d(0.0E0))) THEN
                this.f90inverseStep := (jr90d2f(jr90d(jr90d2f(l90steps))) / l90seconds);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90step9049090hOFII9090cGDPhysicsPool(this.f90pool, this.f90world, (l90seconds / jr90d2f(jr90d(jr90d2f(l90steps)))), 8, 4);
            IF jr90exc # NIL THEN RETURN END;
            jfit90N130012 := jm90iterator9009090h(this.f90contactQueries);
            IF jr90exc # NIL THEN RETURN END;
            jfi90N130012 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N130012) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90entry := jm90next9009090h9090cIterator(jfit90N130012);
                IF jr90exc # NIL THEN RETURN END;
                jm90sample9019090hO9090cGDPhysicsContacts(jgetf90contacts9090cGDPhysicsWorld90Entry(l90entry), jgetf90body9090cGDPhysicsWorld90Entry(l90entry));
                IF jr90exc # NIL THEN RETURN END;
            END;
            l90frameIndex := l90frameIndex + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clearForces9009090h9090cWorld(this.f90world);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N130200 := jm90iterator9009090h(jm90keySet9009090h9090cIdentityHashMap(this.f90bodies));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N130200 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N130200) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N130200);
                IF jr90exc # NIL THEN RETURN END;
            l90entry := jm90get9019090hO9090cIdentityHashMap(this.f90bodies, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            IF ((~jm90isActive9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry))) OR (jm90getType9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry)) = BodyType9090sget90STATIC())) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            l90position := jm90getPosition9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90x9090cGDPhysicsWorld90Entry(l90entry), Math9090s90round9019090hF(((jgetf90x9090cVec2(l90position) * this.f90scale) - (jr90d2f(jr90d(jr90d2f(jgetf90width9090cGDObject(l90anyType)))) * 0.5E0))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90y9090cGDPhysicsWorld90Entry(l90entry), Math9090s90round9019090hF(((jgetf90y9090cVec2(l90position) * this.f90scale) - (jr90d2f(jr90d(jr90d2f(jgetf90height9090cGDObject(l90anyType)))) * 0.5E0))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90angle9090cGDPhysicsWorld90Entry(l90entry), jr90i16(jr90l2i(Math9090s90round9019090hD(jr90drem(Math9090s90toDegrees9019090hF(jm90getAngle9009090h9090cBody(jgetf90body9090cGDPhysicsWorld90Entry(l90entry))), 360.0D0)))));
            IF jr90exc # NIL THEN RETURN END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90layer, jgetf90x9090cGDPhysicsWorld90Entry(l90entry), jgetf90y9090cGDPhysicsWorld90Entry(l90entry), jm90getZP9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90angle9090cGDPhysicsWorld90Entry(l90entry) # jm90Angle9009090h9090cGDObject(l90anyType)) THEN
                jm90setAngle9029090hIO9090cGDObject(l90anyType, jgetf90angle9090cGDPhysicsWorld90Entry(l90entry), l90layer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hJ9090cGDGameLayer(l90layer, l90elapsed);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90angle9090cGDPhysicsWorld90Entry(l90entry), jm90Angle9009090h9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
        jfit90N1310799 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90cameraTargets));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N1310799 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1310799) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90camera := jm90next9009090h9090cIterator(jfit90N1310799);
            IF jr90exc # NIL THEN RETURN END;
            l90target90j1 := jm90get9019090hT9090cHashMap(this.f90cameraTargets, l90camera);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90containsKey9019090hO9090cIdentityHashMap(this.f90bodies, l90target90j1) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90target90j1))) THEN
                l90focus := jgetf90gdObject9090cGDGameLayer(l90target90j1);
                IF jr90exc # NIL THEN RETURN END;
                l90util := GDUtil9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90centerWorldView9039090hTII9090cGDInstructionState(l90state, l90camera, ((jm90X9009090h9090cGDObject(l90focus) + jr90idiv(jgetf90width9090cGDObject(l90focus), 2)) - jr90idiv(jm90SceneWindowWidth9009090h9090cGDUtil(l90util), 2)), ((jm90Y9009090h9090cGDObject(l90focus) + jr90idiv(jgetf90height9090cGDObject(l90focus), 2)) - jr90idiv(jm90SceneWindowHeight9009090h9090cGDUtil(l90util), 2)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90clear9009090h9090cHashMap(this.f90cameraTargets);
        IF jr90exc # NIL THEN RETURN END;
END m90step9029090pOJ90rV;

(*jclass GDPhysicsWorld_Config extends Object*)
(*jouter GDPhysicsWorld_Config GDPhysicsWorld static*)
TYPE
  GDPhysicsWorld90Config* = POINTER TO GDPhysicsWorld90ConfigDesc;
  GDPhysicsWorld90ConfigDesc* = RECORD (ObjectDesc)
    f90activationName*: Object;
    f90body*: Object;
    f90fixture*: Object;
    f90anchors*: Object;
    f90circle*: BOOLEAN;
    f90width*: LONGREAL;
    f90height*: LONGREAL;
    f90offsetX*: LONGREAL;
    f90offsetY*: LONGREAL;
    f90draggable*: BOOLEAN;
    f90button*: Object;
    f90force*: LONGREAL;
    f90frequency*: LONGREAL;
    f90damping*: LONGREAL;
  END;
VAR
  GDPhysicsWorld90Config9090sinit: BOOLEAN;
PROCEDURE GDPhysicsWorld90Config9090clinit*();
BEGIN
    IF GDPhysicsWorld90Config9090sinit THEN RETURN END;
    GDPhysicsWorld90Config9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld90Config9090clinit;
PROCEDURE GDPhysicsWorld90Config9090initFields*(this: GDPhysicsWorld90Config);
BEGIN
    this.f90activationName := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90body := BodyDef9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90fixture := FixtureDef9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90anchors := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90button := jr90str("Left");
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld90Config9090initFields;
PROCEDURE GDPhysicsWorld90Config9090init9009090p*(this: GDPhysicsWorld90Config);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPhysicsWorld90Config9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld90Config9090init9009090p;
PROCEDURE GDPhysicsWorld90Config9090new9009090p*(): Object;
  VAR this: GDPhysicsWorld90Config;
BEGIN
    GDPhysicsWorld90Config9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPhysicsWorld90Config9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPhysicsWorld90Config9090new9009090p;

(*jclass GDPhysicsWorld_Entry extends Object*)
(*jouter GDPhysicsWorld_Entry GDPhysicsWorld static*)
TYPE
  GDPhysicsWorld90Entry* = POINTER TO GDPhysicsWorld90EntryDesc;
  GDPhysicsWorld90EntryDesc* = RECORD (ObjectDesc)
    f90body*: Object;
    f90config*: Object;
    f90x*: INTEGER;
    f90y*: INTEGER;
    f90angle*: INTEGER;
    f90seen*: INTEGER;
    f90dragId*: INTEGER;
    f90dragPointer*: INTEGER;
    f90trackingContacts*: BOOLEAN;
    f90contacts*: Object;
  END;
VAR
  GDPhysicsWorld90Entry9090sinit: BOOLEAN;
PROCEDURE GDPhysicsWorld90Entry9090clinit*();
BEGIN
    IF GDPhysicsWorld90Entry9090sinit THEN RETURN END;
    GDPhysicsWorld90Entry9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld90Entry9090clinit;
PROCEDURE GDPhysicsWorld90Entry9090initFields*(this: GDPhysicsWorld90Entry);
BEGIN
    this.f90dragPointer := GDInstructionState9090sget90NO90PHYSICS90POINTER();
    IF jr90exc # NIL THEN RETURN END;
    this.f90contacts := GDPhysicsContacts9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld90Entry9090initFields;
PROCEDURE GDPhysicsWorld90Entry9090init9039090pOOO*(this: GDPhysicsWorld90Entry; l90body90j1: Object; l90config: Object; l90anyType: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPhysicsWorld90Entry9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90body := l90body90j1;
            this.f90config := l90config;
            this.f90x := jm90X9009090h9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jm90Y9009090h9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
            this.f90angle := jm90Angle9009090h9090cGDObject(l90anyType);
            IF jr90exc # NIL THEN RETURN END;
END GDPhysicsWorld90Entry9090init9039090pOOO;
PROCEDURE GDPhysicsWorld90Entry9090new9039090pOOO*(l90body90j1: Object; l90config: Object; l90anyType: Object): Object;
  VAR this: GDPhysicsWorld90Entry;
BEGIN
    GDPhysicsWorld90Entry9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPhysicsWorld90Entry9090init9039090pOOO(this, l90body90j1, l90config, l90anyType);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPhysicsWorld90Entry9090new9039090pOOO;

(*jclass Drive extends Object*)
(*jouter Drive GDPhysicsWorld static*)
TYPE
  Drive* = POINTER TO DriveDesc;
  DriveDesc* = RECORD (ObjectDesc)
    f90offset*: Object;
    f90angle*: REAL;
    f90force*: REAL;
    f90torque*: REAL;
    f90correction*: REAL;
  END;
VAR
  Drive9090sinit: BOOLEAN;
PROCEDURE Drive9090clinit*();
BEGIN
    IF Drive9090sinit THEN RETURN END;
    Drive9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Drive9090clinit;
PROCEDURE Drive9090initFields*(this: Drive);
BEGIN
END Drive9090initFields;
PROCEDURE Drive9090init9029090pOF*(this: Drive; l90data: Object; l90scale: REAL);
  PROCEDURE jif90N1116991(): REAL;
  BEGIN
    IF (jm90length9009090h9090cString(jm90p9019090hI9090cGDInstruction(l90data, 8)) = 0) THEN RETURN 0.3E0 ELSE RETURN jr90d2f(Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, jm90n9019090hI9090cGDInstruction(l90data, 8)))) END;
  END jif90N1116991;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Drive9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90offset := Vec29090s90of9029090hFF((jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 3)) / l90scale), (jr90d2f(jm90n9019090hI9090cGDInstruction(l90data, 4)) / l90scale));
            IF jr90exc # NIL THEN RETURN END;
            this.f90angle := jr90d2f(Math9090s90toRadians9019090hD(jm90n9019090hI9090cGDInstruction(l90data, 5)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90force := jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 6)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90torque := jr90d2f(Math9090s90max9029090hID(0, jm90n9019090hI9090cGDInstruction(l90data, 7)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90correction := jif90N1116991();
            IF jr90exc # NIL THEN RETURN END;
END Drive9090init9029090pOF;
PROCEDURE Drive9090new9029090pOF*(l90data: Object; l90scale: REAL): Object;
  VAR this: Drive;
BEGIN
    Drive9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Drive9090init9029090pOF(this, l90data, l90scale);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Drive9090new9029090pOF;
(*jparams Drive__m_step_2__pOF_rV Joint,_*)
PROCEDURE (VAR this: DriveDesc) m90step9029090pOF90rV*(l90joint: Object; l90dt: REAL);
  VAR
    l90a: Object;
    l90b: Object;
    l90target: Object;
    l90error: Object;
    l90desired: Object;
    l90speed: REAL;
    l90arm: REAL;
    l90inverse: REAL;
    l90impulse: Object;
    l90angularInverse: REAL;
    l90delta: REAL;
    l90required: REAL;
    l90impulse90j1: REAL;
BEGIN
            l90a := jm90getBodyA9009090h9090cJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            l90b := jm90getBodyB9009090h9090cJoint(l90joint);
            IF jr90exc # NIL THEN RETURN END;
            l90target := jm90getWorldPoint9019090hO9090cBody(l90a, this.f90offset);
            IF jr90exc # NIL THEN RETURN END;
            l90error := jm90sub9019090hO9090cVec2(l90target, jm90getPosition9009090h9090cBody(l90b));
            IF jr90exc # NIL THEN RETURN END;
            l90desired := jm90subLocal9019090hO9090cVec2(jm90addLocal9019090hO9090cVec2(jm90mulLocal9019090hF9090cVec2(l90error, (this.f90correction / l90dt)), jm90getLinearVelocityFromWorldPoint9019090hO9090cBody(l90a, l90target)), jm90getLinearVelocity9009090h9090cBody(l90b));
            IF jr90exc # NIL THEN RETURN END;
            l90speed := jm90normalize9009090h9090cVec2(l90desired);
            IF jr90exc # NIL THEN RETURN END;
            l90arm := Vec29090s90cross9029090hOO(jm90sub9019090hO9090cVec2(l90target, jm90getWorldCenter9009090h9090cBody(l90a)), l90desired);
            IF jr90exc # NIL THEN RETURN END;
            l90inverse := ((jgetf90m90invMass9090cBody(l90a) + jgetf90m90invMass9090cBody(l90b)) + ((l90arm * l90arm) * jgetf90m90invI9090cBody(l90a)));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90inverse > jr90d2f(jr90d(0.0E0))) & (l90speed > jr90d2f(jr90d(0.0E0)))) THEN
                l90impulse := jm90mulLocal9019090hF9090cVec2(l90desired, Math9090s90min9029090hFF((this.f90force * l90dt), (l90speed / l90inverse)));
                IF jr90exc # NIL THEN RETURN END;
                jm90applyLinearImpulse9029090hOO9090cBody(l90b, l90impulse, jm90getWorldCenter9009090h9090cBody(l90b));
                IF jr90exc # NIL THEN RETURN END;
                jm90applyLinearImpulse9029090hOO9090cBody(l90a, jm90negate9009090h9090cVec2(l90impulse), l90target);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90angularInverse := (jgetf90m90invI9090cBody(l90a) + jgetf90m90invI9090cBody(l90b));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90angularInverse > jr90d2f(jr90d(0.0E0))) THEN
                l90delta := ((jm90getAngle9009090h9090cBody(l90a) + this.f90angle) - jm90getAngle9009090h9090cBody(l90b));
                IF jr90exc # NIL THEN RETURN END;
                l90required := ((((((l90delta * this.f90correction) / l90dt) + jm90getAngularVelocity9009090h9090cBody(l90a)) - jm90getAngularVelocity9009090h9090cBody(l90b))) / l90angularInverse);
                IF jr90exc # NIL THEN RETURN END;
                l90impulse90j1 := Math9090s90max9029090hFF(((-this.f90torque) * l90dt), Math9090s90min9029090hFF((this.f90torque * l90dt), l90required));
                IF jr90exc # NIL THEN RETURN END;
                jm90applyAngularImpulse9019090hF9090cBody(l90b, l90impulse90j1);
                IF jr90exc # NIL THEN RETURN END;
                jm90applyAngularImpulse9019090hF9090cBody(l90a, (-l90impulse90j1));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90step9029090pOF90rV;

