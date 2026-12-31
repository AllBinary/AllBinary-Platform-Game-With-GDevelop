(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobals extends Object*)
TYPE
  GDGlobals* = POINTER TO GDGlobalsDesc;
  GDGlobalsDesc* = RECORD (ObjectDesc)
    f90extensionNodes*: Object;
    f90implicitStructureStrings*: Object;
    f90selectedLeaderboardIndex*: INTEGER;
    f90highScoresTitle*: Object;
    f90highScoresNameArray*: JObjArray;
    f90highScoresLongArray*: JLongArray;
    f90masterVolume*: LONGREAL;
    f90listenerX*: LONGREAL;
    f90listenerY*: LONGREAL;
    f90listenerZ*: LONGREAL;
    f90pendingSoundPositions*: Object;
    f90songShare*: INTEGER;
    f90soundShare*: INTEGER;
    f90songVolumes*: Object;
    f90soundChannels*: Object;
    f90musicChannels*: Object;
    f90loadedSounds*: Object;
    f90extensionSounds*: Object;
    f90extraChannels*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90groupFactory*: Object;
    f90commonStrings*: Object;
  END;
VAR
  GDGlobals9090sinit: BOOLEAN;
PROCEDURE GDGlobals9090clinit*();
BEGIN
    IF GDGlobals9090sinit THEN RETURN END;
    GDGlobals9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobals9090clinit;
PROCEDURE GDGlobals9090initFields*(this: GDGlobals);
BEGIN
    this.f90extensionNodes := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90implicitStructureStrings := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90highScoresTitle := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90highScoresNameArray := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90highScoresLongArray := jr90newLongArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90masterVolume := 100.0D0;
    this.f90pendingSoundPositions := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90songShare := 100;
    this.f90soundShare := 100;
    this.f90songVolumes := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90soundChannels := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90musicChannels := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90loadedSounds := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90extensionSounds := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90extraChannels := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupFactory := GroupFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobals9090initFields;
PROCEDURE GDGlobals9090init9009090p*(this: GDGlobals);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGlobals9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGlobals9090init9009090p;
PROCEDURE GDGlobals9090new9009090p*(): Object;
  VAR this: GDGlobals;
BEGIN
    GDGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGlobals9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGlobals9090new9009090p;
(*jparams GDGlobals__m_registerExtensionNode_2__pTO_rV String,GDNode*)
PROCEDURE (VAR this: GDGlobalsDesc) m90registerExtensionNode9029090pTO90rV*(l90name: Object; l90node: Object);
BEGIN
        IF (l90node # NIL) THEN
            jm90put9029090hTO9090cHashMap(this.f90extensionNodes, l90name, l90node);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90registerExtensionNode9029090pTO90rV;
(*jparams GDGlobals__m_extensionNode_2__pTO_rO String,Object*)
PROCEDURE (VAR this: GDGlobalsDesc) m90extensionNode9029090pTO90rO*(l90name: Object; l90registry: Object): Object;
BEGIN
        IF jm90containsKey9019090hT9090cHashMap(this.f90extensionNodes, l90name) THEN
            RETURN jm90get9019090hT9090cHashMap(this.f90extensionNodes, l90name);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GDNode(jm90get9019090hO(jm90getField9019090hT(jr90classOf(l90registry), l90name), l90registry));
    RETURN NIL;
END m90extensionNode9029090pTO90rO;
PROCEDURE (VAR this: GDGlobalsDesc) m90positionSound9049090pIDDD90rV*(l90index: INTEGER; l90x: LONGREAL; l90y: LONGREAL; l90z: LONGREAL);
  VAR
    l90sound: Object;
BEGIN
        l90sound := jm90get9019090hI9090cHashMap(this.f90soundChannels, l90index);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90sound = NIL) THEN
            jm90put9029090hIAD9090cHashMap(this.f90pendingSoundPositions, l90index, jr90putDouble(jr90putDouble(jr90putDouble(jr90newDoubleArray(3), 0, l90x), 1, l90y), 2, l90z));
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90spatial9090cChannel(l90sound), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90x9090cChannel(l90sound), l90x);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90y9090cChannel(l90sound), l90y);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90z9090cChannel(l90sound), l90z);
        IF jr90exc # NIL THEN RETURN END;
        jm90setVolume9019090hI9090cChannel(l90sound, jgetf90volume9090cChannel(l90sound));
        IF jr90exc # NIL THEN RETURN END;
