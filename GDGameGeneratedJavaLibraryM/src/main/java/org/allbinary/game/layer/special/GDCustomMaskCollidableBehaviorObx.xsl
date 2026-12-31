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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass GDCustomMaskCollidableBehavior extends CollidableBaseBehavior*)
TYPE
  GDCustomMaskCollidableBehavior* = POINTER TO RECORD (CollidableBaseBehavior)
    f_stringUtil*: Object
    f_rectangleCollisionUtil*: Object
    f_conditionWIthGroupActions*: Object
    f_COLLISION_MASK_COLOR*: Object
    f_basicColorUtil*: Object
  END
VAR
  GDCustomMaskCollidableBehavior__sinit: BOOLEAN
PROCEDURE GDCustomMaskCollidableBehavior__clinit*();
BEGIN
    IF GDCustomMaskCollidableBehavior__sinit THEN RETURN END
    GDCustomMaskCollidableBehavior__sinit := TRUE
    CollidableBaseBehavior__clinit()
END GDCustomMaskCollidableBehavior__clinit;
PROCEDURE GDCustomMaskCollidableBehavior__initFields*(this: GDCustomMaskCollidableBehavior);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_COLLISION_MASK_COLOR := jgetf_YELLOW__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h())
    this.f_basicColorUtil := BasicColorSetUtil__s_getInstance_0__h()
END GDCustomMaskCollidableBehavior__initFields;
PROCEDURE GDCustomMaskCollidableBehavior__init_2__pOZ*(this: GDCustomMaskCollidableBehavior; l_collidableBehavior: Object; l_collidable: BOOLEAN);
BEGIN
        CollidableBaseBehavior__init_1__hZ(this, l_collidable)
        GDCustomMaskCollidableBehavior__initFields(this)
        this.f_conditionWIthGroupActions := l_collidableBehavior
END GDCustomMaskCollidableBehavior__init_2__pOZ;
PROCEDURE GDCustomMaskCollidableBehavior__new_2__pOZ*(l_collidableBehavior: Object; l_collidable: BOOLEAN): Object;
  VAR this: GDCustomMaskCollidableBehavior
BEGIN
    GDCustomMaskCollidableBehavior__clinit()
    NEW(this)
    GDCustomMaskCollidableBehavior__init_2__pOZ(this, l_collidableBehavior, l_collidable)
    RETURN this
END GDCustomMaskCollidableBehavior__new_2__pOZ;
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_update_0__p_rV*();
BEGIN
        jr_throw(RuntimeException__new_1__hT(jgetf_NOT_IMPLEMENTED__cCommonStrings(this.f_commonStrings)))
