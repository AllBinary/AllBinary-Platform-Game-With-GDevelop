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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0SpecialAnimationResources;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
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
class GD0SpecialAnimationImageResources extends SpecialAnimation {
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
    public static function getInstanceOrCreate() : GD0SpecialAnimationImageResources {
        if (GD0SpecialAnimationImageResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationImageResources.instance = new GD0SpecialAnimationImageResources();
        }
        return (cast GD0SpecialAnimationImageResources.instance : GD0SpecialAnimationImageResources);
    }

    public static function getInstance() : GD0SpecialAnimationImageResources {
        return (cast GD0SpecialAnimationImageResources.instance : GD0SpecialAnimationImageResources);
    }

    private final imageCopyUtil : ImageCopyUtil;
    private final imageScaleUtil : ImageScaleUtil;
    private final imageCache : ImageCache;
    private final gdResources : GDResources;
    private final platformAssetManager : PlatformAssetManager;
    private final animationInterfaceFactoryInterfaceFactory : GD0SpecialAnimationResources;
    public var EnemyImageArrayList : BasicArrayList;
    public function getEnemyWidth(createIndex : Int) : Int {
        return jre.lang.JavaNumber.toInt((((cast this.EnemyImageArrayList.get(createIndex) : haxe.ds.Vector&lt;Image&gt;))[0].getWidth()));
    }

    public function getEnemyHeight(createIndex : Int) : Int {
        return jre.lang.JavaNumber.toInt((((cast this.EnemyImageArrayList.get(createIndex) : haxe.ds.Vector&lt;Image&gt;))[0].getHeight()));
    }

    public var Invader1Rectangle : Rectangle;
    private var Invader1ImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function Invader1Width(index : Int) : Int {
        return this.Invader1ImageArray[index].getWidth();
    }

    public function Invader1Height(index : Int) : Int {
        return this.Invader1ImageArray[index].getHeight();
    }

    public final Invader1ResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var Invader2Rectangle : Rectangle;
    private var Invader2ImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function Invader2Width(index : Int) : Int {
        return this.Invader2ImageArray[index].getWidth();
    }

    public function Invader2Height(index : Int) : Int {
        return this.Invader2ImageArray[index].getHeight();
    }

    public final Invader2ResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var Invader3Rectangle : Rectangle;
    private var Invader3ImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function Invader3Width(index : Int) : Int {
        return this.Invader3ImageArray[index].getWidth();
    }

    public function Invader3Height(index : Int) : Int {
        return this.Invader3ImageArray[index].getHeight();
    }

    public final Invader3ResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var ShipRectangle : Rectangle;
    private var ShipImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function ShipWidth(index : Int) : Int {
        return this.ShipImageArray[index].getWidth();
    }

    public function ShipHeight(index : Int) : Int {
        return this.ShipImageArray[index].getHeight();
    }

    public final ShipResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var BackgroundRectangle : Rectangle;
    private var BackgroundImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function BackgroundWidth(index : Int) : Int {
        return this.BackgroundImageArray[index].getWidth();
    }

    public function BackgroundHeight(index : Int) : Int {
        return this.BackgroundImageArray[index].getHeight();
    }

    public final BackgroundResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var BulletRectangle : Rectangle;
    private var BulletImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function BulletWidth(index : Int) : Int {
        return this.BulletImageArray[index].getWidth();
    }

    public function BulletHeight(index : Int) : Int {
        return this.BulletImageArray[index].getHeight();
    }

    public final BulletResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var LeftRectangle : Rectangle;
    private var LeftImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function LeftWidth(index : Int) : Int {
        return this.LeftImageArray[index].getWidth();
    }

    public function LeftHeight(index : Int) : Int {
        return this.LeftImageArray[index].getHeight();
    }

    public final LeftResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var RightRectangle : Rectangle;
    private var RightImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function RightWidth(index : Int) : Int {
        return this.RightImageArray[index].getWidth();
    }

    public function RightHeight(index : Int) : Int {
        return this.RightImageArray[index].getHeight();
    }

    public final RightResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var FireRectangle : Rectangle;
    private var FireImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function FireWidth(index : Int) : Int {
        return this.FireImageArray[index].getWidth();
    }

    public function FireHeight(index : Int) : Int {
        return this.FireImageArray[index].getHeight();
    }

    public final FireResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var ScoreTEXTRectangle : Rectangle;
    public var ScoreNUMRectangle : Rectangle;
    public var UFORectangle : Rectangle;
    private var UFOImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function UFOWidth(index : Int) : Int {
        return this.UFOImageArray[index].getWidth();
    }

    public function UFOHeight(index : Int) : Int {
        return this.UFOImageArray[index].getHeight();
    }

    public final UFOResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var BombRectangle : Rectangle;
    private var BombImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function BombWidth(index : Int) : Int {
        return this.BombImageArray[index].getWidth();
    }

