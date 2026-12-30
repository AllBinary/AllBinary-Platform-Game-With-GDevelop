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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

::GDCustomCollidableBehavior &lt;- class(::CollidableBaseBehavior) {
    static jclassname = "GDCustomCollidableBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    stringUtil = null;
    conditionWIthGroupActions = null;

    function initFields_GDCustomCollidableBehavior() {
        this.stringUtil = ::StringUtil.getInstance_0();
        ;
    }
    

    function jinit_GDCustomCollidableBehavior_2(collidableBehavior, collidable) {
        ::CollidableBaseBehavior.jinit_CollidableBaseBehavior_1.call(this, collidable);
        this.initFields_GDCustomCollidableBehavior();
        this.conditionWIthGroupActions = collidableBehavior;
        return this;
    }
    

    function isCollision_2(ownerLayer, collisionLayer) {
        local collisionMaskCustomGameLayer = (collisionLayer);
        return ::CollidableBaseBehavior.isCollision_2.call(this, ownerLayer, collisionLayer);
    }
    

    function isCollision2_2(ownerLayer, collisionLayer) {
        if (((collisionLayer.getCollidableInferface_0()).conditionWIthGroupActions.groupWithActionsList.size_0() &gt; 0)) {
            if ((ownerLayer.getGroupInterface_0()[0] != collisionLayer.getGroupInterface_0()[0])) {
                return ::CollidableBaseBehavior.isCollision_2.call(this, ownerLayer, collisionLayer);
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