END m90positionSound9049090pIDDD90rV;
PROCEDURE (VAR this: GDGlobalsDesc) m90moveListener9039090pDDD90rV*(l90x: LONGREAL; l90y: LONGREAL; l90z: LONGREAL);
  VAR
    l90sound: Object;
    jfi90N85386: INTEGER;
    jfit90N85386: Object;
BEGIN
        IF (((this.f90listenerX = l90x) & (this.f90listenerY = l90y)) & (this.f90listenerZ = l90z)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90listenerX := l90x;
        this.f90listenerY := l90y;
        this.f90listenerZ := l90z;
        jfit90N85386 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90soundChannels));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N85386 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N85386) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90sound := jm90next9009090h9090cIterator(jfit90N85386);
            IF jr90exc # NIL THEN RETURN END;
            IF jgetf90spatial9090cChannel(l90sound) THEN
                jm90setVolume9019090hI9090cChannel(l90sound, jgetf90volume9090cChannel(l90sound));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90moveListener9039090pDDD90rV;
PROCEDURE (VAR this: GDGlobalsDesc) m90masterVolume9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90masterVolume;
    RETURN 0.0D0;
END m90masterVolume9009090p90rD;
(*jparams GDGlobals__m_setPlaybackVolume_2__pOI_rV PlayerComposite,_*)
PROCEDURE (VAR this: GDGlobalsDesc) m90setPlaybackVolume9029090pOI90rV*(l90player: Object; l90requested: INTEGER);
  VAR
    l90share: INTEGER;
    l90level90j1: INTEGER;
  PROCEDURE jif90N85811(): INTEGER;
  BEGIN
    IF jm90containsKey9019090hO9090cHashMap(this.f90songVolumes, l90player) THEN RETURN this.f90songShare ELSE RETURN this.f90soundShare END;
  END jif90N85811;
BEGIN
        l90share := jif90N85811();
        IF jr90exc # NIL THEN RETURN END;
        l90level90j1 := jr90l2i(Math9090s90round9019090hD(((((jr90d(jr90d(l90requested)) * this.f90masterVolume) / jr90d(100.0D0)) * jr90d(jr90d(l90share))) / jr90d(100.0D0))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setVolume9029090hII9090cPlayerComposite(l90player, l90level90j1, l90level90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90setPlaybackVolume9029090pOI90rV;
(*jparams GDGlobals__m_setSongVolume_2__pOI_rV PlayerComposite,_*)
PROCEDURE (VAR this: GDGlobalsDesc) m90setSongVolume9029090pOI90rV*(l90player: Object; l90requested: INTEGER);
BEGIN
        jm90put9029090hOI9090cHashMap(this.f90songVolumes, l90player, l90requested);
        IF jr90exc # NIL THEN RETURN END;
        GDGlobals9090u90setPlaybackVolume9029090hOI(this.jself, l90player, l90requested);
        IF jr90exc # NIL THEN RETURN END;
END m90setSongVolume9029090pOI90rV;
PROCEDURE (VAR this: GDGlobalsDesc) m90songLevel9019090pI90rI*(l90requested: INTEGER): INTEGER;
BEGIN
        RETURN jr90idiv((l90requested * this.f90songShare), 100);
    RETURN 0;
END m90songLevel9019090pI90rI;
PROCEDURE (VAR this: GDGlobalsDesc) m90setVolumeShares9029090pII90rV*(l90songShare: INTEGER; l90soundShare: INTEGER);
  VAR
    l90player: Object;
    l90channel: Object;
    jfi90N86463: INTEGER;
    jfit90N86463: Object;
    jfi90N865799: INTEGER;
    jfit90N865799: Object;
    jfi90N86678: INTEGER;
    jfit90N86678: Object;
BEGIN
        IF ((this.f90songShare = l90songShare) & (this.f90soundShare = l90soundShare)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90songShare := l90songShare;
        this.f90soundShare := l90soundShare;
        jfit90N86463 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90songVolumes));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N86463 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N86463) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90player := jm90next9009090h9090cIterator(jfit90N86463);
            IF jr90exc # NIL THEN RETURN END;
            GDGlobals9090u90setPlaybackVolume9029090hOI(this.jself, l90player, jm90intValue9009090h9090cNumber(jm90get9019090hO9090cHashMap(this.f90songVolumes, l90player)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        jfit90N865799 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90soundChannels));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N865799 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N865799) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90channel := jm90next9009090h9090cIterator(jfit90N865799);
            IF jr90exc # NIL THEN RETURN END;
            jm90setVolume9019090hI9090cChannel(l90channel, jgetf90volume9090cChannel(l90channel));
            IF jr90exc # NIL THEN RETURN END;
        END;
        jfit90N86678 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90musicChannels));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N86678 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N86678) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90channel := jm90next9009090h9090cIterator(jfit90N86678);
            IF jr90exc # NIL THEN RETURN END;
            jm90setVolume9019090hI9090cChannel(l90channel, jgetf90volume9090cChannel(l90channel));
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90setVolumeShares9029090pII90rV;
PROCEDURE (VAR this: GDGlobalsDesc) m90setMasterVolume9019090pD90rV*(l90value: LONGREAL);
  VAR
    l90channel: Object;
    jfi90N8699199: INTEGER;
    jfit90N8699199: Object;
    jfi90N87018: INTEGER;
    jfit90N87018: Object;