END m_update_0__p_rV;
(*jparams GDCustomMaskCollidableBehavior__m_isCollision_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_isCollision_2__pOO_rZ*(l_ownerLayer: Object; l_collisionLayer: Object): BOOLEAN;
  VAR
    l_gameGlobals: Object
    l_customGameLayer: Object
    l_collisionMaskCustomGameLayer2: Object
    l_frame: INT32
    l_ownerMaskRectangle: Object
    l_ownerMaskPoint: Object
    l_ownerViewPosition: Object
    l_ownerViewX: INT32
    l_ownerViewY: INT32
    l_viewPosition: Object
    l_viewX: INT32
    l_viewY: INT32
    l_frame2: INT32
    l_maskRectangle: Object
    l_maskPoint: Object
BEGIN
        IF (l_ownerLayer = l_collisionLayer) THEN
            RETURN FALSE
        END
        l_gameGlobals := GDGameGlobals__s_getInstance_0__h()
        l_customGameLayer := (jcast_GDCustomGameLayer(l_collisionLayer))
        l_collisionMaskCustomGameLayer2 := jcast_GDCustomGameLayer(l_ownerLayer)
        l_frame := jm_getFrame_0__h__cIndexedAnimation(jm_getIndexedAnimationInterface_0__h__cGDCustomGameLayer(l_collisionMaskCustomGameLayer2))
        l_ownerMaskRectangle := jr_elemObjArray(jr_toObjArray(jr_elemObjArray(jgetf_rectangleArrayOfArrays__cGDCustomGameLayer(l_collisionMaskCustomGameLayer2), jgetf_animation__cGDObject(jgetf_gdObject__cGDCustomGameLayer(l_collisionMaskCustomGameLayer2)))), l_frame)
        l_ownerMaskPoint := jm_getPoint_0__h__cRectangle(l_ownerMaskRectangle)
        l_ownerViewPosition := jm_getViewPosition_0__h__cCollidableCompositeLayer(l_ownerLayer)
        l_ownerViewX := jm_getX_0__h__cViewPositionBase(l_ownerViewPosition)
        l_ownerViewY := jm_getY_0__h__cViewPositionBase(l_ownerViewPosition)
        l_viewPosition := jm_getViewPosition_0__h__cGDCustomGameLayer(l_customGameLayer)
        l_viewX := jm_getX_0__h__cViewPositionBase(l_viewPosition)
        l_viewY := jm_getY_0__h__cViewPositionBase(l_viewPosition)
        IF jm_hasCollisionMask_0__h__cGDCustomGameLayer(l_customGameLayer) THEN
            l_frame2 := jm_getFrame_0__h__cIndexedAnimation(jm_getIndexedAnimationInterface_0__h__cGDCustomGameLayer(l_customGameLayer))
            l_maskRectangle := jr_elemObjArray(jr_toObjArray(jr_elemObjArray(jgetf_rectangleArrayOfArrays__cGDCustomGameLayer(l_customGameLayer), jgetf_animation__cGDObject(jgetf_gdObject__cGDCustomGameLayer(l_customGameLayer)))), l_frame2)
            l_maskPoint := jm_getPoint_0__h__cRectangle(l_maskRectangle)
            RETURN jm_isCollision_8__hIIIIIIII__cRectangleCollisionUtil(this.f_rectangleCollisionUtil, (l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)), (l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)), ((l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)) + jm_getWidth_0__h__cRectangle(l_ownerMaskRectangle)), ((l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)) + jm_getHeight_0__h__cRectangle(l_ownerMaskRectangle)), (l_viewX + jm_getX_0__h__cGPoint(l_maskPoint)), (l_viewY + jm_getY_0__h__cGPoint(l_maskPoint)), ((l_viewX + jm_getX_0__h__cGPoint(l_maskPoint)) + jm_getWidth_0__h__cRectangle(l_maskRectangle)), ((l_viewY + jm_getY_0__h__cGPoint(l_maskPoint)) + jm_getHeight_0__h__cRectangle(l_maskRectangle)))
        ELSE
            RETURN jm_isCollision_8__hIIIIIIII__cRectangleCollisionUtil(this.f_rectangleCollisionUtil, (l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)), (l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)), ((l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)) + jm_getWidth_0__h__cRectangle(l_ownerMaskRectangle)), ((l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)) + jm_getHeight_0__h__cRectangle(l_ownerMaskRectangle)), l_viewX, l_viewY, (l_viewX + jm_getWidth_0__h__cGDCustomGameLayer(l_customGameLayer)), (l_viewY + jm_getHeight_0__h__cGDCustomGameLayer(l_customGameLayer)))
        END
    RETURN FALSE
