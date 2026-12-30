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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory;
import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
import org.allbinary.game.canvas.GDGlobalSpecialAnimationResources;
import org.allbinary.game.resource.ResourceLoadingLevelFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    private final pointFactory : PointFactory;
    private final specialAnimationResources : GDGlobalSpecialAnimationResources;
    public final scale : Float;
    public function new() {
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
        this.pointFactory = PointFactory.getInstance();
        this.specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance();
        this.scale = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        this.sequenceArray = haxe.ds.Vector.fromArrayCopy(([-1] : Array&lt;Int&gt;));
    }

    // throws Exception
    public override function init(level : Int) : Void {
        this.init_ImageCache_int(ImageCacheFactory.getInstance(), level);
    }

    // throws Exception
    public function init_ImageCache_int(imageCache : ImageCache, level : Int) : Void {
        if (this.isInitialized()) {
            return;
        }
        try {
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    public final NaN : Int = 0;
    @:jshort private final angleIncrement : Int = 1;
    private final sequenceArray : haxe.ds.Vector&lt;Int&gt;;
    public override function isLoadingLevel(level : Int) : Bool {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }

    public override function isFeature() : Bool {
        var features : Features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    private function addRectangles() : Void {
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
