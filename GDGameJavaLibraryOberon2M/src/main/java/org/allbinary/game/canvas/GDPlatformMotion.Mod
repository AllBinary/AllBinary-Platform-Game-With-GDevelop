(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPlatformMotion extends Object*)
TYPE
  GDPlatformMotion* = POINTER TO GDPlatformMotionDesc;
  GDPlatformMotionDesc* = RECORD (ObjectDesc)
    f90bodies*: Object;
    f90bounds*: Object;
    f90surfaces*: Object;
    f90ladders*: Object;
  END;
VAR
  GDPlatformMotion9090sinit: BOOLEAN;
  GDPlatformMotion9090sv90WHOLE90OBJECT*: JIntArray;
PROCEDURE GDPlatformMotion9090sget90WHOLE90OBJECT*(): JIntArray; BEGIN GDPlatformMotion9090clinit(); RETURN GDPlatformMotion9090sv90WHOLE90OBJECT END GDPlatformMotion9090sget90WHOLE90OBJECT;
PROCEDURE GDPlatformMotion9090sset90WHOLE90OBJECT*(v: JIntArray): JIntArray; BEGIN GDPlatformMotion9090clinit(); GDPlatformMotion9090sv90WHOLE90OBJECT := v; RETURN v END GDPlatformMotion9090sset90WHOLE90OBJECT;
PROCEDURE GDPlatformMotion9090clinit*();
BEGIN
    IF GDPlatformMotion9090sinit THEN RETURN END;
    GDPlatformMotion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDPlatformMotion9090sv90WHOLE90OBJECT := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformMotion9090clinit;
PROCEDURE GDPlatformMotion9090initFields*(this: GDPlatformMotion);
BEGIN
    this.f90bodies := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90bounds := IdentityHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90surfaces := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ladders := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformMotion9090initFields;
PROCEDURE GDPlatformMotion9090init9009090p*(this: GDPlatformMotion);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPlatformMotion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformMotion9090init9009090p;
PROCEDURE GDPlatformMotion9090new9009090p*(): Object;
  VAR this: GDPlatformMotion;
BEGIN
    GDPlatformMotion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPlatformMotion9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPlatformMotion9090new9009090p;
(*jparams GDPlatformMotion__m_body_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90body9019090pO90rO*(l90layer: Object): Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90bodies, l90layer)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90bodies, l90layer, GDPlatformMotion90Body9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cWeakHashMap(this.f90bodies, l90layer);
    RETURN NIL;
END m90body9019090pO90rO;
PROCEDURE (VAR this: GDPlatformMotionDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cArrayList(this.f90surfaces);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90ladders);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90bodies);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cIdentityHashMap(this.f90bounds);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDPlatformMotionDesc) m90beginFrame9009090p90rV*();
BEGIN
        jm90clear9009090h9090cArrayList(this.f90surfaces);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90ladders);
        IF jr90exc # NIL THEN RETURN END;
END m90beginFrame9009090p90rV;
(*jparams GDPlatformMotion__m_addLadders_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90addLadders9019090pO90rV*(l90platforms: Object);
BEGIN
        jm90add9019090hO9090cArrayList(this.f90ladders, l90platforms);
        IF jr90exc # NIL THEN RETURN END;
END m90addLadders9019090pO90rV;
(*jparams GDPlatformMotion__m_addLadders_2__pOAI_rV BasicArrayList,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90addLadders9029090pOAI90rV*(l90platforms: Object; l90rectangles: JIntArray);
BEGIN
        GDPlatformMotion9090u90addLadders9019090hO(this.jself, l90platforms);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hOAI9090cIdentityHashMap(this.f90bounds, l90platforms, l90rectangles);
        IF jr90exc # NIL THEN RETURN END;
END m90addLadders9029090pOAI90rV;
(*jparams GDPlatformMotion__m_addJumpThroughTiles_2__pOAI_rV BasicArrayList,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90addJumpThroughTiles9029090pOAI90rV*(l90platforms: Object; l90rectangles: JIntArray);
  VAR
    l90i: INTEGER;
BEGIN
        GDPlatformMotion9090u90addSurfaces9029090hOAI(this.jself, l90platforms, l90rectangles);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90platforms)) DO
            IF jr90exc # NIL THEN RETURN END;
            GDPlatformMotion9090u90jumpThrough9029090hOZ(this.jself, jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90platforms, l90i)), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addJumpThroughTiles9029090pOAI90rV;
(*jparams GDPlatformMotion__m_onLadder_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90onLadder9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN jgetf90climbing9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer));
    RETURN FALSE;