END m_isCollision_2__pOO_rZ;
(*jparams GDCustomMaskCollidableBehavior__m_isCollision2_2__pOO_rZ CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_isCollision2_2__pOO_rZ*(l_ownerLayer: Object; l_collisionLayer: Object): BOOLEAN;
  VAR
    l_customGameLayer: Object
    l_collisionMackCustomGameLayer: Object
    l_frame: INT32
    l_ownerMaskRectangle: Object
    l_ownerMaskPoint: Object
    l_ownerViewPosition: Object
    l_ownerViewX: INT32
    l_ownerViewY: INT32
    l_viewPosition: Object
    l_viewX: INT32
    l_viewY: INT32
    l_frame2: INT32
    l_maskRectangle: Object
    l_maskPoint: Object
BEGIN
        IF (l_ownerLayer = l_collisionLayer) THEN
            RETURN FALSE
        END
        l_customGameLayer := (jcast_GDCustomGameLayer(l_collisionLayer))
        IF (jm_size_0__h__cBasicArrayList(jgetf_groupWithActionsList__cGDConditionWithGroupActions(jgetf_conditionWIthGroupActions__cGDCustomCollidableBehavior((jcast_GDCustomCollidableBehavior(jm_getCollidableInferface_0__h__cGDCustomGameLayer(l_customGameLayer)))))) &gt; 0) THEN
            IF (jr_elemObjArray(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_ownerLayer), 0) # jr_elemObjArray(jm_getGroupInterface_0__h__cCollidableCompositeLayer(l_collisionLayer), 0)) THEN
                l_collisionMackCustomGameLayer := jcast_GDCustomGameLayer(l_ownerLayer)
                l_frame := jm_getFrame_0__h__cIndexedAnimation(jm_getIndexedAnimationInterface_0__h__cGDCustomGameLayer(l_collisionMackCustomGameLayer))
                l_ownerMaskRectangle := jr_elemObjArray(jr_toObjArray(jr_elemObjArray(jgetf_rectangleArrayOfArrays__cGDCustomGameLayer(l_collisionMackCustomGameLayer), jgetf_animation__cGDObject(jgetf_gdObject__cGDCustomGameLayer(l_collisionMackCustomGameLayer)))), l_frame)
                l_ownerMaskPoint := jm_getPoint_0__h__cRectangle(l_ownerMaskRectangle)
                l_ownerViewPosition := jm_getViewPosition_0__h__cCollidableCompositeLayer(l_ownerLayer)
                l_ownerViewX := jm_getX_0__h__cViewPositionBase(l_ownerViewPosition)
                l_ownerViewY := jm_getY_0__h__cViewPositionBase(l_ownerViewPosition)
                l_viewPosition := jm_getViewPosition_0__h__cGDCustomGameLayer(l_customGameLayer)
                l_viewX := jm_getX_0__h__cViewPositionBase(l_viewPosition)
                l_viewY := jm_getY_0__h__cViewPositionBase(l_viewPosition)
                IF jm_hasCollisionMask_0__h__cGDCustomGameLayer(l_customGameLayer) THEN
                    l_frame2 := jm_getFrame_0__h__cIndexedAnimation(jm_getIndexedAnimationInterface_0__h__cGDCustomGameLayer(l_customGameLayer))
                    l_maskRectangle := jr_elemObjArray(jr_toObjArray(jr_elemObjArray(jgetf_rectangleArrayOfArrays__cGDCustomGameLayer(l_customGameLayer), jgetf_animation__cGDObject(jgetf_gdObject__cGDCustomGameLayer(l_customGameLayer)))), l_frame2)
                    l_maskPoint := jm_getPoint_0__h__cRectangle(l_maskRectangle)
                    RETURN jm_isCollision_8__hIIIIIIII__cRectangleCollisionUtil(this.f_rectangleCollisionUtil, (l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)), (l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)), ((l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)) + jm_getWidth_0__h__cRectangle(l_ownerMaskRectangle)), ((l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)) + jm_getHeight_0__h__cRectangle(l_ownerMaskRectangle)), (l_viewX + jm_getX_0__h__cGPoint(l_maskPoint)), (l_viewY + jm_getY_0__h__cGPoint(l_maskPoint)), ((l_viewX + jm_getX_0__h__cGPoint(l_maskPoint)) + jm_getWidth_0__h__cRectangle(l_maskRectangle)), ((l_viewY + jm_getY_0__h__cGPoint(l_maskPoint)) + jm_getHeight_0__h__cRectangle(l_maskRectangle)))
                ELSE
                    RETURN jm_isCollision_8__hIIIIIIII__cRectangleCollisionUtil(this.f_rectangleCollisionUtil, (l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)), (l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)), ((l_ownerViewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)) + jm_getWidth_0__h__cRectangle(l_ownerMaskRectangle)), ((l_ownerViewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)) + jm_getHeight_0__h__cRectangle(l_ownerMaskRectangle)), l_viewX, l_viewY, (l_viewX + jm_getWidth_0__h__cGDCustomGameLayer(l_customGameLayer)), (l_viewY + jm_getHeight_0__h__cGDCustomGameLayer(l_customGameLayer)))
                END
            END
        ELSE
        END
        RETURN FALSE
    RETURN FALSE
END m_isCollision2_2__pOO_rZ;
(*jparams GDCustomMaskCollidableBehavior__m_collide_2__pOO_rV CollidableCompositeLayer,CollidableCompositeLayer*)
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_collide_2__pOO_rV*(l_ownerLayer: Object; l_collisionLayer: Object);
  VAR
    l_groupInterfaceArray: JObjArray
    l_size: INT32
    l_indexOfGroup: INT32
    l_node: Object
    l_tempGameLayerUtil: Object
    l_index: INT32
