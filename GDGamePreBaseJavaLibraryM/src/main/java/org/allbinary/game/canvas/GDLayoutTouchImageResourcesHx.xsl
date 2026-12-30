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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.image.opengles.OpenGLImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.PlatformAssetManager;
import org.allbinary.media.image.ImageCopyUtil;
import org.allbinary.media.image.ImageScaleUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.logic.NullUtil;

//Layout name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0SpecialAnimationTouchImageResources extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    // throws Exception
    public static function getInstanceOrCreate() : GD0SpecialAnimationTouchImageResources {
        if (GD0SpecialAnimationTouchImageResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationTouchImageResources.instance = new GD0SpecialAnimationTouchImageResources();
        }
        return (cast GD0SpecialAnimationTouchImageResources.instance : GD0SpecialAnimationTouchImageResources);
    }

    public static function getInstance() : GD0SpecialAnimationTouchImageResources {
        return (cast GD0SpecialAnimationTouchImageResources.instance : GD0SpecialAnimationTouchImageResources);
    }

    private final imageCopyUtil : ImageCopyUtil;
    private final imageScaleUtil : ImageScaleUtil;
    private final imageCache : ImageCache;
    private final gdResources : GDResources;
    private final animationInterfaceFactoryInterfaceFactory : GD0SpecialAnimationResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.imageCopyUtil = ImageCopyUtil.getInstance();
        this.imageScaleUtil = ImageScaleUtil.getInstance();
        this.imageCache = ImageCacheFactory.getInstance();
        this.gdResources = GDResources.getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources.getInstance();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        final pointFactory : PointFactory = PointFactory.getInstance();
        final hashTable : ABHashtable&lt;Any, Any&gt; = this.imageCache.getHashtableP();
        final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = 1.0;
        var size : Int = 0;
    }

    public function validateSprites(name : String, resourceArray : haxe.ds.Vector&lt;String&gt;, imageArray : haxe.ds.Vector&lt;Image&gt;) : Void {
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        final size : Int = imageArray.length;
        var image : Image = null;
        for (index in 0...size) {
            image = imageArray[index];
            if (image.getWidth() &gt; image.getHeight() &amp;&amp; image.getWidth() % image.getHeight() != 0) {
                this.logUtil.put(Std.string(new StringMaker().appendint(index).append(name).appendint(jre.lang.JavaNumber.toInt(image.getWidth())).append(commonSeps.COLON).appendint(jre.lang.JavaNumber.toInt(image.getHeight()))), this, this.commonStrings.PROCESS, new jre.lang.JavaException());
            }
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.image.opengles.OpenGLImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.PlatformAssetManager;
import org.allbinary.media.image.ImageCopyUtil;
import org.allbinary.media.image.ImageScaleUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.logic.NullUtil;

//Layout name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1SpecialAnimationTouchImageResources extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    // throws Exception
    public static function getInstanceOrCreate() : GD1SpecialAnimationTouchImageResources {
        if (GD1SpecialAnimationTouchImageResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationTouchImageResources.instance = new GD1SpecialAnimationTouchImageResources();
        }
        return (cast GD1SpecialAnimationTouchImageResources.instance : GD1SpecialAnimationTouchImageResources);
    }

    public static function getInstance() : GD1SpecialAnimationTouchImageResources {
        return (cast GD1SpecialAnimationTouchImageResources.instance : GD1SpecialAnimationTouchImageResources);
    }

    private final imageCopyUtil : ImageCopyUtil;
    private final imageScaleUtil : ImageScaleUtil;
    private final imageCache : ImageCache;
    private final gdResources : GDResources;
    private final animationInterfaceFactoryInterfaceFactory : GD1SpecialAnimationResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.imageCopyUtil = ImageCopyUtil.getInstance();
        this.imageScaleUtil = ImageScaleUtil.getInstance();
        this.imageCache = ImageCacheFactory.getInstance();
        this.gdResources = GDResources.getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources.getInstance();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        final pointFactory : PointFactory = PointFactory.getInstance();
        final hashTable : ABHashtable&lt;Any, Any&gt; = this.imageCache.getHashtableP();
        final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        var size : Int = 0;
    }

    public function validateSprites(name : String, resourceArray : haxe.ds.Vector&lt;String&gt;, imageArray : haxe.ds.Vector&lt;Image&gt;) : Void {
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        final size : Int = imageArray.length;
        var image : Image = null;
        for (index in 0...size) {
            image = imageArray[index];
            if (image.getWidth() &gt; image.getHeight() &amp;&amp; image.getWidth() % image.getHeight() != 0) {
                this.logUtil.put(Std.string(new StringMaker().appendint(index).append(name).appendint(jre.lang.JavaNumber.toInt(image.getWidth())).append(commonSeps.COLON).appendint(jre.lang.JavaNumber.toInt(image.getHeight()))), this, this.commonStrings.PROCESS, new jre.lang.JavaException());
            }
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
