(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDSceneSave extends Object*)
TYPE
  GDSceneSave* = POINTER TO GDSceneSaveDesc;
  GDSceneSaveDesc* = RECORD (ObjectDesc)
    f90settings*: Object;
    f90saveFrame*: LONGINT;
    f90loadFrame*: LONGINT;
    f90lastSave*: LONGINT;
    f90lastLoad*: LONGINT;
    f90saved*: BOOLEAN;
    f90loaded*: BOOLEAN;
  END;
VAR
  GDSceneSave9090sinit: BOOLEAN;
  GDSceneSave9090sv90DEFAULT*: Object;
PROCEDURE GDSceneSave9090sget90DEFAULT*(): Object; BEGIN GDSceneSave9090clinit(); RETURN GDSceneSave9090sv90DEFAULT END GDSceneSave9090sget90DEFAULT;
PROCEDURE GDSceneSave9090sset90DEFAULT*(v: Object): Object; BEGIN GDSceneSave9090clinit(); GDSceneSave9090sv90DEFAULT := v; RETURN v END GDSceneSave9090sset90DEFAULT;
PROCEDURE GDSceneSave9090clinit*();
BEGIN
    IF GDSceneSave9090sinit THEN RETURN END;
    GDSceneSave9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSceneSave9090sv90DEFAULT := jr90str("default");
    IF jr90exc # NIL THEN RETURN END;
END GDSceneSave9090clinit;
PROCEDURE GDSceneSave9090initFields*(this: GDSceneSave);
BEGIN
    this.f90settings := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90saveFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90loadFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastSave := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastLoad := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDSceneSave9090initFields;
PROCEDURE GDSceneSave9090init9009090p*(this: GDSceneSave);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSceneSave9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSceneSave9090init9009090p;
PROCEDURE GDSceneSave9090new9009090p*(): Object;
  VAR this: GDSceneSave;
BEGIN
    GDSceneSave9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSceneSave9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSceneSave9090new9009090p;
