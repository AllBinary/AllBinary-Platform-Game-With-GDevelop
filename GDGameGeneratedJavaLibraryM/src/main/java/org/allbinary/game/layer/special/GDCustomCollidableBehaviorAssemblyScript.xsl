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
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// import org.allbinary.game.collision.CollidableBaseBehavior
// import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
// import org.allbinary.game.identification.Group
// import org.allbinary.game.identification.GroupInterface
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layer.GDCustomGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDObject
// import org.allbinary.logic.communication.log.ForcedLogUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCellType
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

@global export class GDCustomCollidableBehavior extends CollidableBaseBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.special.GDCustomCollidableBehavior";
    }
    stringUtil: StringUtil | null = null;
    conditionWIthGroupActions: GDConditionWithGroupActions | null = null;

    jfields_GDCustomCollidableBehavior(): void {
    this.stringUtil = StringUtil.getInstance();
    
    }
    

    jinit_GDCustomCollidableBehavior_2(collidableBehavior: GDConditionWithGroupActions | null, collidable: bool): GDCustomCollidableBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_CollidableBaseBehavior_1(collidable);
        this.jfields_GDCustomCollidableBehavior();
        this.conditionWIthGroupActions = collidableBehavior;
        return this;
    }
    

    isCollision(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let collisionMaskCustomGameLayer: GDCustomGameLayer | null = (changetype&lt;GDCustomGameLayer | null&gt;(collisionLayer));
        return super.isCollision(ownerLayer, collisionLayer);
    }
    

    isCollision2(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (jnp((changetype&lt;GDCustomCollidableBehavior | null&gt;(collisionLayer!.getCollidableInferface()))).conditionWIthGroupActions!.groupWithActionsList!.size() &gt; 0) { if (JThrowable.pending !== null) return false;
            if (JArrays.get(ownerLayer!.getGroupInterface(), 0) != JArrays.get(collisionLayer!.getGroupInterface(), 0)) { if (JThrowable.pending !== null) return false;
                return super.isCollision(ownerLayer, collisionLayer);
            } if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    collide(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null): void {
        if (JThrowable.pending !== null) return;
        if ((changetype&lt;CollidableDestroyableDamageableLayer | null&gt;(collisionLayer))!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if ((changetype&lt;CollidableDestroyableDamageableLayer | null&gt;(ownerLayer))!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.conditionWIthGroupActions!.groupWithActionsList!.size() &gt; 0) { if (JThrowable.pending !== null) return;
            let groupInterfaceArray: StaticArray&lt;Group | null&gt; | null = collisionLayer!.getGroupInterface(); if (JThrowable.pending !== null) return;
            let size: i32 = groupInterfaceArray!.length;
            let indexOfGroup: i32 = 0;
            let node: GDNode | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = this.conditionWIthGroupActions!.groupWithActionsList!.indexOf(JArrays.get(groupInterfaceArray, index)); if (JThrowable.pending !== null) return; indexOfGroup = jt; }; if (JThrowable.pending !== null) return;
                if (indexOfGroup &gt;= 0) {
                    { const jt = (changetype&lt;GDNode | null&gt;(this.conditionWIthGroupActions!.actionForGroupsList!.get(indexOfGroup))); if (JThrowable.pending !== null) return; node = jt; }; if (JThrowable.pending !== null) return;
                    if (true) {
                        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
                    } if (JThrowable.pending !== null) return;
                    let tempGameLayerUtil: TempGameLayerUtil | null = TempGameLayerUtil.getInstance(); if (JThrowable.pending !== null) return;
                    tempGameLayerUtil!.clear(); if (JThrowable.pending !== null) return;
                    JArrays.put(tempGameLayerUtil!.gameLayerArray, 0, ownerLayer); if (JThrowable.pending !== null) return;
                    JArrays.put(tempGameLayerUtil!.gameLayerArray, 1, collisionLayer); if (JThrowable.pending !== null) return;
                    tempGameLayerUtil!.clear2(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    isCollisionInterface(ownerLayer: CollidableCompositeLayer | null, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface | null): bool {
        if (JThrowable.pending !== null) return false;
        ForcedLogUtil.log("No Longer Used", this); if (JThrowable.pending !== null) return false;
        return false;
    }
    

    collideInterface(ownerLayer: CollidableCompositeLayer | null, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface | null): void {
        if (JThrowable.pending !== null) return;
        ForcedLogUtil.log("No Longer Used", this); if (JThrowable.pending !== null) return;
    }
    

    toString3(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null, stringBuilder: StringMaker | null): string | null {
        if (JThrowable.pending !== null) return null;
        let size: i32 = JArrays.lenp(ownerLayer!.getGroupInterface()); if (JThrowable.pending !== null) return null;
        for (let index: i32 = 0; index &lt; size; index++) {
            stringBuilder!.append(this.stringUtil!.toString1(JArrays.get(ownerLayer!.getGroupInterface(), index))); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        stringBuilder!.append(" != "); if (JThrowable.pending !== null) return null;
        { const jt = JArrays.lenp(collisionLayer!.getGroupInterface()); if (JThrowable.pending !== null) return null; size = jt; }; if (JThrowable.pending !== null) return null;
        for (let index: i32 = 0; index &lt; size; index++) {
            stringBuilder!.append(this.stringUtil!.toString1(JArrays.get(collisionLayer!.getGroupInterface(), index))); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(stringBuilder);
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