BEGIN
        IF jm_isDestroyed_0__h__cCollidableDestroyableDamageableLayer((jcast_CollidableDestroyableDamageableLayer(l_collisionLayer))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            RETURN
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
(*jparams GDCustomMaskCollidableBehavior__m_isCollisionInterface_2__pOO_rZ CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_isCollisionInterface_2__pOO_rZ*(l_ownerLayer: Object; l_collidableInterfaceCompositeInterface: Object): BOOLEAN;
BEGIN
        ForcedLogUtil__s_log_2__hTO(jr_str("No Longer Used"), this)
        RETURN FALSE
    RETURN FALSE
END m_isCollisionInterface_2__pOO_rZ;
(*jparams GDCustomMaskCollidableBehavior__m_collideInterface_2__pOO_rV CollidableCompositeLayer,CollidableInterfaceCompositeInterface*)
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_collideInterface_2__pOO_rV*(l_ownerLayer: Object; l_collidableInterfaceCompositeInterface: Object);
BEGIN
        ForcedLogUtil__s_log_2__hTO(jr_str("No Longer Used"), this)
END m_collideInterface_2__pOO_rV;
(*jparams GDCustomMaskCollidableBehavior__m_paint_2__pOO_rV CollidableCompositeLayer,Graphics*)
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_paint_2__pOO_rV*(l_ownerLayer: Object; l_graphics: Object);
  VAR
    l_customGameLayer: Object
    l_frame: INT32
    l_ownerMaskRectangle: Object
    l_ownerMaskPoint: Object
    l_viewPosition: Object
    l_viewX: INT32
    l_viewY: INT32
    l_e: Object
    jres_N96655: JAny
    jexc_N96655: Object
    jtbrk_N96655: BOOLEAN
    jtcont_N96655: BOOLEAN
  PROCEDURE jtry_N96655();
  BEGIN
            l_customGameLayer := jcast_GDCustomGameLayer(l_ownerLayer)
            l_frame := jm_getFrame_0__h__cIndexedAnimation(jm_getIndexedAnimationInterface_0__h__cGDCustomGameLayer(l_customGameLayer))
            l_ownerMaskRectangle := jr_elemObjArray(jr_toObjArray(jr_elemObjArray(jgetf_rectangleArrayOfArrays__cGDCustomGameLayer(l_customGameLayer), jgetf_animation__cGDObject(jgetf_gdObject__cGDCustomGameLayer(l_customGameLayer)))), l_frame)
            l_ownerMaskPoint := jm_getPoint_0__h__cRectangle(l_ownerMaskRectangle)
            l_viewPosition := jm_getViewPosition_0__h__cCollidableCompositeLayer(l_ownerLayer)
            l_viewX := jm_getX_0__h__cViewPositionBase(l_viewPosition)
            l_viewY := jm_getY_0__h__cViewPositionBase(l_viewPosition)
            jm_setBasicColorP_2__hOO__cBasicColorSetUtil(this.f_basicColorUtil, l_graphics, GDCustomMaskCollidableBehavior__uget_COLLISION_MASK_COLOR(this))
            jm_drawRect_4__hIIII__cGraphics(l_graphics, (l_viewX + jm_getX_0__h__cGPoint(l_ownerMaskPoint)), (l_viewY + jm_getY_0__h__cGPoint(l_ownerMaskPoint)), jm_getWidth_0__h__cRectangle(l_ownerMaskRectangle), jm_getHeight_0__h__cRectangle(l_ownerMaskRectangle))
  END jtry_N96655;
BEGIN
        jtbrk_N96655 := FALSE; jtcont_N96655 := FALSE; jres_N96655 := NIL
        PCALL(jres_N96655, jtry_N96655)
        IF jres_N96655 # NIL THEN
            jexc_N96655 := jr_excObj(jres_N96655)
            IF jisa_Exception(jexc_N96655) THEN
                l_e := jexc_N96655
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), jm_getName_0__h__cCollidableCompositeLayer(l_ownerLayer)), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N96655)
            END
        END
END m_paint_2__pOO_rV;
(*jparams GDCustomMaskCollidableBehavior__m_toString_3__pOOO_rT CollidableCompositeLayer,CollidableCompositeLayer,StringMaker*)
PROCEDURE (this: GDCustomMaskCollidableBehavior) m_toString_3__pOOO_rT*(l_ownerLayer: Object; l_collisionLayer: Object; l_stringBuilder: Object): Object;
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
