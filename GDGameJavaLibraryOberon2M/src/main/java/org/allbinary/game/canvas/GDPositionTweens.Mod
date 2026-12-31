(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPositionTweens extends Object*)
TYPE
  GDPositionTweens* = POINTER TO GDPositionTweensDesc;
  GDPositionTweensDesc* = RECORD (ObjectDesc)
    f90lockObject*: Object;
    f90active*: Object;
    f90sceneTransitions*: Object;
    f90cameraTransitions*: Object;
    f90completed*: Object;
  END;
VAR
  GDPositionTweens9090sinit: BOOLEAN;
PROCEDURE GDPositionTweens9090clinit*();
BEGIN
    IF GDPositionTweens9090sinit THEN RETURN END;
    GDPositionTweens9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPositionTweens9090clinit;
PROCEDURE GDPositionTweens9090initFields*(this: GDPositionTweens);
BEGIN
    this.f90lockObject := Object9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90active := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90sceneTransitions := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cameraTransitions := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90completed := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPositionTweens9090initFields;
PROCEDURE GDPositionTweens9090init9009090p*(this: GDPositionTweens);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPositionTweens9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPositionTweens9090init9009090p;
PROCEDURE GDPositionTweens9090new9009090p*(): Object;
  VAR this: GDPositionTweens;
BEGIN
    GDPositionTweens9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPositionTweens9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPositionTweens9090new9009090p;
(*jparams GDPositionTweens__s_eased_2__pDT _,String*)
PROCEDURE GDPositionTweens9090s90eased9029090pDT*(l90t: LONGREAL; l90easing: Object): LONGREAL;
  VAR
    l90progress: LONGREAL;
    l90inverse: LONGREAL;
    l90center: LONGREAL;
    l90distance: LONGREAL;
    l90u: LONGREAL;
  PROCEDURE ^ jif90N991423(): LONGREAL;
  PROCEDURE ^ jif90N991704(): LONGREAL;
  PROCEDURE ^ jif90N991884(): LONGREAL;
  PROCEDURE ^ jif90N992087(): LONGREAL;
  PROCEDURE ^ jif90N992116(): LONGREAL;
  PROCEDURE ^ jif90N992145(): LONGREAL;
  PROCEDURE ^ jif90N992280(): LONGREAL;
  PROCEDURE ^ jif90N992307(): LONGREAL;
  PROCEDURE ^ jif90N992327(): LONGREAL;
  PROCEDURE jif90N991423(): LONGREAL;
  BEGIN
    IF (l90t >= jr90d(1.0D0)) THEN RETURN 1 ELSE RETURN (jr90d(1.0D0) - Math9090s90pow9029090hID(2, (jr90d(jr90d((-10))) * l90t))) END;
  END jif90N991423;
  PROCEDURE jif90N991704(): LONGREAL;
  BEGIN
    IF (l90t < 0.5D0) THEN RETURN (((jr90d(4.0D0) * l90t) * l90t) * l90t) ELSE RETURN (jr90d(1.0D0) - (((jr90d(4.0D0) * ((jr90d(1.0D0) - l90t))) * ((jr90d(1.0D0) - l90t))) * ((jr90d(1.0D0) - l90t)))) END;
  END jif90N991704;
  PROCEDURE jif90N991884(): LONGREAL;
  BEGIN
    IF (l90t < 0.5D0) THEN RETURN ((jr90d(2.0D0) * l90t) * l90t) ELSE RETURN (jr90d(1.0D0) - ((jr90d(2.0D0) * ((jr90d(1.0D0) - l90t))) * ((jr90d(1.0D0) - l90t)))) END;
  END jif90N991884;
  PROCEDURE jif90N992087(): LONGREAL;
  BEGIN
    IF (l90t < (jr90d(1.0D0) / 2.75D0)) THEN RETURN 0 ELSE RETURN jif90N992116() END;
  END jif90N992087;
  PROCEDURE jif90N992116(): LONGREAL;
  BEGIN
    IF (l90t < (jr90d(2.0D0) / 2.75D0)) THEN RETURN 1.5D0 ELSE RETURN jif90N992145() END;
  END jif90N992116;
  PROCEDURE jif90N992145(): LONGREAL;
  BEGIN
    IF (l90t < (2.5D0 / 2.75D0)) THEN RETURN 2.25D0 ELSE RETURN 2.625D0 END;
  END jif90N992145;
  PROCEDURE jif90N992280(): LONGREAL;
  BEGIN
    IF (l90center = jr90d(0.0D0)) THEN RETURN (l90distance * l90distance) ELSE RETURN ((jif90N992307()) - (l90distance * l90distance)) END;
  END jif90N992280;
  PROCEDURE jif90N992307(): LONGREAL;
  BEGIN
    IF (l90center = 1.5D0) THEN RETURN 1.25D0 ELSE RETURN jif90N992327() END;
  END jif90N992307;
  PROCEDURE jif90N992327(): LONGREAL;
  BEGIN
    IF (l90center = 2.25D0) THEN RETURN 1.0625D0 ELSE RETURN 1.015625D0 END;
  END jif90N992327;
