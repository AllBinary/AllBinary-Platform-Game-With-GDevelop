(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDIndividualAnimationBehavior extends GDAnimationBehaviorBase*)
TYPE
  GDIndividualAnimationBehavior* = POINTER TO GDIndividualAnimationBehaviorDesc;
  GDIndividualAnimationBehaviorDesc* = RECORD (GDAnimationBehaviorBaseDesc)
  END;
VAR
  GDIndividualAnimationBehavior9090sinit: BOOLEAN;
  GDIndividualAnimationBehavior9090sv90instance*: Object;
PROCEDURE GDIndividualAnimationBehavior9090sget90instance*(): Object; BEGIN GDIndividualAnimationBehavior9090clinit(); RETURN GDIndividualAnimationBehavior9090sv90instance END GDIndividualAnimationBehavior9090sget90instance;
PROCEDURE GDIndividualAnimationBehavior9090sset90instance*(v: Object): Object; BEGIN GDIndividualAnimationBehavior9090clinit(); GDIndividualAnimationBehavior9090sv90instance := v; RETURN v END GDIndividualAnimationBehavior9090sset90instance;
PROCEDURE GDIndividualAnimationBehavior9090clinit*();
BEGIN
    IF GDIndividualAnimationBehavior9090sinit THEN RETURN END;
    GDIndividualAnimationBehavior9090sinit := TRUE;
    GDAnimationBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDIndividualAnimationBehavior9090sv90instance := GDIndividualAnimationBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDIndividualAnimationBehavior9090clinit;
PROCEDURE GDIndividualAnimationBehavior9090initFields*(this: GDIndividualAnimationBehavior);
BEGIN
END GDIndividualAnimationBehavior9090initFields;
PROCEDURE GDIndividualAnimationBehavior9090init9009090p*(this: GDIndividualAnimationBehavior);
BEGIN
    GDAnimationBehaviorBase9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDIndividualAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDIndividualAnimationBehavior9090init9009090p;
PROCEDURE GDIndividualAnimationBehavior9090new9009090p*(): Object;
  VAR this: GDIndividualAnimationBehavior;
BEGIN
    GDIndividualAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDIndividualAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDIndividualAnimationBehavior9090new9009090p;
PROCEDURE GDIndividualAnimationBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    GDIndividualAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDIndividualAnimationBehavior9090sget90instance();
    RETURN NIL;
END GDIndividualAnimationBehavior9090s90getInstance9009090p;
(*jparams GDIndividualAnimationBehavior__s_hasAnimationEnded_1__pO IndexedAnimation*)
PROCEDURE GDIndividualAnimationBehavior9090s90hasAnimationEnded9019090pO*(l90current: Object): BOOLEAN;
  VAR
    l90behavior: Object;
