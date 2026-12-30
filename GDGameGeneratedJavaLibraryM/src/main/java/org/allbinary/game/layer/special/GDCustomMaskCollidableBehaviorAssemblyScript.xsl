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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.collision.CollidableBaseBehavior
// import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
// import org.allbinary.game.identification.Group
// import org.allbinary.game.identification.GroupInterface
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layer.GDCustomGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.BasicColorSetUtil
// import org.allbinary.logic.communication.log.ForcedLogUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.GeographicMapCellType
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.view.ViewPositionBase
// import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

@global export class GDCustomMaskCollidableBehavior extends CollidableBaseBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior";
    }
    stringUtil: StringUtil | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    conditionWIthGroupActions: GDConditionWithGroupActions | null = null;
    COLLISION_MASK_COLOR: BasicColor | null = null;
    basicColorUtil: BasicColorSetUtil | null = null;

    jfields_GDCustomMaskCollidableBehavior(): void {
    this.stringUtil = StringUtil.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    
    this.COLLISION_MASK_COLOR = jnp(BasicColorFactory.getInstance()).YELLOW;
    this.basicColorUtil = BasicColorSetUtil.getInstance();
    }
    

    jinit_GDCustomMaskCollidableBehavior_2(collidableBehavior: GDConditionWithGroupActions | null, collidable: bool): GDCustomMaskCollidableBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_CollidableBaseBehavior_1(collidable);
        this.jfields_GDCustomMaskCollidableBehavior();
        this.conditionWIthGroupActions = collidableBehavior;
        return this;
    }
    

    update(): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(this.commonStrings!.NOT_IMPLEMENTED)); return; }
    }
    

    isCollision(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (ownerLayer == collisionLayer) {
            return false;
        }
        let gameGlobals: GDGameGlobals | null = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return false;
        let customGameLayer: GDCustomGameLayer | null = (changetype&lt;GDCustomGameLayer | null&gt;(collisionLayer));
        let collisionMaskCustomGameLayer2: GDCustomGameLayer | null = changetype&lt;GDCustomGameLayer | null&gt;(ownerLayer);
        let frame: i32 = jnp(collisionMaskCustomGameLayer2!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return false;
        let ownerMaskRectangle: Rectangle | null = JArrays.get(JArrays.get(collisionMaskCustomGameLayer2!.rectangleArrayOfArrays, collisionMaskCustomGameLayer2!.gdObject!.animation), frame); if (JThrowable.pending !== null) return false;
        let ownerMaskPoint: GPoint | null = ownerMaskRectangle!.getPoint(); if (JThrowable.pending !== null) return false;
        let ownerViewPosition: ViewPositionBase | null = ownerLayer!.getViewPosition(); if (JThrowable.pending !== null) return false;
        let ownerViewX: i32 = ownerViewPosition!.getX(); if (JThrowable.pending !== null) return false;
        let ownerViewY: i32 = ownerViewPosition!.getY(); if (JThrowable.pending !== null) return false;
        let viewPosition: ViewPositionBase | null = customGameLayer!.getViewPosition(); if (JThrowable.pending !== null) return false;
        let viewX: i32 = viewPosition!.getX(); if (JThrowable.pending !== null) return false;
        let viewY: i32 = viewPosition!.getY(); if (JThrowable.pending !== null) return false;
        if (customGameLayer!.hasCollisionMask()) { if (JThrowable.pending !== null) return false;
            let frame2: i32 = jnp(customGameLayer!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return false;
            let maskRectangle: Rectangle | null = JArrays.get(JArrays.get(customGameLayer!.rectangleArrayOfArrays, customGameLayer!.gdObject!.animation), frame2); if (JThrowable.pending !== null) return false;
            let maskPoint: GPoint | null = maskRectangle!.getPoint(); if (JThrowable.pending !== null) return false;
            return this.rectangleCollisionUtil!.isCollision(ownerViewX + ownerMaskPoint!.getX(), ownerViewY + ownerMaskPoint!.getY(), ownerViewX + ownerMaskPoint!.getX() + ownerMaskRectangle!.getWidth(), ownerViewY + ownerMaskPoint!.getY() + ownerMaskRectangle!.getHeight(), viewX + maskPoint!.getX(), viewY + maskPoint!.getY(), viewX + maskPoint!.getX() + maskRectangle!.getWidth(), viewY + maskPoint!.getY() + maskRectangle!.getHeight());
        } else { if (JThrowable.pending !== null) return false;
            return this.rectangleCollisionUtil!.isCollision(ownerViewX + ownerMaskPoint!.getX(), ownerViewY + ownerMaskPoint!.getY(), ownerViewX + ownerMaskPoint!.getX() + ownerMaskRectangle!.getWidth(), ownerViewY + ownerMaskPoint!.getY() + ownerMaskRectangle!.getHeight(), viewX, viewY, viewX + customGameLayer!.getWidth(), viewY + customGameLayer!.getHeight());
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    isCollision2(ownerLayer: CollidableCompositeLayer | null, collisionLayer: CollidableCompositeLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (ownerLayer == collisionLayer) {
            return false;
        }
        let customGameLayer: GDCustomGameLayer | null = (changetype&lt;GDCustomGameLayer | null&gt;(collisionLayer));
        if (jnp((changetype&lt;GDCustomCollidableBehavior | null&gt;(customGameLayer!.getCollidableInferface()))).conditionWIthGroupActions!.groupWithActionsList!.size() &gt; 0) { if (JThrowable.pending !== null) return false;
            if (JArrays.get(ownerLayer!.getGroupInterface(), 0) != JArrays.get(collisionLayer!.getGroupInterface(), 0)) { if (JThrowable.pending !== null) return false;
                let collisionMackCustomGameLayer: GDCustomGameLayer | null = changetype&lt;GDCustomGameLayer | null&gt;(ownerLayer);
                let frame: i32 = jnp(collisionMackCustomGameLayer!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return false;
                let ownerMaskRectangle: Rectangle | null = JArrays.get(JArrays.get(collisionMackCustomGameLayer!.rectangleArrayOfArrays, collisionMackCustomGameLayer!.gdObject!.animation), frame); if (JThrowable.pending !== null) return false;
                let ownerMaskPoint: GPoint | null = ownerMaskRectangle!.getPoint(); if (JThrowable.pending !== null) return false;
                let ownerViewPosition: ViewPositionBase | null = ownerLayer!.getViewPosition(); if (JThrowable.pending !== null) return false;
                let ownerViewX: i32 = ownerViewPosition!.getX(); if (JThrowable.pending !== null) return false;
                let ownerViewY: i32 = ownerViewPosition!.getY(); if (JThrowable.pending !== null) return false;
                let viewPosition: ViewPositionBase | null = customGameLayer!.getViewPosition(); if (JThrowable.pending !== null) return false;
                let viewX: i32 = viewPosition!.getX(); if (JThrowable.pending !== null) return false;
                let viewY: i32 = viewPosition!.getY(); if (JThrowable.pending !== null) return false;
                if (customGameLayer!.hasCollisionMask()) { if (JThrowable.pending !== null) return false;
                    let frame2: i32 = jnp(customGameLayer!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return false;
                    let maskRectangle: Rectangle | null = JArrays.get(JArrays.get(customGameLayer!.rectangleArrayOfArrays, customGameLayer!.gdObject!.animation), frame2); if (JThrowable.pending !== null) return false;
                    let maskPoint: GPoint | null = maskRectangle!.getPoint(); if (JThrowable.pending !== null) return false;
                    return this.rectangleCollisionUtil!.isCollision(ownerViewX + ownerMaskPoint!.getX(), ownerViewY + ownerMaskPoint!.getY(), ownerViewX + ownerMaskPoint!.getX() + ownerMaskRectangle!.getWidth(), ownerViewY + ownerMaskPoint!.getY() + ownerMaskRectangle!.getHeight(), viewX + maskPoint!.getX(), viewY + maskPoint!.getY(), viewX + maskPoint!.getX() + maskRectangle!.getWidth(), viewY + maskPoint!.getY() + maskRectangle!.getHeight());
                } else { if (JThrowable.pending !== null) return false;
                    return this.rectangleCollisionUtil!.isCollision(ownerViewX + ownerMaskPoint!.getX(), ownerViewY + ownerMaskPoint!.getY(), ownerViewX + ownerMaskPoint!.getX() + ownerMaskRectangle!.getWidth(), ownerViewY + ownerMaskPoint!.getY() + ownerMaskRectangle!.getHeight(), viewX, viewY, viewX + customGameLayer!.getWidth(), viewY + customGameLayer!.getHeight());
                } if (JThrowable.pending !== null) return false;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            let groupInterfaceArray: StaticArray&lt;Group | null&gt; | null = collisionLayer!.getGroupInterface(); if (JThrowable.pending !== null) return;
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
    

    paint(ownerLayer: CollidableCompositeLayer | null, graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let customGameLayer: GDCustomGameLayer | null = changetype&lt;GDCustomGameLayer | null&gt;(ownerLayer);
            let frame: i32 = jnn(jnn(customGameLayer).getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) break;
            let ownerMaskRectangle: Rectangle | null = JArrays.getn(JArrays.getn(jnn(customGameLayer).rectangleArrayOfArrays, jnn(jnn(customGameLayer).gdObject).animation), frame); if (JThrowable.pending !== null) break;
            let ownerMaskPoint: GPoint | null = jnn(ownerMaskRectangle).getPoint(); if (JThrowable.pending !== null) break;
            let viewPosition: ViewPositionBase | null = jnn(ownerLayer).getViewPosition(); if (JThrowable.pending !== null) break;
            let viewX: i32 = jnn(viewPosition).getX(); if (JThrowable.pending !== null) break;
            let viewY: i32 = jnn(viewPosition).getY(); if (JThrowable.pending !== null) break;
            jnn(this.basicColorUtil).setBasicColorP(graphics, this.COLLISION_MASK_COLOR); if (JThrowable.pending !== null) break;
            { const jarg1 = viewX + jnn(ownerMaskPoint).getX(); const jarg2 = viewY + jnn(ownerMaskPoint).getY(); const jarg3 = jnn(ownerMaskRectangle).getWidth(); const jarg4 = jnn(ownerMaskRectangle).getHeight(); if (JThrowable.pending !== null) break; jnn(graphics).drawRect(jarg1, jarg2, jarg3, jarg4); } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION) + jstr(ownerLayer!.getName()), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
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
