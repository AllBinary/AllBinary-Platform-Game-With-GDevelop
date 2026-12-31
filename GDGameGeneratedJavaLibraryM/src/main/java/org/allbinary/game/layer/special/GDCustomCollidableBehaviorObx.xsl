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
  GDCustomCollidableBehavior* = POINTER TO RECORD (CollidableBaseBehavior)
    f_stringUtil*: Object
    f_conditionWIthGroupActions*: Object
  END
VAR
  GDCustomCollidableBehavior__sinit: BOOLEAN
PROCEDURE GDCustomCollidableBehavior__clinit*();
BEGIN
    IF GDCustomCollidableBehavior__sinit THEN RETURN END
    GDCustomCollidableBehavior__sinit := TRUE
    CollidableBaseBehavior__clinit()
END GDCustomCollidableBehavior__clinit;
PROCEDURE GDCustomCollidableBehavior__initFields*(this: GDCustomCollidableBehavior);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
END GDCustomCollidableBehavior__initFields;
PROCEDURE GDCustomCollidableBehavior__init_2__pOZ*(this: GDCustomCollidableBehavior; l_collidableBehavior: Object; l_collidable: BOOLEAN);
BEGIN
        CollidableBaseBehavior__init_1__hZ(this, l_collidable)
        GDCustomCollidableBehavior__initFields(this)
        this.f_conditionWIthGroupActions := l_collidableBehavior
END GDCustomCollidableBehavior__init_2__pOZ;
PROCEDURE GDCustomCollidableBehavior__new_2__pOZ*(l_collidableBehavior: Object; l_collidable: BOOLEAN): Object;
  VAR this: GDCustomCollidableBehavior
BEGIN
    GDCustomCollidableBehavior__clinit()
    NEW(this)
    GDCustomCollidableBehavior__init_2__pOZ(this, l_collidableBehavior, l_collidable)
    RETURN this
