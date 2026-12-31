(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass GDWithAllBinaryCollidableBehavior extends CollidableBaseBehavior*)
TYPE
  GDWithAllBinaryCollidableBehavior* = POINTER TO GDWithAllBinaryCollidableBehaviorDesc;
  GDWithAllBinaryCollidableBehaviorDesc* = RECORD (CollidableBaseBehaviorDesc)
    f90conditionWIthGroupActions*: Object;
    f90IS90COLLISION*: Object;
  END;
VAR
  GDWithAllBinaryCollidableBehavior9090sinit: BOOLEAN;
PROCEDURE GDWithAllBinaryCollidableBehavior9090clinit*();
BEGIN
    IF GDWithAllBinaryCollidableBehavior9090sinit THEN RETURN END;
    GDWithAllBinaryCollidableBehavior9090sinit := TRUE;
    CollidableBaseBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDWithAllBinaryCollidableBehavior9090clinit;
PROCEDURE GDWithAllBinaryCollidableBehavior9090initFields*(this: GDWithAllBinaryCollidableBehavior);
BEGIN
    this.f90IS90COLLISION := jr90str("isCollision");
    IF jr90exc # NIL THEN RETURN END;
END GDWithAllBinaryCollidableBehavior9090initFields;
PROCEDURE GDWithAllBinaryCollidableBehavior9090init9029090pOZ*(this: GDWithAllBinaryCollidableBehavior; l90collidableBehavior: Object; l90collidable: BOOLEAN);
BEGIN
        CollidableBaseBehavior9090init9019090hZ(this, l90collidable);
        IF jr90exc # NIL THEN RETURN END;
        GDWithAllBinaryCollidableBehavior9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90conditionWIthGroupActions := l90collidableBehavior;
END GDWithAllBinaryCollidableBehavior9090init9029090pOZ;
PROCEDURE GDWithAllBinaryCollidableBehavior9090new9029090pOZ*(l90collidableBehavior: Object; l90collidable: BOOLEAN): Object;
  VAR this: GDWithAllBinaryCollidableBehavior;
BEGIN
    GDWithAllBinaryCollidableBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWithAllBinaryCollidableBehavior9090init9029090pOZ(this, l90collidableBehavior, l90collidable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWithAllBinaryCollidableBehavior9090new9029090pOZ;
(*jparams GDWithAllBinaryCollidableBehavior__m_isCollision_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDWithAllBinaryCollidableBehaviorDesc) m90isCollision9029090pOO90rZ*(l90ownerLayer: Object; l90collisionLayer: Object): BOOLEAN;
  VAR
    l90gdWithAllBinaryCollidableBehavior: Object;
BEGIN
        l90gdWithAllBinaryCollidableBehavior := (jcast90GDWithAllBinaryCollidableBehavior(jm90getCollidableInferface9009090h9090cCollidableCompositeLayer(l90collisionLayer)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90size9009090h9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(jgetf90conditionWIthGroupActions9090cGDWithAllBinaryCollidableBehavior(l90gdWithAllBinaryCollidableBehavior))) > 0) THEN
            IF (jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer), 0) # jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer), 0)) THEN
                IF (l90ownerLayer # l90collisionLayer) THEN
                    RETURN GDWithAllBinaryCollidableBehavior9090super90isCollision9029090hOO(this.jself, l90ownerLayer, l90collisionLayer);
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isCollision9029090pOO90rZ;
(*jparams GDWithAllBinaryCollidableBehavior__m_collide_2__pOO_rV CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDWithAllBinaryCollidableBehaviorDesc) m90collide9029090pOO90rV*(l90ownerLayer: Object; l90collisionLayer: Object);
  VAR
    l90groupInterfaceArray: JObjArray;
    l90size: INTEGER;
    l90indexOfGroup: INTEGER;
    l90node: Object;
    l90tempGameLayerUtil: Object;
    l90index: INTEGER;
BEGIN
        IF jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer((jcast90CollidableDestroyableDamageableLayer(l90collisionLayer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer((jcast90CollidableDestroyableDamageableLayer(l90ownerLayer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90size9009090h9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions)) > 0) THEN
            l90groupInterfaceArray := jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90size := jr90alen(l90groupInterfaceArray);
            IF jr90exc # NIL THEN RETURN END;
            
            
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90indexOfGroup := jm90indexOf9019090hO9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions), l90groupInterfaceArray.a[l90index]);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90indexOfGroup >= 0) THEN
                    l90node := (jcast90GDNode(jm90get9019090hI9090cBasicArrayList(jgetf90actionForGroupsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions), l90indexOfGroup)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90tempGameLayerUtil := TempGameLayerUtil9090s90getInstance9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90clear9009090h9090cTempGameLayerUtil(l90tempGameLayerUtil);
                    IF jr90exc # NIL THEN RETURN END;
                    jr90asetObjArray(jgetf90gameLayerArray9090cTempGameLayerUtil(l90tempGameLayerUtil), 0, l90ownerLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    jr90asetObjArray(jgetf90gameLayerArray9090cTempGameLayerUtil(l90tempGameLayerUtil), 1, l90collisionLayer);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90clear29009090h9090cTempGameLayerUtil(l90tempGameLayerUtil);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90collide9029090pOO90rV;
(*jparams GDWithAllBinaryCollidableBehavior__m_isCollisionInterface_2__pOO_rZ CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (VAR this: GDWithAllBinaryCollidableBehaviorDesc) m90isCollisionInterface9029090pOO90rZ*(l90ownerLayer: Object; l90collidableInterfaceCompositeInterface: Object): BOOLEAN;
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jr90str("No Longer Used"), this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isCollisionInterface9029090pOO90rZ;
(*jparams GDWithAllBinaryCollidableBehavior__m_collideInterface_2__pOO_rV CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (VAR this: GDWithAllBinaryCollidableBehaviorDesc) m90collideInterface9029090pOO90rV*(l90ownerLayer: Object; l90collidableInterfaceCompositeInterface: Object);
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jr90str("No Longer Used"), this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90collideInterface9029090pOO90rV;
(*jparams GDWithAllBinaryCollidableBehavior__m_toString_3__pOOO_rT CollidableCompositeLayer,CollidableCompositeLayer,StringMaker*)
PROCEDURE (VAR this: GDWithAllBinaryCollidableBehaviorDesc) m90toString9039090pOOO90rT*(l90ownerLayer: Object; l90collisionLayer: Object; l90stringBuilder: Object): Object;
  VAR
    l90stringUtil: Object;
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        l90stringUtil := StringUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90size := jr90alen(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuilder, jm90toString9019090hO9090cStringUtil(l90stringUtil, jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer), l90index)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuilder, jr90str(" != "));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90size := jr90alen(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuilder, jm90toString9019090hO9090cStringUtil(l90stringUtil, jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer), l90index)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(l90stringBuilder);
    RETURN NIL;
END m90toString9039090pOOO90rT;