PROCEDURE (VAR this: GDSceneSaveDesc) m90clear9009090p90rV*();
BEGIN
        this.f90saveFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90loadFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90lastSave := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90lastLoad := (-1);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90settings);
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
(*jparams GDSceneSave__m_configure_3__pTZT_rV String,_,String*)
PROCEDURE (VAR this: GDSceneSaveDesc) m90configure9039090pTZT90rV*(l90name: Object; l90standard: BOOLEAN; l90profiles90j1: Object);
BEGIN
        jm90put9029090hTO9090cHashMap(this.f90settings, l90name, Profiles9090new9029090hZT(l90standard, l90profiles90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90configure9039090pTZT90rV;
PROCEDURE (VAR this: GDSceneSaveDesc) m90completed9039090pZZJ90rZ*(l90save: BOOLEAN; l90success: BOOLEAN; l90frame: LONGINT): BOOLEAN;
  PROCEDURE jif90N994143(): BOOLEAN;
  BEGIN
    IF l90save THEN RETURN ((this.f90saveFrame = l90frame) & (this.f90saved = l90success)) ELSE RETURN ((this.f90loadFrame = l90frame) & (this.f90loaded = l90success)) END;
  END jif90N994143;
BEGIN
        RETURN jif90N994143();
    RETURN FALSE;
END m90completed9039090pZZJ90rZ;
PROCEDURE (VAR this: GDSceneSaveDesc) m90elapsed9029090pZJ90rD*(l90save: BOOLEAN; l90now: LONGINT): LONGREAL;
  VAR
    l90then: LONGINT;
  PROCEDURE ^ jif90N994362(): LONGINT;
  PROCEDURE ^ jif90N994411(): LONGREAL;
  PROCEDURE jif90N994362(): LONGINT;
  BEGIN
    IF l90save THEN RETURN this.f90lastSave ELSE RETURN this.f90lastLoad END;
  END jif90N994362;
  PROCEDURE jif90N994411(): LONGREAL;
  BEGIN
    IF (l90then < 0) THEN RETURN (-1) ELSE RETURN (jr90d(jr90d(((l90now - l90then)))) * 0.001D0) END;
  END jif90N994411;
BEGIN
        l90then := jif90N994362();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N994411();
    RETURN 0.0D0;
END m90elapsed9029090pZJ90rD;
(*jparams GDSceneSave__m_allowed_2__pTT_rZ String,String*)
PROCEDURE (VAR this: GDSceneSaveDesc) m90allowed9029090pTT90rZ*(l90variable: Object; l90profile: Object): BOOLEAN;
BEGIN
        IF jm90containsKey9019090hT9090cHashMap(this.f90settings, l90variable) THEN
            RETURN jm90allows9019090hT9090cObject(jm90get9019090hT9090cHashMap(this.f90settings, l90variable), l90profile);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (jm90isEmpty9009090h9090cString(l90profile) OR jm90equals9019090hT9090cString(GDSceneSave9090sget90DEFAULT(), l90profile));
    RETURN FALSE;
END m90allowed9029090pTT90rZ;
(*jparams GDSceneSave__m_variables_6__pOOOTOZ_rV GDInstructionVariables,Object,ArrayList,String,JSONObject,_*)
PROCEDURE (VAR this: GDSceneSaveDesc) m90variables9069090pOOOTOZ90rV*(l90vars: Object; l90scope: Object; l90names90j2: Object; l90profile: Object; l90data: Object; l90save: BOOLEAN);
  VAR
    l90value90j1: Object;
    l90name: Object;
    jfi90N9947699: INTEGER;
    jfit90N9947699: Object;
BEGIN
        jfit90N9947699 := jm90iterator9009090h(l90names90j2);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N9947699 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N9947699) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90name := jm90next9009090h9090cIterator(jfit90N9947699);
                IF jr90exc # NIL THEN RETURN END;
            IF (~GDSceneSave9090u90allowed9029090hTT(this.jself, l90name, l90profile)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF l90save THEN
                l90value90j1 := jm90get9029090hOT9090cGDInstructionVariables(l90vars, l90scope, l90name);
                IF jr90exc # NIL THEN RETURN END;
                IF ((jisa90Number(l90value90j1) OR jisa90String(l90value90j1)) OR jisa90Boolean(l90value90j1)) THEN
                    jm90put9029090hTO9090cJSONObject(l90data, l90name, l90value90j1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90has9019090hT9090cJSONObject(l90data, l90name) THEN
                jm90set9039090hOTO9090cGDInstructionVariables(l90vars, l90scope, l90name, jm90get9019090hT9090cJSONObject(l90data, l90name));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
END m90variables9069090pOOOTOZ90rV;
(*jparams GDSceneSave__s_capture_1__pO GDExtensionObjectList*)
PROCEDURE GDSceneSave9090s90capture9019090pO*(l90factory: Object): Object;
  VAR
    l90records: Object;
    l90layer: Object;
    l90anyType: Object;
    l90row: Object;
    l90i: INTEGER;
BEGIN
    GDSceneSave9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90records := JSONArray9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory)))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            LOOP
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory), l90i));
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90row := JSONObject9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTI9090cJSONObject(l90row, jr90str("x"), jm90X9009090h9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTI9090cJSONObject(l90row, jr90str("y"), jm90Y9009090h9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTI9090cJSONObject(l90row, jr90str("angle"), jm90Angle9009090h9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTI9090cJSONObject(l90row, jr90str("animation"), jgetf90animation9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTI9090cJSONObject(l90row, jr90str("z"), jgetf90zOrder9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTT9090cJSONObject(l90row, jr90str("layer"), jgetf90gdLayerName9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTZ9090cJSONObject(l90row, jr90str("visible"), jm90isVisible9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9019090hO9090cJSONArray(l90records, l90row);
            IF jr90exc # NIL THEN RETURN NIL END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        RETURN l90records;
    RETURN NIL;
END GDSceneSave9090s90capture9019090pO;
(*jparams GDSceneSave__s_restore_3__pOOO GDInstructionState,GDExtensionObjectList,JSONArray*)
PROCEDURE GDSceneSave9090s90restore9039090pOOO*(l90state: Object; l90factory: Object; l90records: Object);
  VAR
    l90i: INTEGER;
    l90row: Object;
    l90x: INTEGER;
    l90y: INTEGER;
    l90layerName: Object;
    l90layer: Object;
    l90anyType: Object;
  PROCEDURE jif90N996567(): Object;
  BEGIN
    IF (l90i < jm90size9009090h9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory))) THEN RETURN jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory), l90i)) ELSE RETURN jm90create9049090hOIIT9090cGDExtensionObjectList(l90factory, l90state, l90x, l90y, l90layerName) END;
  END jif90N996567;
BEGIN
    GDSceneSave9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90i := (jm90size9009090h9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory)) - 1);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90i >= jm90length9009090h9090cJSONArray(l90records)) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90setDestroyed9019090hZ9090cGDGameLayer((jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory), l90i))), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jm90length9009090h9090cJSONArray(l90records)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90row := jm90getJSONObject9019090hI9090cJSONArray(l90records, l90i);
            IF jr90exc # NIL THEN RETURN END;
            l90x := jm90getInt9019090hT9090cJSONObject(l90row, jr90str("x"));
            IF jr90exc # NIL THEN RETURN END;
            l90y := jm90getInt9019090hT9090cJSONObject(l90row, jr90str("y"));
            IF jr90exc # NIL THEN RETURN END;
            l90layerName := jm90getString9019090hT9090cJSONObject(l90row, jr90str("layer"));
            IF jr90exc # NIL THEN RETURN END;
            l90layer := jif90N996567();
            IF jr90exc # NIL THEN RETURN END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90gdLayerName9090cGDObject(l90anyType), l90layerName);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90zOrder9090cGDObject(l90anyType), jm90getInt9019090hT9090cJSONObject(l90row, jr90str("z")));
            IF jr90exc # NIL THEN RETURN END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90x, l90y, jgetf90zOrder9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90setAnimationByIndex9019090hI9090cGDObject(l90anyType, jm90getInt9019090hT9090cJSONObject(l90row, jr90str("animation"))) THEN
                jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90setAngle9029090hIO9090cGDObject(l90anyType, jr90i16(jm90getInt9019090hT9090cJSONObject(l90row, jr90str("angle"))), l90layer);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90hasPhysics9009090h9090cGDInstructionState(l90state) THEN
                jm90restorePlacement9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(l90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90setVisible9019090hZ9090cGDGameLayer(l90layer, jm90getBoolean9019090hT9090cJSONObject(l90row, jr90str("visible")));
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDSceneSave9090s90restore9039090pOOO;
(*jparams GDSceneSave__m_run_8__pOOOOTTZO_rZ GDInstructionState,GDSceneGlobals,GDGlobals,Definition,String,String,_,AbeClientInformationInterface*)
PROCEDURE (VAR this: GDSceneSaveDesc) m90run9089090pOOOOTTZO90rZ*(l90state: Object; l90scene: Object; l90globals90j1: Object; l90definition: Object; l90slot: Object; l90profile: Object; l90save: BOOLEAN; l90client: Object): BOOLEAN;
  VAR
    l90name: Object;
    l90data: Object;
    l90sprites: Object;
    l90factory: Object;
    l90type: Object;
    l90failure: Object;
    jfi90N998011: INTEGER;
    jfit90N998011: Object;
    jres90N997460: Object;
    jexc90N997460: Object;
    jtbrk90N997460: BOOLEAN;
    jtcont90N997460: BOOLEAN;
  PROCEDURE ^ jif90N998824(): BOOLEAN;
  PROCEDURE ^ jtry90N997460();
  PROCEDURE jif90N998824(): BOOLEAN;
  BEGIN
    IF l90save THEN RETURN this.f90saved ELSE RETURN this.f90loaded END;
  END jif90N998824;
  PROCEDURE jtry90N997460();
  BEGIN
            
            IF l90save THEN
                l90data := JSONObject9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hTO9090cJSONObject(l90data, jr90str("globals"), JSONObject9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hTO9090cJSONObject(l90data, jr90str("scene"), JSONObject9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hTO9090cJSONObject(l90data, jr90str("sprites"), JSONObject9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90data := jm90getJSONObject9019090hT9090cJSONObject(jm90getJSONObject9019090hT9090cJSONObject(jm90load9039090hTOZ9090cGDInstructionState(l90state, l90name, l90client, FALSE), jr90str("snapshot")), jr90str("value"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            GDSceneSave9090u90variables9069090hOOOTOZ(this.jself, jgetf90variables9090cGDInstructionState(l90state), l90globals90j1, jgetf90globals9090cDefinition(l90definition), l90profile, jm90getJSONObject9019090hT9090cJSONObject(l90data, jr90str("globals")), l90save);
            IF jr90exc # NIL THEN RETURN END;
            GDSceneSave9090u90variables9069090hOOOTOZ(this.jself, jgetf90variables9090cGDInstructionState(l90state), l90scene, jgetf90locals9090cDefinition(l90definition), l90profile, jm90getJSONObject9019090hT9090cJSONObject(l90data, jr90str("scene")), l90save);
            IF jr90exc # NIL THEN RETURN END;
            l90sprites := jm90getJSONObject9019090hT9090cJSONObject(l90data, jr90str("sprites"));
            IF jr90exc # NIL THEN RETURN END;
            jfit90N998011 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(jgetf90types9090cDefinition(l90definition)));
            IF jr90exc # NIL THEN RETURN END;
            jfi90N998011 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N998011) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                    l90type := jm90next9009090h9090cIterator(jfit90N998011);
                    IF jr90exc # NIL THEN RETURN END;
                IF (~jm90allows9019090hT9090cObject(jm90get9019090hT9090cHashMap(jgetf90profiles9090cDefinition(l90definition), l90type), l90profile)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90factory := jm90get9019090hT9090cHashMap(jgetf90types9090cDefinition(l90definition), l90type);
                IF jr90exc # NIL THEN RETURN END;
                IF l90save THEN
                    jm90put9029090hTO9090cJSONObject(l90sprites, l90type, GDSceneSave9090s90capture9019090hO(l90factory));
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF jm90has9019090hT9090cJSONObject(l90sprites, l90type) THEN
                    GDSceneSave9090s90restore9039090hOOO(l90state, l90factory, jm90getJSONArray9019090hT9090cJSONObject(l90sprites, l90type));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            END;
            IF l90save THEN
                jm90storeValue9059090hTOTOO9090cGDInstructionState(l90state, l90name, JSONObject9090new9009090h(), jr90str("snapshot"), l90data, l90client);
                IF jr90exc # NIL THEN RETURN END;
                this.f90lastSave := jm90sceneTime9009090h9090cGDInstructionState(l90state);
                IF jr90exc # NIL THEN RETURN END;
                this.f90saved := TRUE;
            ELSE
                this.f90lastLoad := jm90sceneTime9009090h9090cGDInstructionState(l90state);
                IF jr90exc # NIL THEN RETURN END;
                this.f90loaded := TRUE;
            END;
  END jtry90N997460;
BEGIN
        l90name := jr90concat(jr90str("GDState_"), jm90replace9029090hCC9090cString(jm90replace9029090hCC9090cString(l90slot, 47, 95), 92, 95));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jtbrk90N997460 := FALSE; jtcont90N997460 := FALSE; jres90N997460 := NIL;
        jtry90N997460(); jres90N997460 := jr90takeExc();
        IF jres90N997460 # NIL THEN
            jexc90N997460 := jr90excObj(jres90N997460);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90Exception(jexc90N997460) THEN
                l90failure := jexc90N997460;
            IF l90save THEN
                this.f90saved := FALSE;
            ELSE
                this.f90loaded := FALSE;
            END;
            ELSE
                jr90throw(jres90N997460);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF l90save THEN
            this.f90saveFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
            this.f90loadFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN jif90N998824();
    RETURN FALSE;
END m90run9089090pOOOOTTZO90rZ;

(*jclass Profiles extends Object*)
(*jouter Profiles GDSceneSave static*)
TYPE
  Profiles* = POINTER TO ProfilesDesc;
  ProfilesDesc* = RECORD (ObjectDesc)
    f90standard*: BOOLEAN;
    f90names*: JObjArray;
  END;
VAR
  Profiles9090sinit: BOOLEAN;
PROCEDURE Profiles9090clinit*();
BEGIN
    IF Profiles9090sinit THEN RETURN END;
    Profiles9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Profiles9090clinit;
PROCEDURE Profiles9090initFields*(this: Profiles);
BEGIN
END Profiles9090initFields;
PROCEDURE Profiles9090init9029090pZT*(this: Profiles; l90standard: BOOLEAN; l90names90j1: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Profiles9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90standard := l90standard;
            this.f90names := jr90toObjArray(jm90split9019090hT9090cString(l90names90j1, jr90str(",")));
            IF jr90exc # NIL THEN RETURN END;
END Profiles9090init9029090pZT;
PROCEDURE Profiles9090new9029090pZT*(l90standard: BOOLEAN; l90names90j1: Object): Object;
  VAR this: Profiles;
BEGIN
    Profiles9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Profiles9090init9029090pZT(this, l90standard, l90names90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Profiles9090new9029090pZT;
(*jparams Profiles__m_allows_1__pT_rZ String*)
PROCEDURE (VAR this: ProfilesDesc) m90allows9019090pT90rZ*(l90profile: Object): BOOLEAN;
  VAR
    l90value: Object;
    l90name: Object;
    l90candidate: Object;
    jfi90N9924899: INTEGER;
    jfit90N9924899: Object;
    jfi90N992672: INTEGER;
    jfit90N992672: JObjArray;
BEGIN
            jfit90N9924899 := jm90iterator9009090h(jm90split9019090hT9090cString(l90profile, jr90str(",")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N9924899 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N9924899) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90candidate := jm90next9009090h9090cIterator(jfit90N9924899);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                l90value := jm90trim9009090h9090cString(l90candidate);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (((jm90isEmpty9009090h9090cString(l90value) OR jm90equals9019090hT9090cString(GDSceneSave9090sget90DEFAULT(), l90value))) & this.f90standard) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isEmpty9009090h9090cString(l90value) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N992672 := this.f90names;
                jfi90N992672 := 0;
                LOOP
                    IF jfi90N992672 >= jfit90N992672.jlen THEN EXIT END;
                    l90name := jfit90N992672.a[jfi90N992672]; jfi90N992672 := jfi90N992672 + 1;
                    IF jm90equals9019090hT9090cString(l90value, jm90trim9009090h9090cString(l90name)) THEN
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                    EXIT;
                END;
            END;
            RETURN FALSE;
    RETURN FALSE;
END m90allows9019090pT90rZ;

(*jclass Definition extends Object*)
(*jouter Definition GDSceneSave static*)
TYPE
  Definition* = POINTER TO DefinitionDesc;
  DefinitionDesc* = RECORD (ObjectDesc)
    f90profiles*: Object;
    f90types*: Object;
    f90globals*: Object;
    f90locals*: Object;
  END;
VAR
  Definition9090sinit: BOOLEAN;
PROCEDURE Definition9090clinit*();
BEGIN
    IF Definition9090sinit THEN RETURN END;
    Definition9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Definition9090clinit;
PROCEDURE Definition9090initFields*(this: Definition);
BEGIN
    this.f90profiles := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90types := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90locals := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Definition9090initFields;
PROCEDURE Definition9090init9009090p*(this: Definition);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Definition9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Definition9090init9009090p;
PROCEDURE Definition9090new9009090p*(): Object;
  VAR this: Definition;
BEGIN
    Definition9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Definition9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Definition9090new9009090p;
(*jparams Definition__m_variable_2__pTZ_rV String,_*)
PROCEDURE (VAR this: DefinitionDesc) m90variable9029090pTZ90rV*(l90name: Object; l90global: BOOLEAN);
BEGIN
            IF l90global THEN
                jm90add9019090hT9090cArrayList(this.f90globals, l90name);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90add9019090hT9090cArrayList(this.f90locals, l90name);
                IF jr90exc # NIL THEN RETURN END;
            END;
END m90variable9029090pTZ90rV;
(*jparams Definition__m_anyType_4__pTOZT_rV String,GDExtensionObjectList,_,String*)
PROCEDURE (VAR this: DefinitionDesc) m90anyType9049090pTOZT90rV*(l90name: Object; l90factory: Object; l90standard: BOOLEAN; l90profiles90j1: Object);
BEGIN
            jm90put9029090hTO9090cHashMap(this.f90profiles, l90name, Profiles9090new9029090hZT(l90standard, l90profiles90j1));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTO9090cHashMap(this.f90types, l90name, l90factory);
            IF jr90exc # NIL THEN RETURN END;
END m90anyType9049090pTOZT90rV;

