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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

::GDCustomMaskCollidableBehavior &lt;- class(::CollidableBaseBehavior) {
    static jclassname = "GDCustomMaskCollidableBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    stringUtil = null;
    rectangleCollisionUtil = null;
    conditionWIthGroupActions = null;
    COLLISION_MASK_COLOR = null;
    basicColorUtil = null;

    function initFields_GDCustomMaskCollidableBehavior() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        ;
        this.COLLISION_MASK_COLOR = ::BasicColorFactory.getInstance_0().YELLOW;
        this.basicColorUtil = ::BasicColorSetUtil.getInstance_0();
    }
    

    function jinit_GDCustomMaskCollidableBehavior_2(collidableBehavior, collidable) {
        ::CollidableBaseBehavior.jinit_CollidableBaseBehavior_1.call(this, collidable);
        this.initFields_GDCustomMaskCollidableBehavior();
        this.conditionWIthGroupActions = collidableBehavior;
        return this;
    }
    

    function update_0() {
        throw ::RuntimeException().jinit_RuntimeException_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function isCollision_2(ownerLayer, collisionLayer) {
        if ((ownerLayer == collisionLayer)) {
            return false;
        }
        local gameGlobals = ::GDGameGlobals.getInstance_0();
        local customGameLayer = (collisionLayer);
        local collisionMaskCustomGameLayer2 = ownerLayer;
        local frame = collisionMaskCustomGameLayer2.getIndexedAnimationInterface_0().getFrame_0();
        local ownerMaskRectangle = collisionMaskCustomGameLayer2.rectangleArrayOfArrays[collisionMaskCustomGameLayer2.gdObject.animation][frame];
        local ownerMaskPoint = ownerMaskRectangle.getPoint_0();
        local ownerViewPosition = ownerLayer.getViewPosition_0();
        local ownerViewX = ownerViewPosition.getX_0();
        local ownerViewY = ownerViewPosition.getY_0();
        local viewPosition = customGameLayer.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        if (customGameLayer.hasCollisionMask_0()) {
            local frame2 = customGameLayer.getIndexedAnimationInterface_0().getFrame_0();
            local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame2];
            local maskPoint = maskRectangle.getPoint_0();
            return this.rectangleCollisionUtil.isCollision_8(::jint(ownerViewX + ownerMaskPoint.getX_0()), ::jint(ownerViewY + ownerMaskPoint.getY_0()), ::jint(::jint(ownerViewX + ownerMaskPoint.getX_0()) + ownerMaskRectangle.getWidth_0()), ::jint(::jint(ownerViewY + ownerMaskPoint.getY_0()) + ownerMaskRectangle.getHeight_0()), ::jint(viewX + maskPoint.getX_0()), ::jint(viewY + maskPoint.getY_0()), ::jint(::jint(viewX + maskPoint.getX_0()) + maskRectangle.getWidth_0()), ::jint(::jint(viewY + maskPoint.getY_0()) + maskRectangle.getHeight_0()));
        } else {
            return this.rectangleCollisionUtil.isCollision_8(::jint(ownerViewX + ownerMaskPoint.getX_0()), ::jint(ownerViewY + ownerMaskPoint.getY_0()), ::jint(::jint(ownerViewX + ownerMaskPoint.getX_0()) + ownerMaskRectangle.getWidth_0()), ::jint(::jint(ownerViewY + ownerMaskPoint.getY_0()) + ownerMaskRectangle.getHeight_0()), viewX, viewY, ::jint(viewX + customGameLayer.getWidth_0()), ::jint(viewY + customGameLayer.getHeight_0()));
        }
    }
    

    function isCollision2_2(ownerLayer, collisionLayer) {
        if ((ownerLayer == collisionLayer)) {
            return false;
        }
        local customGameLayer = (collisionLayer);
        if (((customGameLayer.getCollidableInferface_0()).conditionWIthGroupActions.groupWithActionsList.size_0() &gt; 0)) {
            if ((ownerLayer.getGroupInterface_0()[0] != collisionLayer.getGroupInterface_0()[0])) {
                local collisionMackCustomGameLayer = ownerLayer;
                local frame = collisionMackCustomGameLayer.getIndexedAnimationInterface_0().getFrame_0();
                local ownerMaskRectangle = collisionMackCustomGameLayer.rectangleArrayOfArrays[collisionMackCustomGameLayer.gdObject.animation][frame];
                local ownerMaskPoint = ownerMaskRectangle.getPoint_0();
                local ownerViewPosition = ownerLayer.getViewPosition_0();
                local ownerViewX = ownerViewPosition.getX_0();
                local ownerViewY = ownerViewPosition.getY_0();
                local viewPosition = customGameLayer.getViewPosition_0();
                local viewX = viewPosition.getX_0();
                local viewY = viewPosition.getY_0();
                if (customGameLayer.hasCollisionMask_0()) {
                    local frame2 = customGameLayer.getIndexedAnimationInterface_0().getFrame_0();
                    local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame2];
                    local maskPoint = maskRectangle.getPoint_0();
                    return this.rectangleCollisionUtil.isCollision_8(::jint(ownerViewX + ownerMaskPoint.getX_0()), ::jint(ownerViewY + ownerMaskPoint.getY_0()), ::jint(::jint(ownerViewX + ownerMaskPoint.getX_0()) + ownerMaskRectangle.getWidth_0()), ::jint(::jint(ownerViewY + ownerMaskPoint.getY_0()) + ownerMaskRectangle.getHeight_0()), ::jint(viewX + maskPoint.getX_0()), ::jint(viewY + maskPoint.getY_0()), ::jint(::jint(viewX + maskPoint.getX_0()) + maskRectangle.getWidth_0()), ::jint(::jint(viewY + maskPoint.getY_0()) + maskRectangle.getHeight_0()));
                } else {
                    return this.rectangleCollisionUtil.isCollision_8(::jint(ownerViewX + ownerMaskPoint.getX_0()), ::jint(ownerViewY + ownerMaskPoint.getY_0()), ::jint(::jint(ownerViewX + ownerMaskPoint.getX_0()) + ownerMaskRectangle.getWidth_0()), ::jint(::jint(ownerViewY + ownerMaskPoint.getY_0()) + ownerMaskRectangle.getHeight_0()), viewX, viewY, ::jint(viewX + customGameLayer.getWidth_0()), ::jint(viewY + customGameLayer.getHeight_0()));
                }
            }
        } else {
        }
        return false;
    }
    

    function collide_2(ownerLayer, collisionLayer) {
        if ((collisionLayer).isDestroyed_0()) {
            return;
        }
        if ((ownerLayer).isDestroyed_0()) {
            return;
        }
        if ((this.conditionWIthGroupActions.groupWithActionsList.size_0() &gt; 0)) {
            local groupInterfaceArray = collisionLayer.getGroupInterface_0();
            local size = groupInterfaceArray.len();
            local indexOfGroup = 0;
            local node = null;
            for (local index = 0; (index &lt; size); index++) {
                indexOfGroup = ::jcall(this.conditionWIthGroupActions.groupWithActionsList, "indexOf_1", groupInterfaceArray[index]);
                if ((indexOfGroup &gt;= 0)) {
                    node = (this.conditionWIthGroupActions.actionForGroupsList.get_1(indexOfGroup));
                    if (true) {
                        throw ::RuntimeException().jinit_RuntimeException_0();
                    }
                    local tempGameLayerUtil = ::TempGameLayerUtil.getInstance_0();
                    tempGameLayerUtil.clear_0();
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer;
                    tempGameLayerUtil.clear2_0();
                }
            }
        } else {
        }
    }
    

    function isCollisionInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2("No Longer Used", this);
        return false;
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2("No Longer Used", this);
    }
    

    function paint_2(ownerLayer, graphics) {
        try {
            local customGameLayer = ownerLayer;
            local frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0();
            local ownerMaskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
            local ownerMaskPoint = ownerMaskRectangle.getPoint_0();
            local viewPosition = ownerLayer.getViewPosition_0();
            local viewX = viewPosition.getX_0();
            local viewY = viewPosition.getY_0();
            this.basicColorUtil.setBasicColorP_2(graphics, this.COLLISION_MASK_COLOR);
            graphics.drawRect_4(::jint(viewX + ownerMaskPoint.getX_0()), ::jint(viewY + ownerMaskPoint.getY_0()), ownerMaskRectangle.getWidth_0(), ownerMaskRectangle.getHeight_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4((this.commonStrings.EXCEPTION + ::jcall(ownerLayer, "getName_0")), this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toString_3(ownerLayer, collisionLayer, stringBuilder) {
        local size = ownerLayer.getGroupInterface_0().len();
        for (local index = 0; (index &lt; size); index++) {
            stringBuilder.append_1(::jcall(this.stringUtil, "toString_1", ownerLayer.getGroupInterface_0()[index]));
        }
        stringBuilder.append_1(" != ");
        size = collisionLayer.getGroupInterface_0().len();
        for (local index = 0; (index &lt; size); index++) {
            stringBuilder.append_1(::jcall(this.stringUtil, "toString_1", collisionLayer.getGroupInterface_0()[index]));
        }
        return ::jcall(stringBuilder, "toString_0");
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