END GDCustomCollidableBehavior__new_2__pOZ;
(*jparams GDCustomCollidableBehavior__m_isCollision_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (this: GDCustomCollidableBehavior) m_isCollision_2__pOO_rZ*(l_ownerLayer: Object; l_collisionLayer: Object): BOOLEAN;
  VAR
    l_collisionMaskCustomGameLayer: Object
BEGIN
        l_collisionMaskCustomGameLayer := (jcast_GDCustomGameLayer(l_collisionLayer))
        RETURN GDCustomCollidableBehavior__super_isCollision_2__hOO(this, l_ownerLayer, l_collisionLayer)
    RETURN FALSE
END m_isCollision_2__pOO_rZ;
(*jparams GDCustomCollidableBehavior__m_isCollision2_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (this: GDCustomCollidableBehavior) m_isCollision2_2__pOO_rZ*(l_ownerLayer: Object; l_collisionLayer: Object): BOOLEAN;
BEGIN
        IF (jm_size_0__h__cBasicArrayList(jgetf_groupWithActionsList__cGDConditionWithGroupActions(jgetf_conditionWIthGroupActions__cGDCustomCollidableBehavior((jcast_GDCustomCollidableBehavior(jm_getCollidableInferface_0__h__cCollidableCompositeLayer(l_collisionLayer)))))) &gt; 0) THEN
            IF (jr_elemObjArray(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_ownerLayer), 0) # jr_elemObjArray(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_collisionLayer), 0)) THEN
                RETURN GDCustomCollidableBehavior__super_isCollision_2__hOO(this, l_ownerLayer, l_collisionLayer)
            END
        ELSE
        END
        RETURN FALSE
    RETURN FALSE
END m_isCollision2_2__pOO_rZ;
(*jparams GDCustomCollidableBehavior__m_collide_2__pOO_rV CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (this: GDCustomCollidableBehavior) m_collide_2__pOO_rV*(l_ownerLayer: Object; l_collisionLayer: Object);
  VAR
    l_groupInterfaceArray: JObjArray
    l_size: INT32
    l_indexOfGroup: INT32
    l_node: Object
    l_tempGameLayerUtil: Object
    l_index: INT32
BEGIN
        IF jm_isDestroyed_0__h__cCollidableDestroyableDamageableLayer((jcast_CollidableDestroyableDamageableLayer(l_collisionLayer))) THEN
            RETURN
        END
        IF jm_isDestroyed_0__h__cCollidableDestroyableDamageableLayer((jcast_CollidableDestroyableDamageableLayer(l_ownerLayer))) THEN
            RETURN
        END
        IF (jm_size_0__h__cBasicArrayList(jgetf_groupWithActionsList__cGDConditionWithGroupActions(this.f_conditionWIthGroupActions)) &gt; 0) THEN
            l_groupInterfaceArray := jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_collisionLayer)
            l_size := jr_alen(l_groupInterfaceArray)
            
            
            l_index := 0
            WHILE (l_index &lt; l_size) DO
                l_indexOfGroup := jm_indexOf_1__hO__cBasicArrayList(jgetf_groupWithActionsList__cGDConditionWithGroupActions(this.f_conditionWIthGroupActions), l_groupInterfaceArray.a[l_index])
                IF (l_indexOfGroup &gt;= 0) THEN
                    l_node := (jcast_GDNode(jm_get_1__hI__cBasicArrayList(jgetf_actionForGroupsList__cGDConditionWithGroupActions(this.f_conditionWIthGroupActions), l_indexOfGroup)))
                    IF TRUE THEN
                        jr_throw(RuntimeException__new_0__h())
                    END
                    l_tempGameLayerUtil := TempGameLayerUtil__s_getInstance_0__h()
                    jm_clear_0__h__cTempGameLayerUtil(l_tempGameLayerUtil)
                    jr_asetObjArray(jgetf_gameLayerArray__cTempGameLayerUtil(l_tempGameLayerUtil), 0, l_ownerLayer)
                    jr_asetObjArray(jgetf_gameLayerArray__cTempGameLayerUtil(l_tempGameLayerUtil), 1, l_collisionLayer)
                    jm_clear2_0__h__cTempGameLayerUtil(l_tempGameLayerUtil)
                END
                l_index := l_index + 1
            END
        ELSE
        END
END m_collide_2__pOO_rV;
(*jparams GDCustomCollidableBehavior__m_isCollisionInterface_2__pOO_rZ CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (this: GDCustomCollidableBehavior) m_isCollisionInterface_2__pOO_rZ*(l_ownerLayer: Object; l_collidableInterfaceCompositeInterface: Object): BOOLEAN;
BEGIN
        ForcedLogUtil__s_log_2__hTO(jr_str("No Longer Used"), this)
        RETURN FALSE
    RETURN FALSE
END m_isCollisionInterface_2__pOO_rZ;
(*jparams GDCustomCollidableBehavior__m_collideInterface_2__pOO_rV CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (this: GDCustomCollidableBehavior) m_collideInterface_2__pOO_rV*(l_ownerLayer: Object; l_collidableInterfaceCompositeInterface: Object);
BEGIN
        ForcedLogUtil__s_log_2__hTO(jr_str("No Longer Used"), this)
END m_collideInterface_2__pOO_rV;
(*jparams GDCustomCollidableBehavior__m_toString_3__pOOO_rT CollidableCompositeLayer,CollidableCompositeLayer,StringMaker*)
PROCEDURE (this: GDCustomCollidableBehavior) m_toString_3__pOOO_rT*(l_ownerLayer: Object; l_collisionLayer: Object; l_stringBuilder: Object): Object;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
        l_size := jr_alen(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_ownerLayer))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            jm_append_1__hT__cStringMaker(l_stringBuilder, jm_toString_1__hO__cStringUtil(this.f_stringUtil, jr_elemObjArray(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_ownerLayer), l_index)))
            l_index := l_index + 1
        END
        jm_append_1__hT__cStringMaker(l_stringBuilder, jr_str(" != "))
        l_size := jr_alen(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_collisionLayer))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            jm_append_1__hT__cStringMaker(l_stringBuilder, jm_toString_1__hO__cStringUtil(this.f_stringUtil, jr_elemObjArray(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_collisionLayer), l_index)))
            l_index := l_index + 1
        END
        RETURN jm_toString_0__h__cStringMaker(l_stringBuilder)
    RETURN NIL
END m_toString_3__pOOO_rT;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