END m90onLadder9019090pO90rZ;
(*jparams GDPlatformMotion__m_nearLadder_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90nearLadder9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90mid: INTEGER;
    l90ladder: Object;
    l90rectangles: JIntArray;
    l90left: INTEGER;
    l90top: INTEGER;
    l90r: INTEGER;
    l90i: INTEGER;
    l90list: Object;
    jfi90N992713: INTEGER;
    jfit90N992713: Object;
BEGIN
        l90mid := (jm90getXP9009090h9090cGDGameLayer(l90layer) + jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N992713 := jm90iterator9009090h(this.f90ladders);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N992713 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N992713) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90list := jm90next9009090h9090cIterator(jfit90N992713);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := 0;
            LOOP
                IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90list))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                l90ladder := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90list, l90i));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isDestroyed9009090h9090cGDGameLayer(l90ladder) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90containsKey9019090hO9090cIdentityHashMap(this.f90bounds, l90list) THEN
                    l90rectangles := jr90toIntArray(jm90get9019090hO9090cIdentityHashMap(this.f90bounds, l90list));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90r := 0;
            WHILE (l90r < jr90alen(l90rectangles)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                        l90left := (jm90getXP9009090h9090cGDGameLayer(l90ladder) + l90rectangles.a[l90r]);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90top := (jm90getYP9009090h9090cGDGameLayer(l90ladder) + l90rectangles.a[(l90r + 1)]);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF ((((l90mid >= l90left) & (l90mid < (l90left + l90rectangles.a[(l90r + 2)]))) & (jm90getY29009090h9090cGDGameLayer(l90layer) > l90top)) & (jm90getYP9009090h9090cGDGameLayer(l90layer) < (l90top + l90rectangles.a[(l90r + 3)]))) THEN
                            RETURN TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                l90r := (l90r + 4);
                IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((((l90mid >= jm90getXP9009090h9090cGDGameLayer(l90ladder)) & (l90mid < jm90getX29009090h9090cGDGameLayer(l90ladder))) & (jm90getY29009090h9090cGDGameLayer(l90layer) > jm90getYP9009090h9090cGDGameLayer(l90ladder))) & (jm90getYP9009090h9090cGDGameLayer(l90layer) < jm90getY29009090h9090cGDGameLayer(l90ladder))) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90nearLadder9019090pO90rZ;
(*jparams GDPlatformMotion__m_addSurfaces_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90addSurfaces9019090pO90rV*(l90platforms: Object);
BEGIN
        jm90add9019090hO9090cArrayList(this.f90surfaces, l90platforms);
        IF jr90exc # NIL THEN RETURN END;
END m90addSurfaces9019090pO90rV;
(*jparams GDPlatformMotion__m_contains_3__pOII_rZ GDGameLayer,_,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90contains9039090pOII90rZ*(l90target: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90rectangles: JIntArray;
    l90left: INTEGER;
    l90top: INTEGER;
    l90r: INTEGER;
    l90list: Object;
    jfi90N993822: INTEGER;
    jfit90N993822: Object;
BEGIN
        jfit90N993822 := jm90iterator9009090h(jm90keySet9009090h9090cIdentityHashMap(this.f90bounds));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N993822 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N993822) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90list := jm90next9009090h9090cIterator(jfit90N993822);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90contains9019090hO9090cBasicArrayList(l90list, l90target)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90rectangles := jr90toIntArray(jm90get9019090hO9090cIdentityHashMap(this.f90bounds, l90list));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90r := 0;
            WHILE (l90r < jr90alen(l90rectangles)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90left := (jm90getXP9009090h9090cGDGameLayer(l90target) + l90rectangles.a[l90r]);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90top := (jm90getYP9009090h9090cGDGameLayer(l90target) + l90rectangles.a[(l90r + 1)]);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((((l90x >= l90left) & (l90x < (l90left + l90rectangles.a[(l90r + 2)]))) & (l90y >= l90top)) & (l90y < (l90top + l90rectangles.a[(l90r + 3)]))) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90r := (l90r + 4);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
                EXIT;
            END;
        END;
        RETURN ((((l90x >= jm90getXP9009090h9090cGDGameLayer(l90target)) & (l90x < jm90getX29009090h9090cGDGameLayer(l90target))) & (l90y >= jm90getYP9009090h9090cGDGameLayer(l90target))) & (l90y < jm90getY29009090h9090cGDGameLayer(l90target)));
    RETURN FALSE;
END m90contains9039090pOII90rZ;
(*jparams GDPlatformMotion__m_addSurfaces_2__pOAI_rV BasicArrayList,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90addSurfaces9029090pOAI90rV*(l90platforms: Object; l90rectangles: JIntArray);
BEGIN
        GDPlatformMotion9090u90addSurfaces9019090hO(this.jself, l90platforms);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hOAI9090cIdentityHashMap(this.f90bounds, l90platforms, l90rectangles);
        IF jr90exc # NIL THEN RETURN END;
END m90addSurfaces9029090pOAI90rV;
(*jparams GDPlatformMotion__m_falling_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90falling9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (jgetf90vy9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)) > jr90d(0));
    RETURN FALSE;
END m90falling9019090pO90rZ;
(*jparams GDPlatformMotion__m_grounded_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90grounded9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN jgetf90grounded9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer));
    RETURN FALSE;
END m90grounded9019090pO90rZ;
(*jparams GDPlatformMotion__m_markFootOrigin_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90markFootOrigin9019090pO90rV*(l90layer: Object);
BEGIN
        jr90setget(jgetf90footOrigin9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90markFootOrigin9019090pO90rV;
(*jparams GDPlatformMotion__m_canJump_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90canJump9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((~jgetf90paused9090cGDPlatformMotion90Body(l90body)) & ((jgetf90canJump9090cGDPlatformMotion90Body(l90body) OR (jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body) > 0))));
    RETURN FALSE;
END m90canJump9019090pO90rZ;
(*jparams GDPlatformMotion__m_allowJump_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90allowJump9019090pO90rV*(l90layer: Object);
BEGIN
        jr90setget(jgetf90canJump9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90allowJump9019090pO90rV;
(*jparams GDPlatformMotion__m_jumpSpeed_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90jumpSpeed9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jgetf90jumpSpeed9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer));
    RETURN 0.0D0;
END m90jumpSpeed9019090pO90rD;
(*jparams GDPlatformMotion__m_configureEvaluator_6__pODDDDD_rV BasicArrayList,_,_,_,_,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90configureEvaluator9069090pODDDDD90rV*(l90characters: Object; l90gravity: LONGREAL; l90maxFall: LONGREAL; l90maxSpeed: LONGREAL; l90sustain: LONGREAL; l90height: LONGREAL);
  VAR
    l90layer: Object;
    l90body: Object;
    l90index: INTEGER;
BEGIN
        l90index := 0;
        LOOP
            IF ~((l90index < jm90size9009090h9090cBasicArrayList(l90characters))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90characters, l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            IF jgetf90evaluator9090cGDPlatformMotion90Body(l90body) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90evaluator9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90gravity9090cGDPlatformMotion90Body(l90body), l90gravity);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90maxFall9090cGDPlatformMotion90Body(l90body), l90maxFall);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90maxSpeed9090cGDPlatformMotion90Body(l90body), l90maxSpeed);
            IF jr90exc # NIL THEN RETURN END;
            GDPlatformMotion9090u90setJumpSustain9029090hOD(this.jself, l90layer, l90sustain);
            IF jr90exc # NIL THEN RETURN END;
            GDPlatformMotion9090u90jumpHeight9029090hOD(this.jself, l90layer, l90height);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90index := l90index + 1;
        END;
END m90configureEvaluator9069090pODDDDD90rV;
(*jparams GDPlatformMotion__m_gravity_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90gravity9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jgetf90gravity9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer));
    RETURN 0.0D0;
END m90gravity9019090pO90rD;
(*jparams GDPlatformMotion__m_maxFall_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90maxFall9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jgetf90maxFall9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer));
    RETURN 0.0D0;
END m90maxFall9019090pO90rD;
(*jparams GDPlatformMotion__m_sustain_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90sustain9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jgetf90sustainDuration9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer));
    RETURN 0.0D0;
END m90sustain9019090pO90rD;
(*jparams GDPlatformMotion__m_gravity_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90gravity9029090pOD90rV*(l90layer: Object; l90value: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90gravity9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hID(0, l90value));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90customGravity9090cGDPlatformMotion90Body(l90body), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90gravity9029090pOD90rV;
(*jparams GDPlatformMotion__m_maxFall_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90maxFall9029090pOD90rV*(l90layer: Object; l90value: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90maxFall9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hID(0, l90value));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90customMaxFall9090cGDPlatformMotion90Body(l90body), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90maxFall9029090pOD90rV;
(*jparams GDPlatformMotion__m_sustain_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90sustain9029090pOD90rV*(l90layer: Object; l90value: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90sustainDuration9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hID(0, l90value));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90customSustain9090cGDPlatformMotion90Body(l90body), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90sustain9029090pOD90rV;
(*jparams GDPlatformMotion__m_jumpHeight_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90jumpHeight9029090pOD90rV*(l90layer: Object; l90height: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        GDPlatformMotion9090u90jumpSpeed9029090hOD(this.jself, l90layer, GDPlatformerTrajectory9090s90speedForHeight9049090hDDDD(l90height, jgetf90sustainDuration9090cGDPlatformMotion90Body(l90body), jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body)));
        IF jr90exc # NIL THEN RETURN END;
END m90jumpHeight9029090pOD90rV;
(*jparams GDPlatformMotion__m_drawJump_2__pOO_rV GDGameLayer,GDPrimitiveDrawing*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90drawJump9029090pOO90rV*(l90layer: Object; l90painter: Object);
  VAR
    l90body: Object;
    l90frequency: INTEGER;
    l90samples: INTEGER;
    l90x90j1: JIntArray;
    l90held: JIntArray;
    l90released: JIntArray;
    l90speed: LONGREAL;
    l90time: LONGREAL;
    l90index: INTEGER;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90frequency := 30;
        l90samples := (3 * l90frequency);
        IF jr90exc # NIL THEN RETURN END;
        l90x90j1 := jr90newIntArray(l90samples);
        IF jr90exc # NIL THEN RETURN END;
        l90held := jr90newIntArray(l90samples);
        IF jr90exc # NIL THEN RETURN END;
        l90released := jr90newIntArray(l90samples);
        IF jr90exc # NIL THEN RETURN END;
        l90speed := GDPlatformMotion9090u90maximumSpeed9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90samples) DO
            IF jr90exc # NIL THEN RETURN END;
            l90time := (jr90d(l90index) / jr90d(jr90d(l90frequency)));
            IF jr90exc # NIL THEN RETURN END;
            l90x90j1.a[l90index] := jr90l2i(Math9090s90round9019090hD((l90speed * l90time)));
            IF jr90exc # NIL THEN RETURN END;
            l90held.a[l90index] := jr90l2i(Math9090s90round9019090hD(GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(l90time, jgetf90sustainDuration9090cGDPlatformMotion90Body(l90body), jgetf90jumpSpeed9090cGDPlatformMotion90Body(l90body), jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body))));
            IF jr90exc # NIL THEN RETURN END;
            l90released.a[l90index] := jr90l2i(Math9090s90round9019090hD(GDPlatformerTrajectory9090s90jumpY9059090hDIDDD(l90time, 0, jgetf90jumpSpeed9090cGDPlatformMotion90Body(l90body), jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body))));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawBand9039090hAIAIAI9090cGDPrimitiveDrawing(l90painter, l90x90j1, l90held, l90released);
        IF jr90exc # NIL THEN RETURN END;
END m90drawJump9029090pOO90rV;
(*jparams GDPlatformMotion__m_evaluateJump_4__pOTDD_rD GDGameLayer,String,_,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90evaluateJump9049090pOTDD90rD*(l90layer: Object; l90property: Object; l90value: LONGREAL; l90sustain: LONGREAL): LONGREAL;
  VAR
    l90body: Object;
    l90speed: LONGREAL;
    l90peak: LONGREAL;
  PROCEDURE jif90N998433(): LONGREAL;
  BEGIN
    IF jm90equals9019090hT9090cString(l90property, jr90str("JumpPeakTime")) THEN RETURN l90peak ELSE RETURN GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(l90peak, l90sustain, l90speed, jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body)) END;
  END jif90N998433;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90speed := jgetf90jumpSpeed9090cGDPlatformMotion90Body(l90body);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(l90property, jr90str("JumpY")) THEN
            RETURN GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(l90value, l90sustain, l90speed, jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (jm90equals9019090hT9090cString(l90property, jr90str("JumpPeakTime")) OR jm90equals9019090hT9090cString(l90property, jr90str("JumpPeakY"))) THEN
            l90peak := GDPlatformerTrajectory9090s90peakTime9049090hDDDD(l90sustain, l90speed, jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN jif90N998433();
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN GDPlatformerTrajectory9090s90crossingTime9069090hDZDDDD(l90value, jm90equals9019090hT9090cString(l90property, jr90str("JumpDownTime")), l90sustain, l90speed, jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body));
    RETURN 0.0D0;
END m90evaluateJump9049090pOTDD90rD;
(*jparams GDPlatformMotion__m_jumpSpeed_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90jumpSpeed9029090pOD90rV*(l90layer: Object; l90value: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90jumpSpeed9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hID(0, l90value));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90customJumpSpeed9090cGDPlatformMotion90Body(l90body), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90jumpSpeed9029090pOD90rV;
(*jparams GDPlatformMotion__m_coyoteTime_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90coyoteTime9029090pOD90rV*(l90layer: Object; l90seconds: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF jgetf90initialStep9090cGDPlatformMotion90Body(l90body) THEN
            jr90setget(jgetf90canJump9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90graceMillis9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hJU(jr90long(0), Math9090s90round9019090hD((l90seconds * jr90d(1000.0D0)))));
        IF jr90exc # NIL THEN RETURN END;
END m90coyoteTime9029090pOD90rV;
(*jparams GDPlatformMotion__m_canCoyoteJump_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90canCoyoteJump9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (jgetf90remainingMillis9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)) > 0);
    RETURN FALSE;
END m90canCoyoteJump9019090pO90rZ;
(*jparams GDPlatformMotion__m_jumping_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90jumping9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN ((~GDPlatformMotion9090u90onLadder9019090hO(this.jself, l90layer)) & (jgetf90vy9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)) < jr90d(0)));
    RETURN FALSE;
END m90jumping9019090pO90rZ;
PROCEDURE (VAR this: GDPlatformMotionDesc) m90hasBodies9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cWeakHashMap(this.f90bodies));
    RETURN FALSE;
END m90hasBodies9009090p90rZ;
(*jparams GDPlatformMotion__m_usesLayerBounds_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90usesLayerBounds9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cWeakHashMap(this.f90bodies, l90layer) & (jgetf90maxSpeed9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)) > jr90d(0)));
    RETURN FALSE;
END m90usesLayerBounds9019090pO90rZ;
(*jparams GDPlatformMotion__m_horizontalSpeed_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90horizontalSpeed9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jgetf90vx9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer));
    RETURN 0.0D0;
END m90horizontalSpeed9019090pO90rD;
(*jparams GDPlatformMotion__m_moving_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90moving9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((jgetf90vx9090cGDPlatformMotion90Body(l90body) # jr90d(0)) OR (jgetf90vy9090cGDPlatformMotion90Body(l90body) # jr90d(0))) OR (jgetf90move9090cGDPlatformMotion90Body(l90body) # 0));
    RETURN FALSE;
END m90moving9019090pO90rZ;
(*jparams GDPlatformMotion__m_movingEvenALittle_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90movingEvenALittle9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((jgetf90vx9090cGDPlatformMotion90Body(l90body) # jr90d(0)) OR (jgetf90vy9090cGDPlatformMotion90Body(l90body) # jr90d(0)));
    RETURN FALSE;
END m90movingEvenALittle9019090pO90rZ;
(*jparams GDPlatformMotion__m_setMaximumSpeed_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90setMaximumSpeed9029090pOD90rV*(l90layer: Object; l90value: LONGREAL);
BEGIN
        jr90setget(jgetf90speedLimit9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), Math9090s90max9029090hID(0, l90value));
        IF jr90exc # NIL THEN RETURN END;
END m90setMaximumSpeed9029090pOD90rV;
(*jparams GDPlatformMotion__m_maximumSpeed_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90maximumSpeed9019090pO90rD*(l90layer: Object): LONGREAL;
  VAR
    l90body: Object;
  PROCEDURE jif90N100244(): LONGREAL;
  BEGIN
    IF (jgetf90speedLimit9090cGDPlatformMotion90Body(l90body) >= jr90d(0)) THEN RETURN jgetf90speedLimit9090cGDPlatformMotion90Body(l90body) ELSE RETURN jgetf90maxSpeed9090cGDPlatformMotion90Body(l90body) END;
  END jif90N100244;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N100244();
    RETURN 0.0D0;
END m90maximumSpeed9019090pO90rD;
(*jparams GDPlatformMotion__m_ignoreControls_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90ignoreControls9029090pOZ90rV*(l90layer: Object; l90ignore: BOOLEAN);
BEGIN
        jr90setget(jgetf90ignoreControls9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), l90ignore);
        IF jr90exc # NIL THEN RETURN END;
END m90ignoreControls9029090pOZ90rV;
(*jparams GDPlatformMotion__m_jumpThrough_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90jumpThrough9029090pOZ90rV*(l90layer: Object; l90jumpThrough: BOOLEAN);
BEGIN
        jr90setget(jgetf90jumpThrough9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), l90jumpThrough);
        IF jr90exc # NIL THEN RETURN END;
END m90jumpThrough9029090pOZ90rV;
(*jparams GDPlatformMotion__m_active_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90active9029090pOZ90rV*(l90layer: Object; l90active: BOOLEAN);
BEGIN
        jr90setget(jgetf90paused9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), (~l90active));
        IF jr90exc # NIL THEN RETURN END;
END m90active9029090pOZ90rV;
(*jparams GDPlatformMotion__m_configureDive_4__pODDD_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90configureDive9049090pODDD90rV*(l90layer: Object; l90speed: LONGREAL; l90gravity: LONGREAL; l90limit: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90diveSpeed9090cGDPlatformMotion90Body(l90body), l90speed);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90diveGravity9090cGDPlatformMotion90Body(l90body), l90gravity);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90diveLimit9090cGDPlatformMotion90Body(l90body), l90limit);
        IF jr90exc # NIL THEN RETURN END;
END m90configureDive9049090pODDD90rV;
(*jparams GDPlatformMotion__m_configureDash_7__pODDDDDD_rV GDGameLayer,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90configureDash9079090pODDDDDD90rV*(l90layer: Object; l90initial: LONGREAL; l90acceleration: LONGREAL; l90maximum: LONGREAL; l90gravity: LONGREAL; l90minimumTime: LONGREAL; l90maximumTime: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90dashInitial9090cGDPlatformMotion90Body(l90body), l90initial);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90dashAcceleration9090cGDPlatformMotion90Body(l90body), l90acceleration);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90dashMax9090cGDPlatformMotion90Body(l90body), l90maximum);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90dashGravity9090cGDPlatformMotion90Body(l90body), l90gravity);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90minDuration9090cGDPlatformMotion90Body(l90body), l90minimumTime);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90maxDuration9090cGDPlatformMotion90Body(l90body), l90maximumTime);
        IF jr90exc # NIL THEN RETURN END;
END m90configureDash9079090pODDDDDD90rV;
(*jparams GDPlatformMotion__m_dash_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90dash9019090pO90rV*(l90layer: Object);
BEGIN
        jr90setget(jgetf90dashHeld9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90dash9019090pO90rV;
(*jparams GDPlatformMotion__m_dive_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90dive9019090pO90rV*(l90layer: Object);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF ((((~jgetf90paused9090cGDPlatformMotion90Body(l90body)) & (~jgetf90grounded9090cGDPlatformMotion90Body(l90body))) & (~jgetf90diving9090cGDPlatformMotion90Body(l90body))) & (jgetf90vy9090cGDPlatformMotion90Body(l90body) # jr90d(0))) THEN
            jr90setget(jgetf90requestDive9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90dive9019090pO90rV;
(*jparams GDPlatformMotion__m_setJumpSustain_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90setJumpSustain9029090pOD90rV*(l90layer: Object; l90seconds: LONGREAL);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jgetf90customSustain9090cGDPlatformMotion90Body(l90body)) THEN
            jr90setget(jgetf90sustainDuration9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hID(0, l90seconds));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setJumpSustain9029090pOD90rV;
(*jparams GDPlatformMotion__m_mapControls_6__pOTTTTT_rV GDGameLayer,String,String,String,String,String*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90mapControls9069090pOTTTTT90rV*(l90layer: Object; l90up: Object; l90left90j1: Object; l90down: Object; l90right: Object; l90jump90j1: Object);
BEGIN
        jr90setget(jgetf90controls9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90layer)), jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(5), 0, l90up), 1, l90left90j1), 2, l90down), 3, l90right), 4, l90jump90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90mapControls9069090pOTTTTT90rV;
(*jparams GDPlatformMotion__m_remappedControls_3__pOOZ_rV GDGameLayer,GDInstructionState,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90remappedControls9039090pOOZ90rV*(l90layer: Object; l90state: Object; l90defaults: BOOLEAN);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(jgetf90controls9090cGDPlatformMotion90Body(l90body)) = 0) THEN
            IF l90defaults THEN
                GDPlatformMotion9090u90defaultControls9029090hOO(this.jself, l90layer, l90state);
                IF jr90exc # NIL THEN RETURN END;
            END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90ignoreControls9090cGDPlatformMotion90Body(l90body) OR jgetf90paused9090cGDPlatformMotion90Body(l90body)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90held9019090hT9090cGDInstructionState(l90state, jr90elemObjArray(jgetf90controls9090cGDPlatformMotion90Body(l90body), 0)) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Up"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90held9019090hT9090cGDInstructionState(l90state, jr90elemObjArray(jgetf90controls9090cGDPlatformMotion90Body(l90body), 1)) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Left"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90held9019090hT9090cGDInstructionState(l90state, jr90elemObjArray(jgetf90controls9090cGDPlatformMotion90Body(l90body), 2)) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Down"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90held9019090hT9090cGDInstructionState(l90state, jr90elemObjArray(jgetf90controls9090cGDPlatformMotion90Body(l90body), 3)) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Right"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body), jm90held9019090hT9090cGDInstructionState(l90state, jr90elemObjArray(jgetf90controls9090cGDPlatformMotion90Body(l90body), 4)));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90elemObjArray(jgetf90controls9090cGDPlatformMotion90Body(l90body), 4)) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Jump"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90remappedControls9039090pOOZ90rV;
(*jparams GDPlatformMotion__m_defaultControls_2__pOO_rV GDGameLayer,GDInstructionState*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90defaultControls9029090pOO90rV*(l90layer: Object; l90state: Object);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90ignoreControls9090cGDPlatformMotion90Body(l90body) OR jgetf90paused9090cGDPlatformMotion90Body(l90body)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isEmpty9009090h9090cArrayList(this.f90ladders)) THEN
            IF jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Up")) THEN
                GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Up"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Down")) THEN
                GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Down"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Left")) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Left"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Right")) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Right"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body), ((jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Space")) OR jm90held9019090hT9090cGDInstructionState(l90state, jr90str("Up"))) OR jm90held9019090hT9090cGDInstructionState(l90state, jr90str("LShift"))));
        IF jr90exc # NIL THEN RETURN END;
        IF ((jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Space")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Up"))) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("LShift"))) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Jump"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90defaultControls9029090pOO90rV;