BEGIN
        this.f90masterVolume := Math9090s90max9029090hID(0, Math9090s90min9029090hID(100, l90value));
        IF jr90exc # NIL THEN RETURN END;
        jfit90N8699199 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90soundChannels));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N8699199 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N8699199) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90channel := jm90next9009090h9090cIterator(jfit90N8699199);
            IF jr90exc # NIL THEN RETURN END;
            jm90setVolume9019090hI9090cChannel(l90channel, jgetf90volume9090cChannel(l90channel));
            IF jr90exc # NIL THEN RETURN END;
        END;
        jfit90N87018 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90musicChannels));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N87018 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N87018) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90channel := jm90next9009090h9090cIterator(jfit90N87018);
            IF jr90exc # NIL THEN RETURN END;
            jm90setVolume9019090hI9090cChannel(l90channel, jgetf90volume9090cChannel(l90channel));
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90setMasterVolume9019090pD90rV;
(*jparams GDGlobals__m_playExtensionSound_1__pT_rV String*)
PROCEDURE (VAR this: GDGlobalsDesc) m90playExtensionSound9019090pT90rV*(l90name: Object);
BEGIN
        GDGlobals9090u90playExtensionSound9029090hTI(this.jself, l90name, 100);
        IF jr90exc # NIL THEN RETURN END;
END m90playExtensionSound9019090pT90rV;
(*jparams GDGlobals__m_playExtensionSound_2__pTI_rV String,_*)
PROCEDURE (VAR this: GDGlobalsDesc) m90playExtensionSound9029090pTI90rV*(l90name: Object; l90volume: INTEGER);
  VAR
    l90player: Object;
BEGIN
        IF ((((~jm90endsWith9019090hT9090cString(l90name, jr90str(".wav"))) OR jm90contains9019090hT9090cString(l90name, jr90str("/"))) OR jm90contains9019090hT9090cString(l90name, jr90strx("\\"))) OR jm90contains9019090hT9090cString(l90name, jr90str(".."))) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Expected a packaged WAV resource")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90extensionSounds, l90name)) THEN
            jm90put9029090hTO9090cHashMap(this.f90extensionSounds, l90name, GDExtensionSound9090new9019090hT(l90name));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90player := GDGlobals9090u90prepareAudio9019090hO(this.jself, jm90get9019090hT9090cHashMap(this.f90extensionSounds, l90name));
        IF jr90exc # NIL THEN RETURN END;
        GDGlobals9090u90setPlaybackVolume9029090hOI(this.jself, l90player, l90volume);
        IF jr90exc # NIL THEN RETURN END;
        jm90start9009090h9090cPlayerComposite(l90player);
        IF jr90exc # NIL THEN RETURN END;