BEGIN
    GDPositionTweens9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        
        IF (jm90equals9019090hT9090cString(jr90str("swingFrom"), l90easing) OR jm90equals9019090hT9090cString(jr90str("easeInBack"), l90easing)) THEN
            l90progress := ((l90t * l90t) * (((2.70158D0 * l90t) - 1.70158D0)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF (jm90equals9019090hT9090cString(jr90str("swingTo"), l90easing) OR jm90equals9019090hT9090cString(jr90str("easeOutBack"), l90easing)) THEN
            l90u := (l90t - jr90d(1.0D0));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90progress := (((l90u * l90u) * (((2.70158D0 * l90u) + 1.70158D0))) + jr90d(1.0D0));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("bouncePast"), l90easing) THEN
            l90center := jif90N992087();
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90distance := ((2.75D0 * l90t) - l90center);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90progress := jif90N992280();
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeOutQuad"), l90easing) THEN
            l90progress := (l90t * ((jr90d(2.0D0) - l90t)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeInOutQuad"), l90easing) THEN
            l90progress := jif90N991884();
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeInOutCubic"), l90easing) THEN
            l90progress := jif90N991704();
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeInOutSine"), l90easing) THEN
            l90progress := (((jr90d(1.0D0) - Math9090s90cos9019090hD((l90t * Math9090sget90PI())))) / jr90d(2.0D0));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeOutSine"), l90easing) THEN
            l90progress := Math9090s90sin9019090hD(((l90t * Math9090sget90PI()) / jr90d(2.0D0)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeOutExpo"), l90easing) THEN
            l90progress := jif90N991423();
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeOutCubic"), l90easing) THEN
            l90inverse := (jr90d(1.0D0) - l90t);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90progress := (jr90d(1.0D0) - ((l90inverse * l90inverse) * l90inverse));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeInCirc"), l90easing) THEN
            l90progress := (jr90d(1.0D0) - Math9090s90sqrt9019090hD(Math9090s90max9029090hID(0, (jr90d(1.0D0) - (l90t * l90t)))));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSIF jm90equals9019090hT9090cString(jr90str("easeInCubic"), l90easing) THEN
            l90progress := ((l90t * l90t) * l90t);
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSE
            l90progress := l90t;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90progress;
    RETURN 0.0D0;
END GDPositionTweens9090s90eased9029090pDT;
(*jparams GDPositionTweens__m_startCamera_7__pOTTDDTJ_rV GDInstructionState,String,String,_,_,String,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startCamera9079090pOTTDDTJ90rV*(l90state: Object; l90name: Object; l90layer90j1: Object; l90x: LONGREAL; l90y: LONGREAL; l90easing: Object; l90duration: LONGINT);
  VAR
    l90prior: Object;
    l90i: INTEGER;
    l90camera: Object;
BEGIN
        IF TRUE THEN
            l90i := (jm90size9009090h9090cArrayList(this.f90cameraTransitions) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90i >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                l90prior := jm90get9019090hI9090cArrayList(this.f90cameraTransitions, l90i);
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90equals9019090hT9090cString(jgetf90name9090cCameraTransition(l90prior), l90name) OR jm90equals9019090hT9090cString(jgetf90layer9090cCameraTransition(l90prior), l90layer90j1)) THEN
                    jm90remove9019090hI9090cArrayList(this.f90cameraTransitions, l90i);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90camera := CameraTransition9090new9079090hOTTDDTJ(l90state, l90name, l90layer90j1, l90x, l90y, l90easing, l90duration);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90update9019090hJ9090cCameraTransition(l90camera, jgetf90start9090cCameraTransition(l90camera))) THEN
                jm90add9019090hO9090cArrayList(this.f90cameraTransitions, l90camera);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90startCamera9079090pOTTDDTJ90rV;
(*jparams GDPositionTweens__m_startSceneVariable_8__pOOTTDTJJ_rV GDSceneGlobals,GDInstructionVariables,String,String,_,String,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startSceneVariable9089090pOOTTDTJJ90rV*(l90scene: Object; l90variables: Object; l90name: Object; l90path: Object; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT);
  VAR
    l90index: INTEGER;
    l90transition: Object;
BEGIN
        IF TRUE THEN
            l90index := (jm90size9009090h9090cArrayList(this.f90sceneTransitions) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90index >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(jgetf90name9090cSceneTransition(jm90get9019090hI9090cArrayList(this.f90sceneTransitions, l90index)), l90name) THEN
                    jm90remove9019090hI9090cArrayList(this.f90sceneTransitions, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90transition := SceneTransition9090new9089090hOOTTDTJJ(l90scene, l90variables, l90name, l90path, l90target, l90easing, l90start, l90duration);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90update9019090hJ9090cSceneTransition(l90transition, l90start)) THEN
                jm90add9019090hO9090cArrayList(this.f90sceneTransitions, l90transition);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90startSceneVariable9089090pOOTTDTJJ90rV;
(*jparams GDPositionTweens__m_startVariable_9__pOTTODTJJZ_rV GDGameLayer,String,String,GDInstructionVariables,_,String,_,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startVariable90999090pOTTODTJJZ90rV*(l90layer90j2: Object; l90name: Object; l90path: Object; l90variables: Object; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
BEGIN
        GDPositionTweens9090u90schedule9019090hO(this.jself, VariableTransition9090new90999090hOTTODTJJZ(l90layer90j2, l90name, l90path, l90variables, l90target, l90easing, l90start, l90duration, l90destroy));
        IF jr90exc # NIL THEN RETURN END;
END m90startVariable90999090pOTTODTJJZ90rV;
(*jparams GDPositionTweens__m_stop_3__pOTZ_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90stop9039090pOTZ90rV*(l90layer90j2: Object; l90name: Object; l90finish: BOOLEAN);
  VAR
    l90item: Object;
    l90index: INTEGER;
BEGIN
        IF TRUE THEN
            l90index := (jm90size9009090h9090cArrayList(this.f90active) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90index >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                l90item := jm90get9019090hI9090cArrayList(this.f90active, l90index);
                IF jr90exc # NIL THEN RETURN END;
                IF ((jgetf90layer9090cTransition(l90item) = l90layer90j2) & jm90equals9019090hT9090cString(jgetf90name9090cTransition(l90item), l90name)) THEN
                    jm90remove9019090hI9090cArrayList(this.f90active, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (l90finish & jm90update9019090hJ9090cTransition(l90item, (jgetf90start9090cTransition(l90item) + jgetf90duration9090cTransition(l90item)))) THEN
                        GDPositionTweens9090u90complete9019090hO(this.jself, l90item);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90stop9039090pOTZ90rV;
PROCEDURE (VAR this: GDPositionTweensDesc) m90clear9009090p90rV*();
BEGIN
        IF TRUE THEN
            jm90clear9009090h9090cArrayList(this.f90active);
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cArrayList(this.f90sceneTransitions);
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cArrayList(this.f90cameraTransitions);
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cWeakHashMap(this.f90completed);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90clear9009090p90rV;
(*jparams GDPositionTweens__m_finished_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90finished9029090pOT90rZ*(l90layer90j2: Object; l90name: Object): BOOLEAN;
BEGIN
        IF TRUE THEN
            RETURN (jm90containsKey9019090hO9090cWeakHashMap(this.f90completed, jgetf90gdObject9090cGDGameLayer(l90layer90j2)) & jm90contains9019090hT9090cHashSet(jm90get9019090hO9090cWeakHashMap(this.f90completed, jgetf90gdObject9090cGDGameLayer(l90layer90j2)), l90name));
        END;
    RETURN FALSE;
END m90finished9029090pOT90rZ;
(*jparams GDPositionTweens__m_complete_1__pO_rV Transition*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90complete9019090pO90rV*(l90transition90j1: Object);
BEGIN
        IF ((jgetf90gdObject9090cGDGameLayer(jgetf90layer9090cTransition(l90transition90j1)) # jgetf90owner9090cTransition(l90transition90j1)) OR jm90isDestroyed9009090h9090cGDGameLayer(jgetf90layer9090cTransition(l90transition90j1))) THEN
            jm90remove9019090hO9090cWeakHashMap(this.f90completed, jgetf90owner9090cTransition(l90transition90j1));
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90completed, jgetf90gdObject9090cGDGameLayer(jgetf90layer9090cTransition(l90transition90j1)))) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90completed, jgetf90gdObject9090cGDGameLayer(jgetf90layer9090cTransition(l90transition90j1)), HashSet9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hT9090cHashSet(jm90get9019090hO9090cWeakHashMap(this.f90completed, jgetf90gdObject9090cGDGameLayer(jgetf90layer9090cTransition(l90transition90j1))), jgetf90name9090cTransition(l90transition90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90complete9019090pO90rV;
(*jparams GDPositionTweens__m_progress_3__pOTJ_rD GDGameLayer,String,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90progress9039090pOTJ90rD*(l90layer90j2: Object; l90name: Object; l90now: LONGINT): LONGREAL;
  VAR
    l90item: Object;
    jfi90N102088: INTEGER;
    jfit90N102088: Object;
  PROCEDURE jif90N1022996(): LONGREAL;
  BEGIN
    IF GDPositionTweens9090u90finished9029090hOT(this.jself, l90layer90j2, l90name) THEN RETURN 1.0D0 ELSE RETURN 0.0D0 END;
  END jif90N1022996;
BEGIN
        IF TRUE THEN
            jfit90N102088 := jm90iterator9009090h(this.f90active);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            jfi90N102088 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N102088) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90item := jm90next9009090h9090cIterator(jfit90N102088);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF (((jgetf90layer9090cTransition(l90item) = l90layer90j2) & (jgetf90owner9090cTransition(l90item) = jgetf90gdObject9090cGDGameLayer(l90layer90j2))) & jm90equals9019090hT9090cString(jgetf90name9090cTransition(l90item), l90name)) THEN
                    RETURN jm90progress9019090hJ9090cTransition(l90item, l90now);
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
            END;
            RETURN jif90N1022996();
        END;
    RETURN 0.0D0;
END m90progress9039090pOTJ90rD;
(*jparams GDPositionTweens__m_playing_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90playing9029090pOT90rZ*(l90layer90j2: Object; l90name: Object): BOOLEAN;
  VAR
    l90item: Object;
    jfi90N102451: INTEGER;
    jfit90N102451: Object;
BEGIN
        IF TRUE THEN
            jfit90N102451 := jm90iterator9009090h(this.f90active);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N102451 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N102451) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90item := jm90next9009090h9090cIterator(jfit90N102451);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (((jgetf90layer9090cTransition(l90item) = l90layer90j2) & (jgetf90owner9090cTransition(l90item) = jgetf90gdObject9090cGDGameLayer(l90layer90j2))) & jm90equals9019090hT9090cString(jgetf90name9090cTransition(l90item), l90name)) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            RETURN FALSE;
        END;
    RETURN FALSE;
END m90playing9029090pOT90rZ;
(*jparams GDPositionTweens__m_start_8__pOTZDTJJZ_rV GDGameLayer,String,_,_,String,_,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90start9089090pOTZDTJJZ90rV*(l90layer90j2: Object; l90name: Object; l90horizontal: BOOLEAN; l90target: LONGREAL; l90easing: Object; l90now: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
BEGIN
        GDPositionTweens9090u90schedule9019090hO(this.jself, Transition9090new9089090hOTZDTJJZ(l90layer90j2, l90name, l90horizontal, l90target, l90easing, l90now, l90duration, l90destroy));
        IF jr90exc # NIL THEN RETURN END;
END m90start9089090pOTZDTJJZ90rV;
(*jparams GDPositionTweens__m_startSize_8__pOTZDTJJZ_rV GDGameLayer,String,_,_,String,_,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startSize9089090pOTZDTJJZ90rV*(l90layer90j2: Object; l90name: Object; l90width: BOOLEAN; l90target: LONGREAL; l90easing: Object; l90now: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
  VAR
    l90item: Object;
  PROCEDURE jif90N1031991(): INTEGER;
  BEGIN
    IF l90width THEN RETURN jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) ELSE RETURN jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) END;
  END jif90N1031991;
BEGIN
        l90item := Transition9090new9089090hOTZDTJJZ(l90layer90j2, l90name, l90width, l90target, l90easing, l90now, l90duration, l90destroy);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90resizing9090cTransition(l90item), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90initialSize9090cTransition(l90item), jif90N1031991());
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90distance9090cTransition(l90item), (l90target - jr90d(jgetf90initialSize9090cTransition(l90item))));
        IF jr90exc # NIL THEN RETURN END;
        GDPositionTweens9090u90schedule9019090hO(this.jself, l90item);
        IF jr90exc # NIL THEN RETURN END;
END m90startSize9089090pOTZDTJJZ90rV;
(*jparams GDPositionTweens__m_startOpacity_7__pOTDTJJZ_rV GDGameLayer,String,_,String,_,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startOpacity9079090pOTDTJJZ90rV*(l90layer90j2: Object; l90name: Object; l90target: LONGREAL; l90easing: Object; l90now: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
  VAR
    l90transition90j1: Object;
BEGIN
        l90transition90j1 := Transition9090new9089090hOTZITJJZ(l90layer90j2, l90name, TRUE, jm90getXP9009090h9090cGDGameLayer(l90layer90j2), l90easing, l90now, l90duration, l90destroy);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90alpha9090cTransition(l90transition90j1), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90initialOpacity9090cTransition(l90transition90j1), jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90distance9090cTransition(l90transition90j1), (Math9090s90max9029090hID(0, Math9090s90min9029090hID(255, l90target)) - jgetf90initialOpacity9090cTransition(l90transition90j1)));
        IF jr90exc # NIL THEN RETURN END;
        GDPositionTweens9090u90schedule9019090hO(this.jself, l90transition90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90startOpacity9079090pOTDTJJZ90rV;
(*jparams GDPositionTweens__m_startScale_8__pOTDDTJJZ_rV GDGameLayer,String,_,_,String,_,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startScale9089090pOTDDTJJZ90rV*(l90layer90j2: Object; l90name: Object; l90x: LONGREAL; l90y: LONGREAL; l90easing: Object; l90now: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
  VAR
    l90transition90j1: Object;
BEGIN
        l90transition90j1 := Transition9090new9089090hOTZITJJZ(l90layer90j2, l90name, TRUE, jm90getXP9009090h9090cGDGameLayer(l90layer90j2), l90easing, l90now, l90duration, l90destroy);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90scaling9090cTransition(l90transition90j1), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90initialScaleX9090cTransition(l90transition90j1), jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90initialScaleY9090cTransition(l90transition90j1), jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90distance9090cTransition(l90transition90j1), (l90x - jgetf90initialScaleX9090cTransition(l90transition90j1)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90otherDistance9090cTransition(l90transition90j1), (l90y - jgetf90initialScaleY9090cTransition(l90transition90j1)));
        IF jr90exc # NIL THEN RETURN END;
        jm90setScalable9009090h9090cGDGameLayer(l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
        GDPositionTweens9090u90schedule9019090hO(this.jself, l90transition90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90startScale9089090pOTDDTJJZ90rV;
(*jparams GDPositionTweens__m_startAngle_7__pOTDTJJZ_rV GDGameLayer,String,_,String,_,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startAngle9079090pOTDTJJZ90rV*(l90layer90j2: Object; l90name: Object; l90target: LONGREAL; l90easing: Object; l90now: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
  VAR
    l90transition90j1: Object;
BEGIN
        l90transition90j1 := Transition9090new9089090hOTZITJJZ(l90layer90j2, l90name, TRUE, jm90getXP9009090h9090cGDGameLayer(l90layer90j2), l90easing, l90now, l90duration, l90destroy);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90angular9090cTransition(l90transition90j1), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90initialAngle9090cTransition(l90transition90j1), jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90distance9090cTransition(l90transition90j1), (l90target - jr90d(jgetf90initialAngle9090cTransition(l90transition90j1))));
        IF jr90exc # NIL THEN RETURN END;
        GDPositionTweens9090u90schedule9019090hO(this.jself, l90transition90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90startAngle9079090pOTDTJJZ90rV;
(*jparams GDPositionTweens__m_startPosition_8__pOTDDTJJZ_rV GDGameLayer,String,_,_,String,_,_,_*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90startPosition9089090pOTDDTJJZ90rV*(l90layer90j2: Object; l90name: Object; l90x: LONGREAL; l90y: LONGREAL; l90easing: Object; l90now: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
  VAR
    l90transition90j1: Object;
BEGIN
        l90transition90j1 := Transition9090new9089090hOTZDTJJZ(l90layer90j2, l90name, TRUE, l90x, l90easing, l90now, l90duration, l90destroy);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90otherDistance9090cTransition(l90transition90j1), (l90y - jr90d(jr90d(jm90getYP9009090h9090cGDGameLayer(l90layer90j2)))));
        IF jr90exc # NIL THEN RETURN END;
        GDPositionTweens9090u90schedule9019090hO(this.jself, l90transition90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90startPosition9089090pOTDDTJJZ90rV;
(*jparams GDPositionTweens__m_schedule_1__pO_rV Transition*)
PROCEDURE (VAR this: GDPositionTweensDesc) m90schedule9019090pO90rV*(l90next: Object);
  VAR
    l90item: Object;
    l90index: INTEGER;
BEGIN
        IF TRUE THEN
            l90index := (jm90size9009090h9090cArrayList(this.f90active) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90index >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                l90item := jm90get9019090hI9090cArrayList(this.f90active, l90index);
                IF jr90exc # NIL THEN RETURN END;
                IF ((jgetf90layer9090cTransition(l90item) = jgetf90layer9090cTransition(l90next)) & jm90equals9019090hT9090cString(jgetf90name9090cTransition(l90item), jgetf90name9090cTransition(l90next))) THEN
                    jm90remove9019090hI9090cArrayList(this.f90active, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90containsKey9019090hO9090cWeakHashMap(this.f90completed, jgetf90gdObject9090cGDGameLayer(jgetf90layer9090cTransition(l90next))) THEN
                jm90remove9019090hT9090cHashSet(jm90get9019090hO9090cWeakHashMap(this.f90completed, jgetf90gdObject9090cGDGameLayer(jgetf90layer9090cTransition(l90next))), jgetf90name9090cTransition(l90next));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90update9019090hJ9090cTransition(l90next, jgetf90start9090cTransition(l90next)) THEN
                GDPositionTweens9090u90complete9019090hO(this.jself, l90next);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90add9019090hO9090cArrayList(this.f90active, l90next);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90schedule9019090pO90rV;
PROCEDURE (VAR this: GDPositionTweensDesc) m90update9019090pJ90rV*(l90now: LONGINT);
  VAR
    l90index: INTEGER;
    l90transition90j1: Object;
BEGIN
        IF TRUE THEN
            l90index := (jm90size9009090h9090cArrayList(this.f90cameraTransitions) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90index >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                IF jm90update9019090hJ9090cCameraTransition(jm90get9019090hI9090cArrayList(this.f90cameraTransitions, l90index), l90now) THEN
                    jm90remove9019090hI9090cArrayList(this.f90cameraTransitions, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := (jm90size9009090h9090cArrayList(this.f90sceneTransitions) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90index >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                IF jm90update9019090hJ9090cSceneTransition(jm90get9019090hI9090cArrayList(this.f90sceneTransitions, l90index), l90now) THEN
                    jm90remove9019090hI9090cArrayList(this.f90sceneTransitions, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := (jm90size9009090h9090cArrayList(this.f90active) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90index >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                l90transition90j1 := jm90get9019090hI9090cArrayList(this.f90active, l90index);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90update9019090hJ9090cTransition(l90transition90j1, l90now) THEN
                    jm90remove9019090hI9090cArrayList(this.f90active, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                    GDPositionTweens9090u90complete9019090hO(this.jself, l90transition90j1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90update9019090pJ90rV;

(*jclass CameraTransition extends Object*)
(*jouter CameraTransition GDPositionTweens static*)
TYPE
  CameraTransition* = POINTER TO CameraTransitionDesc;
  CameraTransitionDesc* = RECORD (ObjectDesc)
    f90state*: Object;
    f90name*: Object;
    f90layer*: Object;
    f90easing*: Object;
    f90fromX*: INTEGER;
    f90fromY*: INTEGER;
    f90toX*: LONGREAL;
    f90toY*: LONGREAL;
    f90start*: LONGINT;
    f90duration*: LONGINT;
  END;
VAR
  CameraTransition9090sinit: BOOLEAN;
PROCEDURE CameraTransition9090clinit*();
BEGIN
    IF CameraTransition9090sinit THEN RETURN END;
    CameraTransition9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END CameraTransition9090clinit;
PROCEDURE CameraTransition9090initFields*(this: CameraTransition);
BEGIN
END CameraTransition9090initFields;
PROCEDURE CameraTransition9090init9079090pOTTDDTJ*(this: CameraTransition; l90state: Object; l90name: Object; l90layer90j1: Object; l90x: LONGREAL; l90y: LONGREAL; l90easing: Object; l90duration: LONGINT);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    CameraTransition9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90state := l90state;
            this.f90name := l90name;
            this.f90layer := l90layer90j1;
            this.f90easing := l90easing;
            this.f90fromX := jm90cameraLeft9019090hT9090cGDInstructionState(l90state, l90layer90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90fromY := jm90cameraTop9019090hT9090cGDInstructionState(l90state, l90layer90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90toX := l90x;
            this.f90toY := l90y;
            this.f90start := jm90sceneTime9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            this.f90duration := l90duration;
END CameraTransition9090init9079090pOTTDDTJ;
PROCEDURE CameraTransition9090new9079090pOTTDDTJ*(l90state: Object; l90name: Object; l90layer90j1: Object; l90x: LONGREAL; l90y: LONGREAL; l90easing: Object; l90duration: LONGINT): Object;
  VAR this: CameraTransition;
BEGIN
    CameraTransition9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    CameraTransition9090init9079090pOTTDDTJ(this, l90state, l90name, l90layer90j1, l90x, l90y, l90easing, l90duration);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END CameraTransition9090new9079090pOTTDDTJ;
PROCEDURE (VAR this: CameraTransitionDesc) m90update9019090pJ90rZ*(l90now: LONGINT): BOOLEAN;
  VAR
    l90t: LONGREAL;
    l90progress: LONGREAL;
  PROCEDURE ^ jif90N993522(): LONGREAL;
  PROCEDURE ^ jif90N993678(): LONGREAL;
  PROCEDURE jif90N993522(): LONGREAL;
  BEGIN
    IF (this.f90duration <= 0) THEN RETURN 1 ELSE RETURN Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, (jr90d(jr90d(((l90now - this.f90start)))) / jr90d(this.f90duration)))) END;
  END jif90N993522;
  PROCEDURE jif90N993678(): LONGREAL;
  BEGIN
    IF (l90t >= jr90d(1.0D0)) THEN RETURN 1 ELSE RETURN GDPositionTweens9090s90eased9029090hDT(l90t, this.f90easing) END;
  END jif90N993678;
BEGIN
            l90t := jif90N993522();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90progress := jif90N993678();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, this.f90layer, jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90fromX)) + (((this.f90toX - jr90d(jr90d(this.f90fromX)))) * l90progress)))), jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90fromY)) + (((this.f90toY - jr90d(jr90d(this.f90fromY)))) * l90progress)))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (l90t >= jr90d(1.0D0));
    RETURN FALSE;
END m90update9019090pJ90rZ;

(*jclass SceneTransition extends Object*)
(*jouter SceneTransition GDPositionTweens static*)
TYPE
  SceneTransition* = POINTER TO SceneTransitionDesc;
  SceneTransitionDesc* = RECORD (ObjectDesc)
    f90scene*: Object;
    f90variables*: Object;
    f90name*: Object;
    f90path*: Object;
    f90easing*: Object;
    f90initial*: LONGREAL;
    f90target*: LONGREAL;
    f90start*: LONGINT;
    f90duration*: LONGINT;
  END;
VAR
  SceneTransition9090sinit: BOOLEAN;
PROCEDURE SceneTransition9090clinit*();
BEGIN
    IF SceneTransition9090sinit THEN RETURN END;
    SceneTransition9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END SceneTransition9090clinit;
PROCEDURE SceneTransition9090initFields*(this: SceneTransition);
BEGIN
END SceneTransition9090initFields;
PROCEDURE SceneTransition9090init9089090pOOTTDTJJ*(this: SceneTransition; l90scene: Object; l90variables: Object; l90name: Object; l90path: Object; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT);
  VAR
    l90value: Object;
  PROCEDURE jif90N995322(): LONGREAL;
  BEGIN
    IF jisa90Number(l90value) THEN RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(l90value))) ELSE RETURN 0 END;
  END jif90N995322;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    SceneTransition9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90scene := l90scene;
            this.f90variables := l90variables;
            this.f90name := l90name;
            this.f90path := l90path;
            this.f90target := l90target;
            this.f90easing := l90easing;
            this.f90start := l90start;
            this.f90duration := l90duration;
            l90value := jm90get9029090hOT9090cGDInstructionVariables(l90variables, l90scene, l90path);
            IF jr90exc # NIL THEN RETURN END;
            this.f90initial := jif90N995322();
            IF jr90exc # NIL THEN RETURN END;
END SceneTransition9090init9089090pOOTTDTJJ;
PROCEDURE SceneTransition9090new9089090pOOTTDTJJ*(l90scene: Object; l90variables: Object; l90name: Object; l90path: Object; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT): Object;
  VAR this: SceneTransition;
BEGIN
    SceneTransition9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    SceneTransition9090init9089090pOOTTDTJJ(this, l90scene, l90variables, l90name, l90path, l90target, l90easing, l90start, l90duration);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END SceneTransition9090new9089090pOOTTDTJJ;
PROCEDURE (VAR this: SceneTransitionDesc) m90update9019090pJ90rZ*(l90now: LONGINT): BOOLEAN;
  VAR
    l90t: LONGREAL;
    l90value90j1: LONGREAL;
  PROCEDURE ^ jif90N995611(): LONGREAL;
  PROCEDURE ^ jif90N995767(): LONGREAL;
  PROCEDURE jif90N995611(): LONGREAL;
  BEGIN
    IF (this.f90duration <= 0) THEN RETURN 1 ELSE RETURN Math9090s90min9029090hID(1, Math9090s90max9029090hID(0, (jr90d(jr90d(((l90now - this.f90start)))) / jr90d(this.f90duration)))) END;
  END jif90N995611;
  PROCEDURE jif90N995767(): LONGREAL;
  BEGIN
    IF (l90t >= jr90d(1.0D0)) THEN RETURN this.f90target ELSE RETURN (this.f90initial + (((this.f90target - this.f90initial)) * GDPositionTweens9090s90eased9029090hDT(l90t, this.f90easing))) END;
  END jif90N995767;
BEGIN
            l90t := jif90N995611();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90value90j1 := jif90N995767();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, this.f90scene, this.f90path, l90value90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (l90t >= jr90d(1.0D0));
    RETURN FALSE;
END m90update9019090pJ90rZ;

(*jclass Transition extends Object*)
(*jouter Transition GDPositionTweens static*)
TYPE
  Transition* = POINTER TO TransitionDesc;
  TransitionDesc* = RECORD (ObjectDesc)
    f90layer*: Object;
    f90owner*: Object;
    f90name*: Object;
    f90horizontal*: BOOLEAN;
    f90distance*: LONGREAL;
    f90angular*: BOOLEAN;
    f90resizing*: BOOLEAN;
    f90scaling*: BOOLEAN;
    f90initialScaleX*: REAL;
    f90initialScaleY*: REAL;
    f90initialSize*: INTEGER;
    f90alpha*: BOOLEAN;
    f90initialOpacity*: REAL;
    f90initialAngle*: INTEGER;
    f90easing*: Object;
    f90start*: LONGINT;
    f90duration*: LONGINT;
    f90destroy*: BOOLEAN;
    f90advanced*: INTEGER;
    f90otherDistance*: LONGREAL;
    f90otherAdvanced*: INTEGER;
  END;
VAR
  Transition9090sinit: BOOLEAN;
PROCEDURE Transition9090clinit*();
BEGIN
    IF Transition9090sinit THEN RETURN END;
    Transition9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Transition9090clinit;
PROCEDURE Transition9090initFields*(this: Transition);
BEGIN
END Transition9090initFields;
PROCEDURE Transition9090init9089090pOTZDTJJZ*(this: Transition; l90layer90j2: Object; l90name: Object; l90horizontal: BOOLEAN; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
  PROCEDURE jif90N997302(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90getXP9009090h9090cGDGameLayer(l90layer90j2) ELSE RETURN jm90getYP9009090h9090cGDGameLayer(l90layer90j2) END;
  END jif90N997302;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Transition9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90layer := l90layer90j2;
            this.f90owner := jgetf90gdObject9090cGDGameLayer(l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
            this.f90name := l90name;
            this.f90horizontal := l90horizontal;
            this.f90distance := (l90target - jr90d(jr90d((jif90N997302()))));
            IF jr90exc # NIL THEN RETURN END;
            this.f90easing := l90easing;
            this.f90start := l90start;
            this.f90duration := l90duration;
            this.f90destroy := l90destroy;
END Transition9090init9089090pOTZDTJJZ;
PROCEDURE Transition9090new9089090pOTZDTJJZ*(l90layer90j2: Object; l90name: Object; l90horizontal: BOOLEAN; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN): Object;
  VAR this: Transition;
BEGIN
    Transition9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Transition9090init9089090pOTZDTJJZ(this, l90layer90j2, l90name, l90horizontal, l90target, l90easing, l90start, l90duration, l90destroy);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Transition9090new9089090pOTZDTJJZ;
PROCEDURE (VAR this: TransitionDesc) m90progress9019090pJ90rD*(l90now: LONGINT): LONGREAL;
  PROCEDURE jif90N997655(): LONGREAL;
  BEGIN
    IF (this.f90duration <= 0) THEN RETURN 1.0D0 ELSE RETURN Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, (jr90d(jr90d(((l90now - this.f90start)))) / jr90d(this.f90duration)))) END;
  END jif90N997655;
BEGIN
            RETURN jif90N997655();
    RETURN 0.0D0;
END m90progress9019090pJ90rD;
PROCEDURE (VAR this: TransitionDesc) m90update9019090pJ90rZ*(l90now: LONGINT): BOOLEAN;
  VAR
    l90t: LONGREAL;
BEGIN
            IF ((jgetf90gdObject9090cString(this.f90layer) # this.f90owner) OR jm90isDestroyed9009090h9090cString(this.f90layer)) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90t := Transition9090u90progress9019090hJ(this.jself, l90now);
            IF jr90exc # NIL THEN RETURN FALSE END;
            Transition9090u90apply9019090hD(this.jself, GDPositionTweens9090s90eased9029090hDT(l90t, this.f90easing));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((l90t >= jr90d(1.0D0)) & this.f90destroy) THEN
                jm90setDestroyed9019090hZ9090cString(this.f90layer, TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (l90t >= jr90d(1.0D0));
    RETURN FALSE;
END m90update9019090pJ90rZ;
PROCEDURE (VAR this: TransitionDesc) m90apply9019090pD90rV*(l90progress: LONGREAL);
  VAR
    l90amount: INTEGER;
    l90delta: INTEGER;
    l90otherAmount: INTEGER;
    l90otherDelta: INTEGER;
    l90dimension: INTEGER;
  PROCEDURE ^ jif90N998636(): INTEGER;
  PROCEDURE ^ jif90N9986995(): INTEGER;
  PROCEDURE ^ jif90N99991399(): INTEGER;
  PROCEDURE ^ jif90N99991899(): INTEGER;
  PROCEDURE jif90N998636(): INTEGER;
  BEGIN
    IF this.f90horizontal THEN RETURN l90delta ELSE RETURN l90otherDelta END;
  END jif90N998636;
  PROCEDURE jif90N9986995(): INTEGER;
  BEGIN
    IF this.f90horizontal THEN RETURN l90otherDelta ELSE RETURN l90delta END;
  END jif90N9986995;
  PROCEDURE jif90N99991399(): INTEGER;
  BEGIN
    IF this.f90horizontal THEN RETURN l90dimension ELSE RETURN jgetf90width(jgetf90gdObject9090cString(this.f90layer)) END;
  END jif90N99991399;
  PROCEDURE jif90N99991899(): INTEGER;
  BEGIN
    IF this.f90horizontal THEN RETURN jgetf90height(jgetf90gdObject9090cString(this.f90layer)) ELSE RETURN l90dimension END;
  END jif90N99991899;
BEGIN
            l90amount := jr90l2i(Math9090s90round9019090hD((this.f90distance * l90progress)));
            IF jr90exc # NIL THEN RETURN END;
            l90delta := (l90amount - this.f90advanced);
            IF jr90exc # NIL THEN RETURN END;
            this.f90advanced := l90amount;
            l90otherAmount := jr90l2i(Math9090s90round9019090hD((this.f90otherDistance * l90progress)));
            IF jr90exc # NIL THEN RETURN END;
            l90otherDelta := (l90otherAmount - this.f90otherAdvanced);
            IF jr90exc # NIL THEN RETURN END;
            this.f90otherAdvanced := l90otherAmount;
            IF this.f90scaling THEN
                jr90setget(jgetf90scaleX9090cGDObject(this.f90owner), jr90d2f(((jr90d(this.f90initialScaleX) + (this.f90distance * l90progress)))));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleY9090cGDObject(this.f90owner), jr90d2f(((jr90d(this.f90initialScaleY) + (this.f90otherDistance * l90progress)))));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cString(this.f90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF this.f90resizing THEN
                l90dimension := Math9090s90max9029090hII(0, (this.f90initialSize + l90amount));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9029090hII(jgetf90gdObject9090cString(this.f90layer), jif90N99991399(), jif90N99991899());
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9009090h9090cString(this.f90layer);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF this.f90alpha THEN
                jr90setget(jgetf90opacity(jgetf90gdObject9090cString(this.f90layer)), jr90d2f(((jr90d(this.f90initialOpacity) + (this.f90distance * l90progress)))));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cString(this.f90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF this.f90angular THEN
                IF (l90delta # 0) THEN
                    jm90setAngle9029090hIT(jgetf90gdObject9090cString(this.f90layer), jr90i16(((this.f90initialAngle + l90amount))), this.f90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF ((l90delta # 0) OR (l90otherDelta # 0)) THEN
                jm90setPosition9039090hIII9090cString(this.f90layer, (jm90getXP9009090h9090cString(this.f90layer) + (jif90N998636())), (jm90getYP9009090h9090cString(this.f90layer) + (jif90N9986995())), jm90getZP9009090h9090cString(this.f90layer));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cString(this.f90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90apply9019090pD90rV;

(*jclass VariableTransition extends Transition*)
(*jouter VariableTransition GDPositionTweens static*)
TYPE
  VariableTransition* = POINTER TO VariableTransitionDesc;
  VariableTransitionDesc* = RECORD (TransitionDesc)
    f90variables*: Object;
    f90path*: Object;
    f90initial*: LONGREAL;
    f90target*: LONGREAL;
  END;
VAR
  VariableTransition9090sinit: BOOLEAN;
PROCEDURE VariableTransition9090clinit*();
BEGIN
    IF VariableTransition9090sinit THEN RETURN END;
    VariableTransition9090sinit := TRUE;
    Transition9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END VariableTransition9090clinit;
PROCEDURE VariableTransition9090initFields*(this: VariableTransition);
BEGIN
END VariableTransition9090initFields;
PROCEDURE VariableTransition9090init90999090pOTTODTJJZ*(this: VariableTransition; l90layer90j2: Object; l90name: Object; l90path: Object; l90variables: Object; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN);
  VAR
    l90value: Object;
  PROCEDURE jif90N99999930(): LONGREAL;
  BEGIN
    IF jisa90Number(l90value) THEN RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(l90value))) ELSE RETURN 0.0D0 END;
  END jif90N99999930;
BEGIN
            Transition9090init9089090hOTZITJJZ(this, l90layer90j2, l90name, TRUE, jm90getXP9009090h9090cGDGameLayer(l90layer90j2), l90easing, l90start, l90duration, l90destroy);
            IF jr90exc # NIL THEN RETURN END;
            VariableTransition9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
            this.f90variables := l90variables;
            this.f90path := l90path;
            this.f90target := l90target;
            l90value := jm90get9029090hOT9090cGDInstructionVariables(l90variables, this.f90owner, l90path);
            IF jr90exc # NIL THEN RETURN END;
            this.f90initial := jif90N99999930();
            IF jr90exc # NIL THEN RETURN END;
END VariableTransition9090init90999090pOTTODTJJZ;
PROCEDURE VariableTransition9090new90999090pOTTODTJJZ*(l90layer90j2: Object; l90name: Object; l90path: Object; l90variables: Object; l90target: LONGREAL; l90easing: Object; l90start: LONGINT; l90duration: LONGINT; l90destroy: BOOLEAN): Object;
  VAR this: VariableTransition;
BEGIN
    VariableTransition9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    VariableTransition9090init90999090pOTTODTJJZ(this, l90layer90j2, l90name, l90path, l90variables, l90target, l90easing, l90start, l90duration, l90destroy);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END VariableTransition9090new90999090pOTTODTJJZ;
PROCEDURE (VAR this: VariableTransitionDesc) m90apply9019090pD90rV*(l90progress: LONGREAL);
  PROCEDURE jif90N100266(): LONGREAL;
  BEGIN
    IF (l90progress = 1.0D0) THEN RETURN this.f90target ELSE RETURN (this.f90initial + (((this.f90target - this.f90initial)) * l90progress)) END;
  END jif90N100266;
BEGIN
            jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, this.f90owner, this.f90path, jif90N100266());
            IF jr90exc # NIL THEN RETURN END;
END m90apply9019090pD90rV;

