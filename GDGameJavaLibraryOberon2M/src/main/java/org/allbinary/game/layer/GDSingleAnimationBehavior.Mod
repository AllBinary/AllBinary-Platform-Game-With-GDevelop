(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDSingleAnimationBehavior extends GDAnimationBehaviorBase*)
TYPE
  GDSingleAnimationBehavior* = POINTER TO GDSingleAnimationBehaviorDesc;
  GDSingleAnimationBehaviorDesc* = RECORD (GDAnimationBehaviorBaseDesc)
    f90elapsedTime*: LONGINT;
  END;
VAR
  GDSingleAnimationBehavior9090sinit: BOOLEAN;
  GDSingleAnimationBehavior9090sv90instance*: Object;
PROCEDURE GDSingleAnimationBehavior9090sget90instance*(): Object; BEGIN GDSingleAnimationBehavior9090clinit(); RETURN GDSingleAnimationBehavior9090sv90instance END GDSingleAnimationBehavior9090sget90instance;
PROCEDURE GDSingleAnimationBehavior9090sset90instance*(v: Object): Object; BEGIN GDSingleAnimationBehavior9090clinit(); GDSingleAnimationBehavior9090sv90instance := v; RETURN v END GDSingleAnimationBehavior9090sset90instance;
PROCEDURE GDSingleAnimationBehavior9090clinit*();
BEGIN
    IF GDSingleAnimationBehavior9090sinit THEN RETURN END;
    GDSingleAnimationBehavior9090sinit := TRUE;
    GDAnimationBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSingleAnimationBehavior9090sv90instance := GDSingleAnimationBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSingleAnimationBehavior9090clinit;
PROCEDURE GDSingleAnimationBehavior9090initFields*(this: GDSingleAnimationBehavior);
BEGIN
    this.f90elapsedTime := 0;
END GDSingleAnimationBehavior9090initFields;
PROCEDURE GDSingleAnimationBehavior9090init9009090p*(this: GDSingleAnimationBehavior);
BEGIN
    GDAnimationBehaviorBase9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSingleAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSingleAnimationBehavior9090init9009090p;
PROCEDURE GDSingleAnimationBehavior9090new9009090p*(): Object;
  VAR this: GDSingleAnimationBehavior;
BEGIN
    GDSingleAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSingleAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSingleAnimationBehavior9090new9009090p;
PROCEDURE GDSingleAnimationBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    GDSingleAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDSingleAnimationBehavior9090sget90instance();
    RETURN NIL;
END GDSingleAnimationBehavior9090s90getInstance9009090p;
(*jparams GDSingleAnimationBehavior__m_animate_3__pOAOJ_rV GDObject,_,_*)
PROCEDURE (VAR this: GDSingleAnimationBehaviorDesc) m90animate9039090pOAOJ90rV*(l90gdObject: Object; l90initIndexedAnimationInterfaceArray: JObjArray; l90timeDelta: LONGINT);
  VAR
    l90commonStrings: Object;
    l90e: Object;
    jres90N68812: Object;
    jexc90N68812: Object;
    jtbrk90N68812: BOOLEAN;
    jtcont90N68812: BOOLEAN;
  PROCEDURE jtry90N68812();
  BEGIN
            this.f90elapsedTime := (this.f90elapsedTime + l90timeDelta);
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90elapsedTime > 200) THEN
                this.f90elapsedTime := (this.f90elapsedTime - 200);
                IF jr90exc # NIL THEN RETURN END;
                jm90nextFrame9009090h9090cIndexedAnimation(l90initIndexedAnimationInterfaceArray.a[jgetf90animation9090cGDObject(l90gdObject)]);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N68812;
BEGIN
        jtbrk90N68812 := FALSE; jtcont90N68812 := FALSE; jres90N68812 := NIL;
        jtry90N68812(); jres90N68812 := jr90takeExc();
        IF jres90N68812 # NIL THEN
            jexc90N68812 := jr90excObj(jres90N68812);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N68812) THEN
                l90e := jexc90N68812;
            l90commonStrings := CommonStrings9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this.jself, jr90str("animate"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N68812);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90animate9039090pOAOJ90rV;