END m90playExtensionSound9029090pTI90rV;
(*jparams GDGlobals__m_prepareAudio_1__pO_rO Sound*)
PROCEDURE (VAR this: GDGlobalsDesc) m90prepareAudio9019090pO90rO*(l90sound90j1: Object): Object;
BEGIN
        jm90add9019090hO9090cHashSet(this.f90loadedSounds, l90sound90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90getPlayerP9009090h9090cSound(l90sound90j1) = NoPlayer9090sget90NO90PLAYER()) THEN
            jm90init9009090h9090cSound(l90sound90j1);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90PlayerComposite(jm90getPlayerP9009090h9090cSound(l90sound90j1));
    RETURN NIL;
END m90prepareAudio9019090pO90rO;
(*jparams GDGlobals__m_includeLoadedAudio_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDGlobalsDesc) m90includeLoadedAudio9019090pO90rV*(l90sounds: Object);
  VAR
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90sounds)) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cHashSet(this.f90loadedSounds, jcast90Sound(jm90get9019090hI9090cBasicArrayList(l90sounds, l90i)));
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90includeLoadedAudio9019090pO90rV;
PROCEDURE (VAR this: GDGlobalsDesc) m90unloadAllAudio9019090pAO90rV*(l90channels: JObjArray);
  VAR
    l90sound90j1: Object;
    l90list: Object;
    jfi90N88443: INTEGER;
    jfit90N88443: Object;
    jfi90N886399: INTEGER;
    jfit90N886399: JObjArray;
