<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.layer.special;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.collision.Collidable</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Behavior;
import org.allbinary.game.collision.CollidableInterfaceCompositeInterface;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupInterface;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorSetUtil;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.view.ViewPosition</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDCustomMaskCollidableBehavior extends Collidable</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Behavior {
    private final StringUtil stringUtil = StringUtil.getInstance();

    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

    public final GDConditionWithGroupActions conditionWIthGroupActions;

    public GDCustomMaskCollidableBehavior(final GDConditionWithGroupActions collidableBehavior, final boolean collidable) {
        super(collidable);
        this.@conditionWIthGroupActions = collidableBehavior;
    }

    @Override
    public void update() {
        throw new RuntimeException(this.@commonStrings.NOT_IMPLEMENTED);
    }

    //private final String B = "Bat</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>";
    @Override
    public boolean isCollision(final CollidableCompositeLayer ownerLayer, final CollidableCompositeLayer collisionLayer) {
        if (ownerLayer === collisionLayer) {
            return false;
        }
        //        }
        final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
        //if(((GDCustomGameLayer) ownerLayer).gdObject.type == this.gameGlobals.TILEMAP__COLLISIONMASK) {
        final GDCustomGameLayer customGameLayer = (((GDCustomGameLayer) collisionLayer));
        //return this.isCollision2(collisionLayer);
        final GDCustomGameLayer collisionMaskCustomGameLayer2 = ((GDCustomGameLayer) ownerLayer);
        final int frame = collisionMaskCustomGameLayer2.getIndexedAnimationInterface().getFrame();
        final Rectangle ownerMaskRectangle = collisionMaskCustomGameLayer2.@rectangleArrayOfArrays[collisionMaskCustomGameLayer2.@gdObject.@animation][frame];
        final GPoint ownerMaskPoint = ownerMaskRectangle.getPoint();
        final ViewPosition</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> ownerViewPosition = ownerLayer.getViewPosition();
        final int ownerViewX = ownerViewPosition.getX();
        final int ownerViewY = ownerViewPosition.getY();
        //            final GPoint maskPoint = maskRectangle.getPoint();
        final ViewPosition</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> viewPosition = customGameLayer.getViewPosition();
        final int viewX = viewPosition.getX();
        final int viewY = viewPosition.getY();
        if (customGameLayer.hasCollisionMask()) {
            final int frame2 = customGameLayer.getIndexedAnimationInterface().getFrame();
            final Rectangle maskRectangle = customGameLayer.@rectangleArrayOfArrays[customGameLayer.@gdObject.@animation][frame2];
            final GPoint maskPoint = maskRectangle.getPoint();
            return this.rectangleCollisionUtil.isCollision(ownerViewX + ownerMaskPoint.getX(), ownerViewY + ownerMaskPoint.getY(), ownerViewX + ownerMaskPoint.getX() + ownerMaskRectangle.getWidth(), ownerViewY + ownerMaskPoint.getY() + ownerMaskRectangle.getHeight(), viewX + maskPoint.getX(), viewY + maskPoint.getY(), viewX + maskPoint.getX() + maskRectangle.getWidth(), viewY + maskPoint.getY() + maskRectangle.getHeight());
        } else {
            return this.rectangleCollisionUtil.isCollision(ownerViewX + ownerMaskPoint.getX(), ownerViewY + ownerMaskPoint.getY(), ownerViewX + ownerMaskPoint.getX() + ownerMaskRectangle.getWidth(), ownerViewY + ownerMaskPoint.getY() + ownerMaskRectangle.getHeight(), viewX, viewY, viewX + customGameLayer.getWidth(), viewY + customGameLayer.getHeight());
        }
    }

    // TODO TWB Special Super Efficient Collision Processing
    public boolean isCollision2(final CollidableCompositeLayer ownerLayer, final CollidableCompositeLayer collisionLayer) {
        //this.logUtil.put(stringBuilder.append(commonSeps.COLON).append(ownerLayer.getName()).append(commonSeps.COLON).append(collisionLayer.getName()).toString(), this, IS_COLLISION);
        if (ownerLayer === collisionLayer) {
            return false;
        }
        //        }
        final GDCustomGameLayer customGameLayer = (((GDCustomGameLayer) collisionLayer));
        //if(this.collidableBehavior.groupCollisionList.size() &gt; 0) {
        if ((((GDCustomCollidableBehavior) customGameLayer.getCollidableInferface())).@conditionWIthGroupActions.@groupWithActionsList.size() &gt; 0) {
            //this.logUtil.put(stringBuilder.append(ownerLayer.getGroupInterface()[0]).append(" != ").append(collisionLayer.getGroupInterface()[0]).toString(), this, IS_COLLISION);
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                //return super.isCollision(collisionLayer);
                final GDCustomGameLayer collisionMackCustomGameLayer = ((GDCustomGameLayer) ownerLayer);
                final int frame = collisionMackCustomGameLayer.getIndexedAnimationInterface().getFrame();
                final Rectangle ownerMaskRectangle = collisionMackCustomGameLayer.@rectangleArrayOfArrays[collisionMackCustomGameLayer.@gdObject.@animation][frame];
                final GPoint ownerMaskPoint = ownerMaskRectangle.getPoint();
                final ViewPosition</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> ownerViewPosition = ownerLayer.getViewPosition();
                final int ownerViewX = ownerViewPosition.getX();
                final int ownerViewY = ownerViewPosition.getY();
                //            final GPoint maskPoint = maskRectangle.getPoint();
                final ViewPosition</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> viewPosition = customGameLayer.getViewPosition();
                final int viewX = viewPosition.getX();
                final int viewY = viewPosition.getY();
                if (customGameLayer.hasCollisionMask()) {
                    final int frame2 = customGameLayer.getIndexedAnimationInterface().getFrame();
                    final Rectangle maskRectangle = customGameLayer.@rectangleArrayOfArrays[customGameLayer.@gdObject.@animation][frame2];
                    final GPoint maskPoint = maskRectangle.getPoint();
                    return this.rectangleCollisionUtil.isCollision(ownerViewX + ownerMaskPoint.getX(), ownerViewY + ownerMaskPoint.getY(), ownerViewX + ownerMaskPoint.getX() + ownerMaskRectangle.getWidth(), ownerViewY + ownerMaskPoint.getY() + ownerMaskRectangle.getHeight(), viewX + maskPoint.getX(), viewY + maskPoint.getY(), viewX + maskPoint.getX() + maskRectangle.getWidth(), viewY + maskPoint.getY() + maskRectangle.getHeight());
                } else {
                    return this.rectangleCollisionUtil.isCollision(ownerViewX + ownerMaskPoint.getX(), ownerViewY + ownerMaskPoint.getY(), ownerViewX + ownerMaskPoint.getX() + ownerMaskRectangle.getWidth(), ownerViewY + ownerMaskPoint.getY() + ownerMaskRectangle.getHeight(), viewX, viewY, viewX + customGameLayer.getWidth(), viewY + customGameLayer.getHeight());
                }
            }
        } else {
        }
        return false;
    }

    //public void collide(CollidableDestroyableDamageableTeamLayer collisionLayer)
    @Override
    public void collide(final CollidableCompositeLayer ownerLayer, final CollidableCompositeLayer collisionLayer) throws Exception {
        if ((((CollidableDestroyableDamageableLayer) collisionLayer)).isDestroyed()) {
            return;
        }
        if ((((CollidableDestroyableDamageableLayer) ownerLayer)).isDestroyed()) {
            return;
        }
        if (this.conditionWIthGroupActions.@groupWithActionsList.size() &gt; 0) {
            //this.logUtil.put(stringBuilder.append(COLLIDE).append(commonSeps.COLON).append(ownerLayer.getName()).append(commonSeps.COLON).append(collisionLayer.getName()).toString(), this, COLLIDE);
            final Group[] groupInterfaceArray = collisionLayer.getGroupInterface();
            //final GroupInterface[] groupInterfaceArray = ownerLayer.getGroupInterface();
            final int size = groupInterfaceArray.length;
            int indexOfGroup;
            GDNode node;
            for (int index = 0; index &lt; size; index++) {
                indexOfGroup = this.conditionWIthGroupActions.@groupWithActionsList.indexOf(groupInterfaceArray[index]);
                //                this.logUtil.put(this.toString(collisionLayer, stringBuilder), this, COLLIDE);
                if (indexOfGroup &gt;= 0) {
                    //this.logUtil.putF("groupIndex: " + indexOfGroup, this, COLLIDE);
                    node = (((GDNode) this.conditionWIthGroupActions.@actionForGroupsList.get(indexOfGroup)));
                    if (true) {
                        throw new RuntimeException();
                    }
                    final TempGameLayerUtil tempGameLayerUtil = TempGameLayerUtil.getInstance();
                    tempGameLayerUtil.clear();
                    tempGameLayerUtil.@gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil.@gameLayerArray[1] = collisionLayer;
                    //node.processGD(tempGameLayerUtil.gameLayerArray);
                    tempGameLayerUtil.clear2();
                }
            }
        } else {
        }
    }

    @Override
    public boolean isCollisionInterface(final CollidableCompositeLayer ownerLayer, final CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log('No Longer Used', this);
        return false;
    }

    @Override
    public void collideInterface(final CollidableCompositeLayer ownerLayer, final CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface) throws Exception {
        ForcedLogUtil.log('No Longer Used', this);
    }

    private final BasicColor COLLISION_MASK_COLOR = BasicColorFactory.getInstance().@YELLOW;

    protected final BasicColorSetUtil basicColorUtil = BasicColorSetUtil.getInstance();

    @Override
    public void paint(final CollidableCompositeLayer ownerLayer, final Graphics graphics) {
        try {
            final GDCustomGameLayer customGameLayer = ((GDCustomGameLayer) ownerLayer);
            final int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
            final Rectangle ownerMaskRectangle = customGameLayer.@rectangleArrayOfArrays[customGameLayer.@gdObject.@animation][frame];
            final GPoint ownerMaskPoint = ownerMaskRectangle.getPoint();
            final ViewPosition</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> viewPosition = ownerLayer.getViewPosition();
            final int viewX = viewPosition.getX();
            final int viewY = viewPosition.getY();
            //this.logUtil.put(new StringMaker().append(customGameLayer.getName()).append("viewX: ").append(viewX).append(" viewY: ").append(viewY).append(" ownerMaskRectangle: ").append(ownerMaskRectangle.toString()).toString(), this, "paint");
            this.basicColorUtil.setBasicColorP(graphics, COLLISION_MASK_COLOR);
            graphics.drawRect(viewX + ownerMaskPoint.getX(), viewY + ownerMaskPoint.getY(), ownerMaskRectangle.getWidth(), ownerMaskRectangle.getHeight());
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION + ownerLayer.getName(), this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

    public String toString(final CollidableCompositeLayer ownerLayer, final CollidableCompositeLayer collisionLayer, final StringMaker stringBuilder) {
        int size = ownerLayer.getGroupInterface().length;
        for (int index = 0; index &lt; size; index++) {
            stringBuilder.append(this.stringUtil.toString(ownerLayer.getGroupInterface()[index]));
        }
        stringBuilder.append(' != ');
        size = collisionLayer.getGroupInterface().length;
        for (int index = 0; index &lt; size; index++) {
            stringBuilder.append(this.stringUtil.toString(collisionLayer.getGroupInterface()[index]));
        }
        return stringBuilder.toString();
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