(*jparams GDPlatformMotion__m_touchControls_5__pOOTOO_rV GDGameLayer,GDInstructionState,String,BasicArrayList,BasicArrayList*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90touchControls9059090pOOTOO90rV*(l90layer: Object; l90state: Object; l90mapper: Object; l90sticks: Object; l90buttons: Object);
  VAR
    l90body: Object;
    l90stick: Object;
    l90direction: LONGREAL;
    l90angle: LONGREAL;
    l90i: INTEGER;
    l90pressed: BOOLEAN;
    jbrk90N103852: BOOLEAN;
  PROCEDURE jif90N104320(): Object;
  BEGIN
    IF (l90direction < jr90d(0.0D0)) THEN RETURN jr90str("Up") ELSE RETURN jr90str("Down") END;
  END jif90N104320;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90paused9090cGDPlatformMotion90Body(l90body) OR (~jm90enabled9029090hOT9090cGDInstructionState(l90state, l90layer, l90mapper))) THEN
            jr90setget(jgetf90touchJumpHeld9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        jbrk90N103852 := FALSE;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90sticks))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90stick := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90sticks, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90joystick9029090hOZ9090cGDInstructionState(l90state, l90stick, FALSE) <= 0.2D0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90direction := jm90joystick9029090hOZ9090cGDInstructionState(l90state, l90stick, TRUE);
            IF jr90exc # NIL THEN RETURN END;
            l90angle := Math9090s90abs9019090hD(l90direction);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90angle < 67.5D0) THEN
                GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Right"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90angle > 112.5D0) THEN
                GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Left"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (((~jm90isEmpty9009090h9090cArrayList(this.f90ladders)) & (l90angle > 22.5D0)) & (l90angle < 157.5D0)) THEN
                GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jif90N104320());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jbrk90N103852 := TRUE; EXIT;
                EXIT;
            END;
            IF jbrk90N103852 THEN EXIT END;
            l90i := l90i + 1;
        END;
        l90pressed := jm90pressingAny9019090hO9090cGDInstructionState(l90state, l90buttons);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90pressed & (~jgetf90touchJumpHeld9090cGDPlatformMotion90Body(l90body))) THEN
            GDPlatformMotion9090u90control9029090hOT(this.jself, l90layer, jr90str("Jump"));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90touchJumpHeld9090cGDPlatformMotion90Body(l90body), l90pressed);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body), (jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body) OR l90pressed));
        IF jr90exc # NIL THEN RETURN END;