BEGIN
        jfit90N88443 := jm90iterator9009090h(HashSet9090new9019090hO(this.f90loadedSounds));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N88443 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N88443) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90sound90j1 := jm90next9009090h9090cIterator(jfit90N88443);
            IF jr90exc # NIL THEN RETURN END;
            GDGlobals9090u90unloadAudio9019090hO(this.jself, l90sound90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90clear9009090h9090cHashMap(this.f90musicChannels);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90pendingSoundPositions);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90soundChannels);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90extraChannels);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N886399 := l90channels;
        jfi90N886399 := 0;
        LOOP
            IF jfi90N886399 >= jfit90N886399.jlen THEN EXIT END;
            l90list := jfit90N886399.a[jfi90N886399]; jfi90N886399 := jfi90N886399 + 1;
            IF (l90list # NIL) THEN
                jm90clear9009090h9090cBasicArrayList(l90list);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90unloadAllAudio9019090pAO90rV;
(*jparams GDGlobals__s_removeChannels_2__pOO HashMap,Player*)
PROCEDURE GDGlobals9090s90removeChannels9029090pOO*(l90channels90j1: Object; l90player90j1: Object);
  VAR
    l90matching: Object;
    l90index90j1: Object;
    jfi90N88875: INTEGER;
    jfit90N88875: Object;
    jfi90N899022: INTEGER;
    jfit90N899022: Object;
BEGIN
    GDGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90matching := HashSet9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jfit90N88875 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(l90channels90j1));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N88875 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N88875) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90index90j1 := jm90next9009090h9090cIterator(jfit90N88875);
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90player9090cChannel(jm90get9019090hO9090cHashMap(l90channels90j1, l90index90j1)) = l90player90j1) THEN
                jm90add9019090hO9090cHashSet(l90matching, l90index90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        jfit90N899022 := jm90iterator9009090h(l90matching);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N899022 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N899022) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90index90j1 := jm90next9009090h9090cIterator(jfit90N899022);
            IF jr90exc # NIL THEN RETURN END;
            jm90remove9019090hO9090cHashMap(l90channels90j1, l90index90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
END GDGlobals9090s90removeChannels9029090pOO;
(*jparams GDGlobals__m_unloadAudio_1__pO_rV Sound*)
PROCEDURE (VAR this: GDGlobalsDesc) m90unloadAudio9019090pO90rV*(l90sound90j1: Object);
  VAR
    l90player90j1: Object;
BEGIN
        jm90remove9019090hO9090cHashSet(this.f90loadedSounds, l90sound90j1);
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90getPlayerP9009090h9090cSound(l90sound90j1) = NoPlayer9090sget90NO90PLAYER()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90player90j1 := jm90getPlayerP9009090h9090cSound(l90sound90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGlobals9090s90removeChannels9029090hOO(this.f90soundChannels, l90player90j1);
        IF jr90exc # NIL THEN RETURN END;
        GDGlobals9090s90removeChannels9029090hOO(this.f90musicChannels, l90player90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hO9090cHashMap(this.f90songVolumes, l90player90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90stop9009090h9090cPlayer(l90player90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90deallocate9009090h9090cPlayer(l90player90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90close9009090h9090cPlayer(l90player90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90setPlayerP9019090hO9090cSound(l90sound90j1, NoPlayer9090sget90NO90PLAYER());
        IF jr90exc # NIL THEN RETURN END;
END m90unloadAudio9019090pO90rV;
PROCEDURE (VAR this: GDGlobalsDesc) m90musicPaused9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
  VAR
    l90music: Object;
BEGIN
        l90music := jm90get9019090hI9090cHashMap(this.f90musicChannels, l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((l90music # NIL) & jgetf90paused9090cChannel(l90music));
    RETURN FALSE;
END m90musicPaused9019090pI90rZ;
PROCEDURE (VAR this: GDGlobalsDesc) m90musicPlaying9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
  VAR
    l90music: Object;
BEGIN
        l90music := jm90get9019090hI9090cHashMap(this.f90musicChannels, l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((l90music # NIL) & (~jgetf90paused9090cChannel(l90music))) & (jm90getState9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90music)) = Player9090sget90STARTED()));
    RETURN FALSE;
END m90musicPlaying9019090pI90rZ;
PROCEDURE (VAR this: GDGlobalsDesc) m90soundPaused9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
  VAR
    l90channel: Object;
BEGIN
        l90channel := jm90get9019090hI9090cHashMap(this.f90soundChannels, l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((l90channel # NIL) & jgetf90paused9090cChannel(l90channel));
    RETURN FALSE;
END m90soundPaused9019090pI90rZ;
PROCEDURE (VAR this: GDGlobalsDesc) m90soundStopped9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
  VAR
    l90channel: Object;
    l90state: INTEGER;
BEGIN
        l90channel := jm90get9019090hI9090cHashMap(this.f90soundChannels, l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90channel = NIL) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jgetf90paused9090cChannel(l90channel) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90state := jm90getState9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90channel));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((l90state = Player9090sget90PREFETCHED()) OR (l90state = Player9090sget90CLOSED()));
    RETURN FALSE;
END m90soundStopped9019090pI90rZ;
(*jparams GDGlobals__m_channelIndex_2__pOT_rI GDNode,String*)
PROCEDURE (VAR this: GDGlobalsDesc) m90channelIndex9029090pOT90rI*(l90expression: Object; l90argument: Object): INTEGER;
  VAR
    l90objects: JObjArray;
BEGIN
        l90objects := jr90putObj(jr90putObj(jr90newObjArray(2), 0, jr90str("")), 1, l90argument);
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90expression, l90objects, jr90newIntArray(2), jr90newLongArray(2), jr90newFloatArray(2));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jm90intValue9009090h9090cNumber((jcast90Number(jm90getReturnValue9009090h9090cGDNode(l90expression))));
    RETURN 0;
END m90channelIndex9029090pOT90rI;
PROCEDURE (VAR this: GDGlobalsDesc) m90channelList9029090pAOI90rO*(l90channels: JObjArray; l90index: INTEGER): Object;
BEGIN
        IF ((l90index >= 0) & (l90index < jr90alen(l90channels))) THEN
            RETURN l90channels.a[l90index];
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90index < 0) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Negative channel "), jr90strI(l90index))));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90extraChannels, l90index)) THEN
            jm90put9029090hIO9090cHashMap(this.f90extraChannels, l90index, BasicArrayListD9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hI9090cHashMap(this.f90extraChannels, l90index);
    RETURN NIL;
END m90channelList9029090pAOI90rO;
PROCEDURE (VAR this: GDGlobalsDesc) m90stopSoundChannel9019090pI90rV*(l90index: INTEGER);
  VAR
    l90channel: Object;
BEGIN
        l90channel := jm90remove9019090hI9090cHashMap(this.f90soundChannels, l90index);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90channel # NIL) THEN
            jm90stop9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90channel));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stopSoundChannel9019090pI90rV;
PROCEDURE (VAR this: GDGlobalsDesc) m90stopMusicChannel9019090pI90rV*(l90index: INTEGER);
  VAR
    l90channel: Object;
BEGIN
        l90channel := jm90remove9019090hI9090cHashMap(this.f90musicChannels, l90index);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90channel # NIL) THEN
            jm90stop9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90channel));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stopMusicChannel9019090pI90rV;
(*jparams GDGlobals__s_pitch_1__pO Channel*)
PROCEDURE GDGlobals9090s90pitch9019090pO*(l90channel: Object): LONGREAL;
  VAR
    l90control: Object;
BEGIN
    GDGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90channel = NIL) THEN
            RETURN 1.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90control := jm90getControl9019090hT9090cPlayerComposite(jgetf90player9090cChannel(l90channel), jr90str("RateControl"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jisa90RateControl(l90control) THEN
            RETURN (jr90d(jr90d(jm90getRate9009090h9090cRateControl((jcast90RateControl(l90control))))) / 100000.0D0);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN 1.0D0;
    RETURN 0.0D0;
END GDGlobals9090s90pitch9019090pO;
(*jparams GDGlobals__s_applyPitch_2__pOD PlayerComposite,_*)
PROCEDURE GDGlobals9090s90applyPitch9029090pOD*(l90player: Object; l90pitch: LONGREAL);
  VAR
    l90control: Object;
BEGIN
    GDGlobals9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90control := jm90getControl9019090hT9090cPlayerComposite(l90player, jr90str("RateControl"));
        IF jr90exc # NIL THEN RETURN END;
        IF jisa90RateControl(l90control) THEN
            jm90setRate9019090hI9090cRateControl((jcast90RateControl(l90control)), jr90l2i(Math9090s90round9019090hD((Math9090s90max9029090hDD(0.5D0, Math9090s90min9029090hID(4, l90pitch)) * jr90d(100000)))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDGlobals9090s90applyPitch9029090pOD;
(*jparams GDGlobals__m_trackSound_3__pIOI_rV _,PlayerComposite,_*)
PROCEDURE (VAR this: GDGlobalsDesc) m90trackSound9039090pIOI90rV*(l90index: INTEGER; l90player: Object; l90volume: INTEGER);
  VAR
    l90pending: JDoubleArray;
BEGIN
        jm90put9029090hIO9090cHashMap(this.f90soundChannels, l90index, Channel9090new9039090hOOI(this.jself, l90player, l90volume));
        IF jr90exc # NIL THEN RETURN END;
        l90pending := jr90toDoubleArray(jm90remove9019090hI9090cHashMap(this.f90pendingSoundPositions, l90index));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90pending # NIL) THEN
            GDGlobals9090u90positionSound9049090hIDDD(this.jself, l90index, l90pending.a[0], l90pending.a[1], l90pending.a[2]);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90trackSound9039090pIOI90rV;
(*jparams GDGlobals__m_trackMusic_3__pIOI_rV _,PlayerComposite,_*)
PROCEDURE (VAR this: GDGlobalsDesc) m90trackMusic9039090pIOI90rV*(l90index: INTEGER; l90player: Object; l90volume: INTEGER);
BEGIN
        jm90put9029090hOI9090cHashMap(this.f90songVolumes, l90player, l90volume);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hIO9090cHashMap(this.f90musicChannels, l90index, Channel9090new9039090hOOI(this.jself, l90player, l90volume));
        IF jr90exc # NIL THEN RETURN END;
END m90trackMusic9039090pIOI90rV;

(*jclass Channel extends Object*)
(*jouter Channel GDGlobals inner*)
TYPE
  Channel* = POINTER TO ChannelDesc;
  ChannelDesc* = RECORD (ObjectDesc)
    f90jouter90Channel*: Object;
    f90player*: Object;
    f90volume*: INTEGER;
    f90volumeFraction*: LONGREAL;
    f90paused*: BOOLEAN;
    f90spatial*: BOOLEAN;
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90z*: LONGREAL;
  END;
VAR
  Channel9090sinit: BOOLEAN;
PROCEDURE Channel9090clinit*();
BEGIN
    IF Channel9090sinit THEN RETURN END;
    Channel9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Channel9090clinit;
PROCEDURE Channel9090initFields*(this: Channel);
BEGIN
END Channel9090initFields;
PROCEDURE (VAR this: ChannelDesc) m90setVolume9019090pI90rV*(l90volume: INTEGER);
  VAR
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90dz: LONGREAL;
    l90distance: LONGREAL;
    l90horizontal: LONGREAL;
    l90pan: LONGREAL;
    l90level: LONGREAL;
    l90angle: LONGREAL;
  PROCEDURE jif90N839964(): LONGREAL;
  BEGIN
    IF (l90horizontal = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN (l90dx / l90horizontal) END;
  END jif90N839964;
BEGIN
            this.f90volume := l90volume;
            IF (~this.f90spatial) THEN
                jm90setPlaybackVolume9029090hOI(this.f90jouter90Channel, this.f90player, l90volume);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90dx := (this.f90x - jgetf90listenerX(this.f90jouter90Channel));
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (this.f90y - jgetf90listenerY(this.f90jouter90Channel));
            IF jr90exc # NIL THEN RETURN END;
            l90dz := (this.f90z - jgetf90listenerZ(this.f90jouter90Channel));
            IF jr90exc # NIL THEN RETURN END;
            l90distance := Math9090s90sqrt9019090hD((((l90dx * l90dx) + (l90dy * l90dy)) + (l90dz * l90dz)));
            IF jr90exc # NIL THEN RETURN END;
            l90horizontal := Math9090s90hypot9029090hDD(l90dx, l90dz);
            IF jr90exc # NIL THEN RETURN END;
            l90pan := jif90N839964();
            IF jr90exc # NIL THEN RETURN END;
            l90level := (((l90volume * jgetf90masterVolume(this.f90jouter90Channel)) * jgetf90soundShare(this.f90jouter90Channel)) / ((jr90d(10000) * Math9090s90max9029090hID(1, l90distance))));
            IF jr90exc # NIL THEN RETURN END;
            l90angle := ((((l90pan + jr90d(1.0D0))) * Math9090sget90PI()) / jr90d(4.0D0));
            IF jr90exc # NIL THEN RETURN END;
            jm90setVolume9029090hII9090cPlayerComposite(this.f90player, jr90l2i(Math9090s90round9019090hD((l90level * Math9090s90cos9019090hD(l90angle)))), jr90l2i(Math9090s90round9019090hD((l90level * Math9090s90sin9019090hD(l90angle)))));
            IF jr90exc # NIL THEN RETURN END;
END m90setVolume9019090pI90rV;
PROCEDURE Channel9090init9039090pOOI*(this: Channel; l90jouter: Object; l90player: Object; l90volume: INTEGER);
BEGIN
    this.f90jouter90Channel := l90jouter;
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Channel9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90player := l90player;
            this.f90volume := l90volume;
END Channel9090init9039090pOOI;
PROCEDURE Channel9090new9039090pOOI*(l90jouter: Object; l90player: Object; l90volume: INTEGER): Object;
  VAR this: Channel;
BEGIN
    Channel9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Channel9090init9039090pOOI(this, l90jouter, l90player, l90volume);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Channel9090new9039090pOOI;