    public function BombHeight(index : Int) : Int {
        return this.BombImageArray[index].getHeight();
    }

    public final BombResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var CountRectangle : Rectangle;
    public var BombTextNUMRectangle : Rectangle;
    public var BaseRectangle : Rectangle;
    private var BaseImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function BaseWidth(index : Int) : Int {
        return this.BaseImageArray[index].getWidth();
    }

    public function BaseHeight(index : Int) : Int {
        return this.BaseImageArray[index].getHeight();
    }

    public final BaseResourceArray : haxe.ds.Vector&lt;String&gt;;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.imageCopyUtil = ImageCopyUtil.getInstance();
        this.imageScaleUtil = ImageScaleUtil.getInstance();
        this.imageCache = ImageCacheFactory.getInstance();
        this.gdResources = GDResources.getInstance();
        this.platformAssetManager = PlatformAssetManager.getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources.getInstance();
        this.EnemyImageArrayList = new BasicArrayListD();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        final pointFactory : PointFactory = PointFactory.getInstance();
        final hashTable : ABHashtable&lt;Any, Any&gt; = this.imageCache.getHashtableP();
        final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = 1.0;
        var size : Int = 0;
        this.Invader1ResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.A18_25_SPACE_SHIPS_05] : Array&lt;String&gt;));
        final Invader1Image0 : Image = this.imageCache.getWithKey(this.Invader1ResourceArray[0]);
        this.Invader1ImageArray = haxe.ds.Vector.fromArrayCopy(([Invader1Image0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, this.Invader1ImageArray);
        this.Invader1Rectangle = new Rectangle(pointFactory.ZERO_ZERO, this.Invader1ImageArray[0].getWidth(), this.Invader1ImageArray[0].getHeight());
        this.Invader2ResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.A18_25_SPACE_SHIPS_29] : Array&lt;String&gt;));
        final Invader2Image0 : Image = this.imageCache.getWithKey(this.Invader2ResourceArray[0]);
        this.Invader2ImageArray = haxe.ds.Vector.fromArrayCopy(([Invader2Image0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, this.Invader2ImageArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.Invader2Rectangle = new Rectangle(pointFactory.ZERO_ZERO, this.Invader2ImageArray[0].getWidth(), this.Invader2ImageArray[0].getHeight());
        this.Invader3ResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.A18_25_SPACE_SHIPS_44] : Array&lt;String&gt;));
        final Invader3Image0 : Image = this.imageCache.getWithKey(this.Invader3ResourceArray[0]);
        this.Invader3ImageArray = haxe.ds.Vector.fromArrayCopy(([Invader3Image0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, this.Invader3ImageArray);
        this.Invader3Rectangle = new Rectangle(pointFactory.ZERO_ZERO, this.Invader3ImageArray[0].getWidth(), this.Invader3ImageArray[0].getHeight());
        this.ShipResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.PLAYER_18_25_SPACE_SHIPS_46] : Array&lt;String&gt;));
        final ShipImage0 : Image = this.imageCache.getWithKey(this.ShipResourceArray[0]);
        this.ShipImageArray = haxe.ds.Vector.fromArrayCopy(([ShipImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, this.ShipImageArray);
        this.ShipRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.ShipImageArray[0].getWidth(), this.ShipImageArray[0].getHeight());
        this.BackgroundResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.BG_2] : Array&lt;String&gt;));
        final BackgroundImage0 : Image = this.imageCache.getWithKey(this.BackgroundResourceArray[0]);
        this.BackgroundImageArray = haxe.ds.Vector.fromArrayCopy(([BackgroundImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray);
        this.BackgroundRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.BackgroundImageArray[0].getWidth(), this.BackgroundImageArray[0].getHeight());
        this.BulletResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.LASER] : Array&lt;String&gt;));
        final BulletImage0 : Image = this.imageCache.getWithKey(this.BulletResourceArray[0]);
        this.BulletImageArray = haxe.ds.Vector.fromArrayCopy(([BulletImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, this.BulletImageArray);
        this.BulletRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.BulletImageArray[0].getWidth(), this.BulletImageArray[0].getHeight());
        this.LeftResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.LEFT] : Array&lt;String&gt;));
        final LeftImage0 : Image = this.imageCache.getWithKey(this.LeftResourceArray[0]);
        this.LeftImageArray = haxe.ds.Vector.fromArrayCopy(([LeftImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, this.LeftImageArray);
        this.LeftRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.LeftImageArray[0].getWidth(), this.LeftImageArray[0].getHeight());
        this.RightResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.RIGHT] : Array&lt;String&gt;));
        final RightImage0 : Image = this.imageCache.getWithKey(this.RightResourceArray[0]);
        this.RightImageArray = haxe.ds.Vector.fromArrayCopy(([RightImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, this.RightImageArray);
        this.RightRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.RightImageArray[0].getWidth(), this.RightImageArray[0].getHeight());
        this.FireResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.FIRE] : Array&lt;String&gt;));
        final FireImage0 : Image = this.imageCache.getWithKey(this.FireResourceArray[0]);
        this.FireImageArray = haxe.ds.Vector.fromArrayCopy(([FireImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, this.FireImageArray);
        this.FireRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.FireImageArray[0].getWidth(), this.FireImageArray[0].getHeight());
        this.ScoreTEXTRectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
        this.ScoreNUMRectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
        this.UFOResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.SPACESTATION_002] : Array&lt;String&gt;));
        final UFOImage0 : Image = this.imageCache.getWithKey(this.UFOResourceArray[0]);
        this.UFOImageArray = haxe.ds.Vector.fromArrayCopy(([UFOImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.UFO_IMAGE_ARRAY_NAME, this.UFOImageArray);
        this.UFORectangle = new Rectangle(pointFactory.ZERO_ZERO, this.UFOImageArray[0].getWidth(), this.UFOImageArray[0].getHeight());
        this.BombResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.BOMB] : Array&lt;String&gt;));
        final BombImage0 : Image = this.imageCache.getWithKey(this.BombResourceArray[0]);
        this.BombImageArray = haxe.ds.Vector.fromArrayCopy(([BombImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, this.BombImageArray);
        this.BombRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.BombImageArray[0].getWidth(), this.BombImageArray[0].getHeight());
        this.CountRectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
        this.BombTextNUMRectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
        this.BaseResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.BASE] : Array&lt;String&gt;));
        final BaseImage0 : Image = this.imageCache.getWithKey(this.BaseResourceArray[0]);
        this.BaseImageArray = haxe.ds.Vector.fromArrayCopy(([BaseImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, this.BaseImageArray);
        this.BaseRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.BaseImageArray[0].getWidth(), this.BaseImageArray[0].getHeight());
        this.EnemyImageArrayList.add(this.Invader1ImageArray);
        this.EnemyImageArrayList.add(this.Invader2ImageArray);
        this.EnemyImageArrayList.add(this.Invader3ImageArray);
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

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1SpecialAnimationResources;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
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
class GD1SpecialAnimationImageResources extends SpecialAnimation {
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
    public static function getInstanceOrCreate() : GD1SpecialAnimationImageResources {
        if (GD1SpecialAnimationImageResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationImageResources.instance = new GD1SpecialAnimationImageResources();
        }
        return (cast GD1SpecialAnimationImageResources.instance : GD1SpecialAnimationImageResources);
    }

    public static function getInstance() : GD1SpecialAnimationImageResources {
        return (cast GD1SpecialAnimationImageResources.instance : GD1SpecialAnimationImageResources);
    }

    private final imageCopyUtil : ImageCopyUtil;
    private final imageScaleUtil : ImageScaleUtil;
    private final imageCache : ImageCache;
    private final gdResources : GDResources;
    private final platformAssetManager : PlatformAssetManager;
    private final animationInterfaceFactoryInterfaceFactory : GD1SpecialAnimationResources;
    public var BackgroundRectangle : Rectangle;
    private var BackgroundImageArray : haxe.ds.Vector&lt;Image&gt;;
    public function BackgroundWidth(index : Int) : Int {
        return this.BackgroundImageArray[index].getWidth();
    }

    public function BackgroundHeight(index : Int) : Int {
        return this.BackgroundImageArray[index].getHeight();
    }

    public final BackgroundResourceArray : haxe.ds.Vector&lt;String&gt;;
    public var TitleRectangle : Rectangle;
    public var Instruction1Rectangle : Rectangle;
    public var Instruction2Rectangle : Rectangle;
    public var Instruction1bRectangle : Rectangle;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.imageCopyUtil = ImageCopyUtil.getInstance();
        this.imageScaleUtil = ImageScaleUtil.getInstance();
        this.imageCache = ImageCacheFactory.getInstance();
        this.gdResources = GDResources.getInstance();
        this.platformAssetManager = PlatformAssetManager.getInstance();
        this.animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources.getInstance();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        final pointFactory : PointFactory = PointFactory.getInstance();
        final hashTable : ABHashtable&lt;Any, Any&gt; = this.imageCache.getHashtableP();
        final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        var size : Int = 0;
        this.BackgroundResourceArray = haxe.ds.Vector.fromArrayCopy(([this.gdResources.BG_2] : Array&lt;String&gt;));
        final BackgroundImage0 : Image = this.imageCache.getWithKey(this.BackgroundResourceArray[0]);
        this.BackgroundImageArray = haxe.ds.Vector.fromArrayCopy(([BackgroundImage0] : Array&lt;Image&gt;));
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray);
        this.BackgroundRectangle = new Rectangle(pointFactory.ZERO_ZERO, this.BackgroundImageArray[0].getWidth(), this.BackgroundImageArray[0].getHeight());
        this.TitleRectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
        this.Instruction1Rectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
        this.Instruction2Rectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
        this.Instruction1bRectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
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