END m90touchControls9059090pOOTOO90rV;
(*jparams GDPlatformMotion__m_control_2__pOT_rV GDGameLayer,String*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90control9029090pOT90rV*(l90layer: Object; l90command: Object);
  VAR
    l90body: Object;
BEGIN
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Jump"), l90command) THEN
            jr90setget(jgetf90jump9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Ladder"), l90command) THEN
            jr90setget(jgetf90grabLadder9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Up"), l90command) THEN
            jr90setget(jgetf90climb9090cGDPlatformMotion90Body(l90body), (-1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Down"), l90command) THEN
            jr90setget(jgetf90climb9090cGDPlatformMotion90Body(l90body), 1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Right"), l90command) THEN
            jr90setget(jgetf90move9090cGDPlatformMotion90Body(l90body), jgetf90move9090cGDPlatformMotion90Body(l90body) + 1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Left"), l90command) THEN
            jr90setget(jgetf90move9090cGDPlatformMotion90Body(l90body), jgetf90move9090cGDPlatformMotion90Body(l90body) - 1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90control9029090pOT90rV;
(*jparams GDPlatformMotion__m_step_8__pOJDDDDDD_rV GDGameLayer,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDPlatformMotionDesc) m90step9089090pOJDDDDDD90rV*(l90layer: Object; l90elapsed: LONGINT; l90gravity: LONGREAL; l90maxFall: LONGREAL; l90jump90j2: LONGREAL; l90maxSpeed: LONGREAL; l90acceleration: LONGREAL; l90deceleration: LONGREAL);
  VAR
    l90body: Object;
    l90limit: LONGREAL;
    l90seconds: LONGREAL;
    l90ladder90j1: BOOLEAN;
    l90takingOff: BOOLEAN;
    l90sustained: LONGREAL;
    l90before: LONGREAL;
    l90after: LONGREAL;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90height90j1: INTEGER;
    l90wasGrounded: BOOLEAN;
    l90fixed: JIntArray;
    l90platform: Object;
    l90field: BOOLEAN;
    l90grid: BOOLEAN;
    l90rectangles: JIntArray;
    l90whole: BOOLEAN;
    l90left: INTEGER;
    l90right90j1: INTEGER;
    l90top: INTEGER;
    l90bottom: INTEGER;
    l90footAtTop: BOOLEAN;
    l90startsOnFloor: BOOLEAN;
    l90r: INTEGER;
    l90i: INTEGER;
    l90platforms: Object;
    jfi90N110212: INTEGER;
    jfit90N110212: Object;
  PROCEDURE ^ jif90N106823(): INTEGER;
  PROCEDURE ^ jif90N1089962(): LONGREAL;
  PROCEDURE ^ jif90N1099041(): LONGREAL;
  PROCEDURE ^ jif90N1105990(): JIntArray;
  PROCEDURE ^ jif90N110601(): JIntArray;
  PROCEDURE ^ jif90N110827(): INTEGER;
  PROCEDURE ^ jif90N110863(): INTEGER;
  PROCEDURE ^ jif90N1109931(): INTEGER;
  PROCEDURE ^ jif90N111120(): INTEGER;
  PROCEDURE ^ jif90N111156(): INTEGER;
  PROCEDURE ^ jif90N111233(): INTEGER;
  PROCEDURE jif90N106823(): INTEGER;
  BEGIN
    IF (jgetf90move9090cGDPlatformMotion90Body(l90body) < 0) THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N106823;
  PROCEDURE jif90N1089962(): LONGREAL;
  BEGIN
    IF jgetf90diving9090cGDPlatformMotion90Body(l90body) THEN RETURN Math9090s90min9029090hDD(jgetf90diveLimit9090cGDPlatformMotion90Body(l90body), (jgetf90vy9090cGDPlatformMotion90Body(l90body) + (jgetf90diveGravity9090cGDPlatformMotion90Body(l90body) * l90seconds))) ELSE RETURN Math9090s90min9029090hDD(jgetf90maxFall9090cGDPlatformMotion90Body(l90body), (jgetf90vy9090cGDPlatformMotion90Body(l90body) + ((jif90N1099041()) * ((l90seconds - l90sustained))))) END;
  END jif90N1089962;
  PROCEDURE jif90N1099041(): LONGREAL;
  BEGIN
    IF jgetf90dashing9090cGDPlatformMotion90Body(l90body) THEN RETURN jgetf90dashGravity9090cGDPlatformMotion90Body(l90body) ELSE RETURN jgetf90gravity9090cGDPlatformMotion90Body(l90body) END;
  END jif90N1099041;
  PROCEDURE jif90N1105990(): JIntArray;
  BEGIN
    IF l90field THEN RETURN jm90hitboxes9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90platform)) ELSE RETURN jif90N110601() END;
  END jif90N1105990;
  PROCEDURE jif90N110601(): JIntArray;
  BEGIN
    IF l90grid THEN RETURN jgetf90bounds9090cGDMutableGrid(jgetf90grid9090cGDGameLayer(l90platform)) ELSE RETURN l90fixed END;
  END jif90N110601;
  PROCEDURE jif90N110827(): INTEGER;
  BEGIN
    IF l90field THEN RETURN 0 ELSE RETURN jm90getXP9009090h9090cGDGameLayer(l90platform) END;
  END jif90N110827;
  PROCEDURE jif90N110863(): INTEGER;
  BEGIN
    IF l90whole THEN RETURN 0 ELSE RETURN l90rectangles.a[l90r] END;
  END jif90N110863;
  PROCEDURE jif90N1109931(): INTEGER;
  BEGIN
    IF l90whole THEN RETURN jm90getX29009090h9090cGDGameLayer(l90platform) ELSE RETURN (l90left + l90rectangles.a[(l90r + 2)]) END;
  END jif90N1109931;
  PROCEDURE jif90N111120(): INTEGER;
  BEGIN
    IF l90field THEN RETURN 0 ELSE RETURN jm90getYP9009090h9090cGDGameLayer(l90platform) END;
  END jif90N111120;
  PROCEDURE jif90N111156(): INTEGER;
  BEGIN
    IF l90whole THEN RETURN 0 ELSE RETURN l90rectangles.a[(l90r + 1)] END;
  END jif90N111156;
  PROCEDURE jif90N111233(): INTEGER;
  BEGIN
    IF l90whole THEN RETURN jm90getY29009090h9090cGDGameLayer(l90platform) ELSE RETURN (l90top + l90rectangles.a[(l90r + 3)]) END;
  END jif90N111233;
BEGIN
        IF ((l90elapsed <= 0) OR jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90body := GDPlatformMotion9090u90body9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jgetf90customJumpSpeed9090cGDPlatformMotion90Body(l90body)) THEN
            jr90setget(jgetf90jumpSpeed9090cGDPlatformMotion90Body(l90body), l90jump90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jgetf90customGravity9090cGDPlatformMotion90Body(l90body)) THEN
            jr90setget(jgetf90gravity9090cGDPlatformMotion90Body(l90body), l90gravity);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jgetf90customMaxFall9090cGDPlatformMotion90Body(l90body)) THEN
            jr90setget(jgetf90maxFall9090cGDPlatformMotion90Body(l90body), l90maxFall);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jgetf90paused9090cGDPlatformMotion90Body(l90body) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90maxSpeed9090cGDPlatformMotion90Body(l90body), l90maxSpeed);
        IF jr90exc # NIL THEN RETURN END;
        l90limit := GDPlatformMotion9090u90maximumSpeed9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90seconds := (jr90d(Math9090s90min9029090hJJ(l90elapsed, jr90long(100))) / 1000.0D0);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body) > 0) THEN
            jr90setget(jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hJJ(jr90long(0), (jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body) - l90elapsed)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90ladder90j1 := ((((~jm90isEmpty9009090h9090cArrayList(this.f90ladders)) & (((jgetf90climbing9090cGDPlatformMotion90Body(l90body) OR jgetf90grabLadder9090cGDPlatformMotion90Body(l90body)) OR (jgetf90climb9090cGDPlatformMotion90Body(l90body) # 0))))) & GDPlatformMotion9090u90nearLadder9019090hO(this.jself, l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90climbing9090cGDPlatformMotion90Body(l90body), (l90ladder90j1 & (((~jgetf90jump9090cGDPlatformMotion90Body(l90body)) OR (jgetf90climb9090cGDPlatformMotion90Body(l90body) # 0)))));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90grabLadder9090cGDPlatformMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        IF jgetf90climbing9090cGDPlatformMotion90Body(l90body) THEN
            jr90setget(jgetf90jump9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90canJump9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90sustainLeft9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90takingOff := (((jgetf90canJump9090cGDPlatformMotion90Body(l90body) OR (jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body) > 0))) & jgetf90jump9090cGDPlatformMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        IF l90takingOff THEN
            jr90setget(jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), (-jgetf90jumpSpeed9090cGDPlatformMotion90Body(l90body)));
            IF jr90exc # NIL THEN RETURN END;
            IF jgetf90evaluator9090cGDPlatformMotion90Body(l90body) THEN
                jr90setget(jgetf90flightTime9090cGDPlatformMotion90Body(l90body), 0);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90flightSpeed9090cGDPlatformMotion90Body(l90body), jgetf90jumpSpeed9090cGDPlatformMotion90Body(l90body));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90flightSustain9090cGDPlatformMotion90Body(l90body), jgetf90sustainDuration9090cGDPlatformMotion90Body(l90body));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90sustainLeft9090cGDPlatformMotion90Body(l90body), jgetf90sustainDuration9090cGDPlatformMotion90Body(l90body));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90canJump9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        jr90setget(jgetf90jump9090cGDPlatformMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jgetf90dashing9090cGDPlatformMotion90Body(l90body)) & (jgetf90move9090cGDPlatformMotion90Body(l90body) # 0)) THEN
            jr90setget(jgetf90facing9090cGDPlatformMotion90Body(l90body), jif90N106823());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((jgetf90dashHeld9090cGDPlatformMotion90Body(l90body) & jgetf90dashReady9090cGDPlatformMotion90Body(l90body)) & (jgetf90maxDuration9090cGDPlatformMotion90Body(l90body) > jr90d(0))) THEN
            jr90setget(jgetf90dashReady9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90dashing9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90dashTime9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vx9090cGDPlatformMotion90Body(l90body), (jr90d(jgetf90facing9090cGDPlatformMotion90Body(l90body)) * jgetf90dashInitial9090cGDPlatformMotion90Body(l90body)));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90dashing9090cGDPlatformMotion90Body(l90body) & (((jgetf90requestDive9090cGDPlatformMotion90Body(l90body) OR (jgetf90dashTime9090cGDPlatformMotion90Body(l90body) >= jgetf90maxDuration9090cGDPlatformMotion90Body(l90body))) OR (((~jgetf90dashHeld9090cGDPlatformMotion90Body(l90body)) & (jgetf90dashTime9090cGDPlatformMotion90Body(l90body) >= jgetf90minDuration9090cGDPlatformMotion90Body(l90body))))))) THEN
            jr90setget(jgetf90dashing9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (((~jgetf90dashHeld9090cGDPlatformMotion90Body(l90body)) & jgetf90grounded9090cGDPlatformMotion90Body(l90body)) & (~jgetf90dashing9090cGDPlatformMotion90Body(l90body))) THEN
            jr90setget(jgetf90dashReady9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90dashHeld9090cGDPlatformMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        IF jgetf90dashing9090cGDPlatformMotion90Body(l90body) THEN
            jr90setget(jgetf90dashTime9090cGDPlatformMotion90Body(l90body), (jgetf90dashTime9090cGDPlatformMotion90Body(l90body) + l90seconds));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vx9090cGDPlatformMotion90Body(l90body), (jr90d(jgetf90facing9090cGDPlatformMotion90Body(l90body)) * Math9090s90min9029090hDD(jgetf90dashMax9090cGDPlatformMotion90Body(l90body), (Math9090s90abs9019090hD(jgetf90vx9090cGDPlatformMotion90Body(l90body)) + (jgetf90dashAcceleration9090cGDPlatformMotion90Body(l90body) * l90seconds)))));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jgetf90move9090cGDPlatformMotion90Body(l90body) # 0) THEN
            jr90setget(jgetf90vx9090cGDPlatformMotion90Body(l90body), Math9090s90max9029090hDU((-l90limit), Math9090s90min9029090hDU(l90limit, (jgetf90vx9090cGDPlatformMotion90Body(l90body) + ((Math9090s90signum9019090hI(jgetf90move9090cGDPlatformMotion90Body(l90body)) * l90acceleration) * l90seconds)))));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90setget(jgetf90vx9090cGDPlatformMotion90Body(l90body), (Math9090s90signum9019090hD(jgetf90vx9090cGDPlatformMotion90Body(l90body)) * Math9090s90max9029090hID(0, (Math9090s90abs9019090hD(jgetf90vx9090cGDPlatformMotion90Body(l90body)) - (l90deceleration * l90seconds)))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90move9090cGDPlatformMotion90Body(l90body), 0);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90requestDive9090cGDPlatformMotion90Body(l90body) & (jgetf90diveLimit9090cGDPlatformMotion90Body(l90body) > jr90d(0))) THEN
            jr90setget(jgetf90diving9090cGDPlatformMotion90Body(l90body), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90canJump9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), jgetf90diveSpeed9090cGDPlatformMotion90Body(l90body));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90requestDive9090cGDPlatformMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body)) & jgetf90evaluator9090cGDPlatformMotion90Body(l90body)) THEN
            jr90setget(jgetf90flightSustain9090cGDPlatformMotion90Body(l90body), Math9090s90min9029090hDD(jgetf90flightTime9090cGDPlatformMotion90Body(l90body), jgetf90flightSustain9090cGDPlatformMotion90Body(l90body)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((~jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body)) OR (jgetf90vy9090cGDPlatformMotion90Body(l90body) >= jr90d(0))) OR jgetf90dashing9090cGDPlatformMotion90Body(l90body)) OR jgetf90diving9090cGDPlatformMotion90Body(l90body)) THEN
            jr90setget(jgetf90sustainLeft9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90jumpHeld9090cGDPlatformMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        l90sustained := Math9090s90min9029090hDD(l90seconds, jgetf90sustainLeft9090cGDPlatformMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90sustainLeft9090cGDPlatformMotion90Body(l90body), (jgetf90sustainLeft9090cGDPlatformMotion90Body(l90body) - l90sustained));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90remainderX9090cGDPlatformMotion90Body(l90body), (jgetf90remainderX9090cGDPlatformMotion90Body(l90body) + (jgetf90vx9090cGDPlatformMotion90Body(l90body) * l90seconds)));
        IF jr90exc # NIL THEN RETURN END;
        IF ((((jgetf90evaluator9090cGDPlatformMotion90Body(l90body) & (jgetf90flightSpeed9090cGDPlatformMotion90Body(l90body) > jr90d(0))) & (~jgetf90diving9090cGDPlatformMotion90Body(l90body))) & (~jgetf90dashing9090cGDPlatformMotion90Body(l90body))) & (~jgetf90climbing9090cGDPlatformMotion90Body(l90body))) THEN
            l90before := GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(jgetf90flightTime9090cGDPlatformMotion90Body(l90body), jgetf90flightSustain9090cGDPlatformMotion90Body(l90body), jgetf90flightSpeed9090cGDPlatformMotion90Body(l90body), jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90flightTime9090cGDPlatformMotion90Body(l90body), (jgetf90flightTime9090cGDPlatformMotion90Body(l90body) + l90seconds));
            IF jr90exc # NIL THEN RETURN END;
            l90after := GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(jgetf90flightTime9090cGDPlatformMotion90Body(l90body), jgetf90flightSustain9090cGDPlatformMotion90Body(l90body), jgetf90flightSpeed9090cGDPlatformMotion90Body(l90body), jgetf90gravity9090cGDPlatformMotion90Body(l90body), jgetf90maxFall9090cGDPlatformMotion90Body(l90body));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), (((l90after - l90before)) / l90seconds));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDPlatformMotion90Body(l90body), (jgetf90remainderY9090cGDPlatformMotion90Body(l90body) + (l90after - l90before)));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90setget(jgetf90flightSpeed9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), jif90N1089962());
            IF jr90exc # NIL THEN RETURN END;
            IF jgetf90climbing9090cGDPlatformMotion90Body(l90body) THEN
                jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), (jr90d(jgetf90climb9090cGDPlatformMotion90Body(l90body)) * l90limit));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainderY9090cGDPlatformMotion90Body(l90body), (jgetf90remainderY9090cGDPlatformMotion90Body(l90body) + (jgetf90vy9090cGDPlatformMotion90Body(l90body) * l90seconds)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90climb9090cGDPlatformMotion90Body(l90body), 0);
        IF jr90exc # NIL THEN RETURN END;
        l90dx := jr90d2i(jgetf90remainderX9090cGDPlatformMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        l90dy := jr90d2i(jgetf90remainderY9090cGDPlatformMotion90Body(l90body));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90remainderX9090cGDPlatformMotion90Body(l90body), (jgetf90remainderX9090cGDPlatformMotion90Body(l90body) - l90dx));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90remainderY9090cGDPlatformMotion90Body(l90body), (jgetf90remainderY9090cGDPlatformMotion90Body(l90body) - l90dy));
        IF jr90exc # NIL THEN RETURN END;
        l90x := (jm90getXP9009090h9090cGDGameLayer(l90layer) + l90dx);
        IF jr90exc # NIL THEN RETURN END;
        l90y := (jm90getYP9009090h9090cGDGameLayer(l90layer) + l90dy);
        IF jr90exc # NIL THEN RETURN END;
        l90height90j1 := (jm90getY29009090h9090cGDGameLayer(l90layer) - jm90getYP9009090h9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        l90wasGrounded := jgetf90grounded9090cGDPlatformMotion90Body(l90body);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90grounded9090cGDPlatformMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N110212 := jm90iterator9009090h(this.f90surfaces);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N110212 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N110212) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90platforms := jm90next9009090h9090cIterator(jfit90N110212);
            IF jr90exc # NIL THEN RETURN END;
            l90fixed := jr90toIntArray(jm90getOrDefault9029090hOAI9090cIdentityHashMap(this.f90bounds, l90platforms, GDPlatformMotion9090sget90WHOLE90OBJECT()));
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            LOOP
                IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90platforms))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90platform := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90platforms, l90i));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90platform = l90layer) OR jm90isDestroyed9009090h9090cGDGameLayer(l90platform)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90field := (jgetf90field9090cGDGameLayer(l90platform) # GDMarchingField9090sget90EMPTY());
                IF jr90exc # NIL THEN RETURN END;
                l90grid := (jgetf90grid9090cGDGameLayer(l90platform) # GDMutableGrid9090sget90EMPTY());
                IF jr90exc # NIL THEN RETURN END;
                l90rectangles := jif90N1105990();
                IF jr90exc # NIL THEN RETURN END;
                l90whole := (jr90alen(l90rectangles) = 0);
                IF jr90exc # NIL THEN RETURN END;
                IF (((l90field OR l90grid)) & l90whole) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90r := 0;
            LOOP
                    IF ~((l90r < Math9090s90max9029090hII(4, jr90alen(l90rectangles)))) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                    l90left := ((jif90N110827()) + (jif90N110863()));
                    IF jr90exc # NIL THEN RETURN END;
                    l90right90j1 := jif90N1109931();
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90x >= l90right90j1) OR ((jm90getX29009090h9090cGDGameLayer(l90layer) + l90dx) <= l90left)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90top := ((jif90N111120()) + (jif90N111156()));
                    IF jr90exc # NIL THEN RETURN END;
                    l90bottom := jif90N111233();
                    IF jr90exc # NIL THEN RETURN END;
                    l90footAtTop := ((jgetf90initialStep9090cGDPlatformMotion90Body(l90body) & jgetf90footOrigin9090cGDPlatformMotion90Body(l90body)) & (jm90getYP9009090h9090cGDGameLayer(l90layer) = l90top));
                    IF jr90exc # NIL THEN RETURN END;
                    l90startsOnFloor := (((((jgetf90initialStep9090cGDPlatformMotion90Body(l90body) OR l90grid)) & (~jgetf90jumpThrough9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90platform)))) & ((l90footAtTop OR ((jm90getYP9009090h9090cGDGameLayer(l90layer) + jr90idiv(l90height90j1, 2)) <= l90top)))) & (jm90getY29009090h9090cGDGameLayer(l90layer) > l90top));
                    IF jr90exc # NIL THEN RETURN END;
                    IF (((jgetf90vy9090cGDPlatformMotion90Body(l90body) >= jr90d(0)) & (((jm90getY29009090h9090cGDGameLayer(l90layer) <= l90top) OR l90startsOnFloor))) & ((l90y + l90height90j1) >= l90top)) THEN
                        l90y := (l90top - l90height90j1);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90flightSpeed9090cGDPlatformMotion90Body(l90body), 0);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90grounded9090cGDPlatformMotion90Body(l90body), TRUE);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90diving9090cGDPlatformMotion90Body(l90body), FALSE);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90canJump9090cGDPlatformMotion90Body(l90body), TRUE);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), 0);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90remainderY9090cGDPlatformMotion90Body(l90body), 0);
                        IF jr90exc # NIL THEN RETURN END;
                    ELSIF ((((~jgetf90jumpThrough9090cGDPlatformMotion90Body(GDPlatformMotion9090u90body9019090hO(this.jself, l90platform))) & (jgetf90vy9090cGDPlatformMotion90Body(l90body) < jr90d(0))) & (jm90getYP9009090h9090cGDGameLayer(l90layer) >= l90bottom)) & (l90y <= l90bottom)) THEN
                        l90y := l90bottom;
                        jr90setget(jgetf90flightSpeed9090cGDPlatformMotion90Body(l90body), 0);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90vy9090cGDPlatformMotion90Body(l90body), 0);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90remainderY9090cGDPlatformMotion90Body(l90body), 0);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    END;
                l90r := (l90r + 4);
                IF jr90exc # NIL THEN RETURN END;
                END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
        END;
        IF jgetf90grounded9090cGDPlatformMotion90Body(l90body) THEN
            jr90setget(jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body), 0);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF ((l90wasGrounded & (~l90takingOff)) & (jgetf90graceMillis9090cGDPlatformMotion90Body(l90body) >= 0)) THEN
            jr90setget(jgetf90canJump9090cGDPlatformMotion90Body(l90body), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90remainingMillis9090cGDPlatformMotion90Body(l90body), jgetf90graceMillis9090cGDPlatformMotion90Body(l90body));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90initialStep9090cGDPlatformMotion90Body(l90body), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90x, l90y, jm90getZP9009090h9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateGDObject9019090hJ9090cGDGameLayer(l90layer, l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
END m90step9089090pOJDDDDDD90rV;

(*jclass GDPlatformMotion_Body extends Object*)
(*jouter GDPlatformMotion_Body GDPlatformMotion static*)
TYPE
  GDPlatformMotion90Body* = POINTER TO GDPlatformMotion90BodyDesc;
  GDPlatformMotion90BodyDesc* = RECORD (ObjectDesc)
    f90controls*: JObjArray;
    f90vx*: LONGREAL;
    f90vy*: LONGREAL;
    f90remainderX*: LONGREAL;
    f90remainderY*: LONGREAL;
    f90grounded*: BOOLEAN;
    f90footOrigin*: BOOLEAN;
    f90graceMillis*: LONGINT;
    f90remainingMillis*: LONGINT;
    f90initialStep*: BOOLEAN;
    f90paused*: BOOLEAN;
    f90canJump*: BOOLEAN;
    f90jump*: BOOLEAN;
    f90jumpHeld*: BOOLEAN;
    f90touchJumpHeld*: BOOLEAN;
    f90jumpSpeed*: LONGREAL;
    f90customJumpSpeed*: BOOLEAN;
    f90evaluator*: BOOLEAN;
    f90customSustain*: BOOLEAN;
    f90gravity*: LONGREAL;
    f90maxFall*: LONGREAL;
    f90customGravity*: BOOLEAN;
    f90customMaxFall*: BOOLEAN;
    f90flightTime*: LONGREAL;
    f90flightSpeed*: LONGREAL;
    f90flightSustain*: LONGREAL;
    f90sustainLeft*: LONGREAL;
    f90sustainDuration*: LONGREAL;
    f90diving*: BOOLEAN;
    f90requestDive*: BOOLEAN;
    f90dashHeld*: BOOLEAN;
    f90dashing*: BOOLEAN;
    f90dashReady*: BOOLEAN;
    f90facing*: INTEGER;
    f90dashTime*: LONGREAL;
    f90dashInitial*: LONGREAL;
    f90dashAcceleration*: LONGREAL;
    f90dashMax*: LONGREAL;
    f90dashGravity*: LONGREAL;
    f90minDuration*: LONGREAL;
    f90maxDuration*: LONGREAL;
    f90diveSpeed*: LONGREAL;
    f90diveGravity*: LONGREAL;
    f90diveLimit*: LONGREAL;
    f90move*: INTEGER;
    f90speedLimit*: LONGREAL;
    f90maxSpeed*: LONGREAL;
    f90ignoreControls*: BOOLEAN;
    f90jumpThrough*: BOOLEAN;
    f90climbing*: BOOLEAN;
    f90grabLadder*: BOOLEAN;
    f90climb*: INTEGER;
  END;
VAR
  GDPlatformMotion90Body9090sinit: BOOLEAN;
PROCEDURE GDPlatformMotion90Body9090clinit*();
BEGIN
    IF GDPlatformMotion90Body9090sinit THEN RETURN END;
    GDPlatformMotion90Body9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformMotion90Body9090clinit;
PROCEDURE GDPlatformMotion90Body9090initFields*(this: GDPlatformMotion90Body);
BEGIN
    this.f90controls := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90graceMillis := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90initialStep := TRUE;
    this.f90canJump := TRUE;
    this.f90gravity := 1000.0D0;
    this.f90maxFall := 700.0D0;
    this.f90dashReady := TRUE;
    this.f90facing := 1;
    this.f90speedLimit := jr90d((-1));
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformMotion90Body9090initFields;
PROCEDURE GDPlatformMotion90Body9090init9009090p*(this: GDPlatformMotion90Body);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPlatformMotion90Body9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformMotion90Body9090init9009090p;
PROCEDURE GDPlatformMotion90Body9090new9009090p*(): Object;
  VAR this: GDPlatformMotion90Body;
BEGIN
    GDPlatformMotion90Body9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPlatformMotion90Body9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPlatformMotion90Body9090new9009090p;

