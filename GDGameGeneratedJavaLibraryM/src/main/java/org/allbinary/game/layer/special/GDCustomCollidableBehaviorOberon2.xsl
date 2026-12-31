<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass GDCustomCollidableBehavior extends CollidableBaseBehavior*)
TYPE
  GDCustomCollidableBehavior* = POINTER TO GDCustomCollidableBehaviorDesc;
  GDCustomCollidableBehaviorDesc* = RECORD (CollidableBaseBehaviorDesc)
    f90stringUtil*: Object;
    f90conditionWIthGroupActions*: Object;
  END;
VAR
  GDCustomCollidableBehavior9090sinit: BOOLEAN;
PROCEDURE GDCustomCollidableBehavior9090clinit*();
BEGIN
    IF GDCustomCollidableBehavior9090sinit THEN RETURN END;
    GDCustomCollidableBehavior9090sinit := TRUE;
    CollidableBaseBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCustomCollidableBehavior9090clinit;
PROCEDURE GDCustomCollidableBehavior9090initFields*(this: GDCustomCollidableBehavior);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDCustomCollidableBehavior9090initFields;
PROCEDURE GDCustomCollidableBehavior9090init9029090pOZ*(this: GDCustomCollidableBehavior; l90collidableBehavior: Object; l90collidable: BOOLEAN);
BEGIN
        CollidableBaseBehavior9090init9019090hZ(this, l90collidable);
        IF jr90exc # NIL THEN RETURN END;
        GDCustomCollidableBehavior9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90conditionWIthGroupActions := l90collidableBehavior;
END GDCustomCollidableBehavior9090init9029090pOZ;
PROCEDURE GDCustomCollidableBehavior9090new9029090pOZ*(l90collidableBehavior: Object; l90collidable: BOOLEAN): Object;
  VAR this: GDCustomCollidableBehavior;
BEGIN
    GDCustomCollidableBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCustomCollidableBehavior9090init9029090pOZ(this, l90collidableBehavior, l90collidable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCustomCollidableBehavior9090new9029090pOZ;
(*jparams GDCustomCollidableBehavior__m_isCollision_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDCustomCollidableBehaviorDesc) m90isCollision9029090pOO90rZ*(l90ownerLayer: Object; l90collisionLayer: Object): BOOLEAN;
  VAR
    l90collisionMaskCustomGameLayer: Object;
BEGIN
        l90collisionMaskCustomGameLayer := (jcast90GDCustomGameLayer(l90collisionLayer));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN GDCustomCollidableBehavior9090super90isCollision9029090hOO(this.jself, l90ownerLayer, l90collisionLayer);
    RETURN FALSE;
END m90isCollision9029090pOO90rZ;
(*jparams GDCustomCollidableBehavior__m_isCollision2_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDCustomCollidableBehaviorDesc) m90isCollision29029090pOO90rZ*(l90ownerLayer: Object; l90collisionLayer: Object): BOOLEAN;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(jgetf90conditionWIthGroupActions9090cGDCustomCollidableBehavior((jcast90GDCustomCollidableBehavior(jm90getCollidableInferface9009090h9090cCollidableCompositeLayer(l90collisionLayer)))))) &gt; 0) THEN
            IF (jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer), 0) # jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer), 0)) THEN
                RETURN GDCustomCollidableBehavior9090super90isCollision9029090hOO(this.jself, l90ownerLayer, l90collisionLayer);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isCollision29029090pOO90rZ;
(*jparams GDCustomCollidableBehavior__m_collide_2__pOO_rV CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (VAR this: GDCustomCollidableBehaviorDesc) m90collide9029090pOO90rV*(l90ownerLayer: Object; l90collisionLayer: Object);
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
        IF (jm90size9009090h9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions)) &gt; 0) THEN
            l90groupInterfaceArray := jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer);
            IF jr90exc # NIL THEN RETURN END;
            l90size := jr90alen(l90groupInterfaceArray);
            IF jr90exc # NIL THEN RETURN END;
            
            
            l90index := 0;
            WHILE (l90index &lt; l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90indexOfGroup := jm90indexOf9019090hO9090cBasicArrayList(jgetf90groupWithActionsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions), l90groupInterfaceArray.a[l90index]);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90indexOfGroup &gt;= 0) THEN
                    l90node := (jcast90GDNode(jm90get9019090hI9090cBasicArrayList(jgetf90actionForGroupsList9090cGDConditionWithGroupActions(this.f90conditionWIthGroupActions), l90indexOfGroup)));
                    IF jr90exc # NIL THEN RETURN END;
                    IF TRUE THEN
                        jr90throw(RuntimeException9090new9009090h());
                        IF jr90exc # NIL THEN RETURN END;
                    END;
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
(*jparams GDCustomCollidableBehavior__m_isCollisionInterface_2__pOO_rZ CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (VAR this: GDCustomCollidableBehaviorDesc) m90isCollisionInterface9029090pOO90rZ*(l90ownerLayer: Object; l90collidableInterfaceCompositeInterface: Object): BOOLEAN;
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jr90str("No Longer Used"), this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isCollisionInterface9029090pOO90rZ;
(*jparams GDCustomCollidableBehavior__m_collideInterface_2__pOO_rV CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (VAR this: GDCustomCollidableBehaviorDesc) m90collideInterface9029090pOO90rV*(l90ownerLayer: Object; l90collidableInterfaceCompositeInterface: Object);
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jr90str("No Longer Used"), this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90collideInterface9029090pOO90rV;
(*jparams GDCustomCollidableBehavior__m_toString_3__pOOO_rT CollidableCompositeLayer,CollidableCompositeLayer,StringMaker*)
PROCEDURE (VAR this: GDCustomCollidableBehaviorDesc) m90toString9039090pOOO90rT*(l90ownerLayer: Object; l90collisionLayer: Object; l90stringBuilder: Object): Object;
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        l90size := jr90alen(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuilder, jm90toString9019090hO9090cStringUtil(this.f90stringUtil, jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90ownerLayer), l90index)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuilder, jr90str(" != "));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90size := jr90alen(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index &lt; l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuilder, jm90toString9019090hO9090cStringUtil(this.f90stringUtil, jr90elemObjArray(jm90getGroupInterface9009090h9090cCollidableCompositeLayer(l90collisionLayer), l90index)));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(l90stringBuilder);
    RETURN NIL;
END m90toString9039090pOOO90rT;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