BEGIN
    GDIndividualAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((~jm90isLastFrame9009090h9090cIndexedAnimation(l90current)) OR (~(jisa90IndexedAnimationBehavior(jm90getAnimationBehavior9009090h9090cIndexedAnimation(l90current))))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90behavior := jcast90IndexedAnimationBehavior(jm90getAnimationBehavior9009090h9090cIndexedAnimation(l90current));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((jgetf90loopTotal9090cIndexedAnimationBehavior(l90behavior) >= 0) & (jgetf90elapsedTime9090cIndexedAnimationBehavior(l90behavior) >= jgetf90frameDelayTime9090cIndexedAnimationBehavior(l90behavior)));
    RETURN FALSE;
END GDIndividualAnimationBehavior9090s90hasAnimationEnded9019090pO;
(*jparams GDIndividualAnimationBehavior__m_animate_3__pOAOJ_rV GDObject,_,_*)
PROCEDURE (VAR this: GDIndividualAnimationBehaviorDesc) m90animate9039090pOAOJ90rV*(l90gdObject: Object; l90initIndexedAnimationInterfaceArray: JObjArray; l90timeDelta: LONGINT);
  VAR
    l90indexedAnimation: Object;
    l90expected: INTEGER;
    l90timing: Object;
    l90forward: BOOLEAN;
    l90looping: BOOLEAN;
    l90delay: LONGINT;
    l90scaledDelta: LONGINT;
    l90elapsed: LONGINT;
    l90steps: LONGINT;
    l90size: INTEGER;
    l90commonStrings: Object;
    l90e: Object;
    jres90N699864: Object;
    jexc90N699864: Object;
    jtbrk90N699864: BOOLEAN;
    jtcont90N699864: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE ^ jif90N70551(): LONGINT;
  PROCEDURE ^ jif90N70636(): LONGINT;
  PROCEDURE ^ jtry90N699864();
  PROCEDURE jif90N70551(): LONGINT;
  BEGIN
    IF (l90delay > 0) THEN RETURN jr90ldiv(l90elapsed, l90delay) ELSE RETURN 1 END;
  END jif90N70551;
  PROCEDURE jif90N70636(): LONGINT;
  BEGIN
    IF (l90delay > 0) THEN RETURN jr90lrem(l90elapsed, l90delay) ELSE RETURN 0 END;
  END jif90N70636;
  PROCEDURE jtry90N699864();
  BEGIN
            IF ((l90timeDelta <= 0) OR (jgetf90timeScale9090cGDObject(l90gdObject) = jr90d2f(jr90d(0.0E0)))) THEN
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90indexedAnimation := l90initIndexedAnimationInterfaceArray.a[jgetf90animation9090cGDObject(l90gdObject)];
            IF jr90exc # NIL THEN RETURN END;
            l90expected := jm90animationFrameCount9009090h9090cGDObject(l90gdObject);
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90expected > 0) & (l90expected # jm90getSize9009090h9090cIndexedAnimation(l90indexedAnimation))) THEN
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90timing := jcast90IndexedAnimationBehavior(jm90getAnimationBehavior9009090h9090cIndexedAnimation(l90indexedAnimation));
            IF jr90exc # NIL THEN RETURN END;
            l90forward := (jgetf90timeScale9090cGDObject(l90gdObject) > jr90d2f(jr90d(0.0E0)));
            IF jr90exc # NIL THEN RETURN END;
            l90looping := (jgetf90loopTotal9090cIndexedAnimationBehavior(l90timing) < 0);
            IF jr90exc # NIL THEN RETURN END;
            l90delay := jgetf90frameDelayTime9090cIndexedAnimationBehavior(l90timing);
            IF jr90exc # NIL THEN RETURN END;
            l90scaledDelta := Math9090s90round9019090hD((jr90d(l90timeDelta) * Math9090s90abs9019090hD(jr90d(jgetf90timeScale9090cGDObject(l90gdObject)))));
            IF jr90exc # NIL THEN RETURN END;
            l90elapsed := (Math9090s90min9029090hJJ(jgetf90elapsedTime9090cIndexedAnimationBehavior(l90timing), (Long9090sget90MAX90VALUE() - l90scaledDelta)) + l90scaledDelta);
            IF jr90exc # NIL THEN RETURN END;
            l90steps := jif90N70551();
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90elapsedTime9090cIndexedAnimationBehavior(l90timing), jif90N70636());
            IF jr90exc # NIL THEN RETURN END;
            l90size := jm90getSize9009090h9090cIndexedAnimation(l90indexedAnimation);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90looping & (l90size > 0)) THEN
                l90steps := jr90lrem(l90steps, l90size);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90steps := Math9090s90min9029090hJI(l90steps, Math9090s90max9029090hII(1, l90size));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                IF ~((l90steps > 0)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                IF (((~l90looping) & l90forward) & jm90isLastFrame9009090h9090cIndexedAnimation(l90indexedAnimation)) THEN
                    jr90setget(jgetf90elapsedTime9090cIndexedAnimationBehavior(l90timing), l90delay);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF l90forward THEN
                    jm90nextFrame9009090h9090cIndexedAnimation(l90indexedAnimation);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90previousFrame9009090h9090cIndexedAnimation(l90indexedAnimation);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                l90steps := l90steps - 1;
            END;
  END jtry90N699864;
BEGIN
        jtbrk90N699864 := FALSE; jtcont90N699864 := FALSE; jres90N699864 := NIL;
        jtry90N699864(); jres90N699864 := jr90takeExc();
        IF jres90N699864 # NIL THEN
            jexc90N699864 := jr90excObj(jres90N699864);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N699864) THEN
                l90e := jexc90N699864;
            l90commonStrings := CommonStrings9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this.jself, jr90str("animate"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N699864);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90animate9039090pOAOJ90rV;

