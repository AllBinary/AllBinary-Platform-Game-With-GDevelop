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
package org.allbinary.game.layer.special;

import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.collision.CollidableBaseBehavior;
import org.allbinary.game.collision.CollidableInterfaceCompositeInterface;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupInterface;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;

class GDCustomCollidableBehavior extends CollidableBaseBehavior {
    private final stringUtil : StringUtil;
    public final conditionWIthGroupActions : GDConditionWithGroupActions;
    public function new(collidableBehavior : GDConditionWithGroupActions, collidable : Bool) {
        super(collidable);
        this.stringUtil = StringUtil.getInstance();
        this.conditionWIthGroupActions = collidableBehavior;
    }

    public override function isCollision(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer) : Bool {
        final collisionMaskCustomGameLayer : GDCustomGameLayer = ((cast collisionLayer : GDCustomGameLayer));
        return super.isCollision(ownerLayer, collisionLayer);
    }

    public function isCollision2(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer) : Bool {
        if (((cast collisionLayer.getCollidableInferface() : GDCustomCollidableBehavior)).conditionWIthGroupActions.groupWithActionsList.size() &gt; 0) {
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                return super.isCollision(ownerLayer, collisionLayer);
            }
        } else {
        }
        return false;
    }

    // throws Exception
    public override function collide(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer) : Void {
        if (((cast collisionLayer : CollidableDestroyableDamageableLayer)).isDestroyed()) {
            return;
        }
        if (((cast ownerLayer : CollidableDestroyableDamageableLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0) {
            final groupInterfaceArray : haxe.ds.Vector&lt;Group&gt; = collisionLayer.getGroupInterface();
            final size : Int = groupInterfaceArray.length;
            var indexOfGroup : Int = 0;
            var node : GDNode = null;
            for (index in 0...size) {
                indexOfGroup = jre.lang.JavaString.indexOfValue(this.conditionWIthGroupActions.groupWithActionsList, groupInterfaceArray[index]);
                if (indexOfGroup &gt;= 0) {
                    node = ((cast this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup) : GDNode));
                    if (true) {
                        throw new jre.lang.JavaException();
                    }
                    final tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance();
                    tempGameLayerUtil.clear();
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer;
                    tempGameLayerUtil.clear2();
                }
            }
        } else {
        }
    }

    public override function isCollisionInterface(ownerLayer : CollidableCompositeLayer, collidableInterfaceCompositeInterface : CollidableInterfaceCompositeInterface) : Bool {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }

    // throws Exception
    public override function collideInterface(ownerLayer : CollidableCompositeLayer, collidableInterfaceCompositeInterface : CollidableInterfaceCompositeInterface) : Void {
        ForcedLogUtil.log("No Longer Used", this);
    }

    public function toString(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer, stringBuilder : StringMaker) : String {
        var size : Int = ownerLayer.getGroupInterface().length;
        for (index in 0...size) {
            stringBuilder.append(this.stringUtil.toString(ownerLayer.getGroupInterface()[index]));
        }
        stringBuilder.append(" != ");
        size = collisionLayer.getGroupInterface().length;
        for (index in 0...size) {
            stringBuilder.append(this.stringUtil.toString(collisionLayer.getGroupInterface()[index]));
        }
        return Std.string(stringBuilder);
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
