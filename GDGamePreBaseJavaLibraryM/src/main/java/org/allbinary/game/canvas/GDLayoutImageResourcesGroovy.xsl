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
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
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

//Layout name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationImageResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationImageResources getInstanceOrCreate() throws Exception {
        if (GD0SpecialAnimationImageResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationImageResources.instance = new GD0SpecialAnimationImageResources();
        }
        return ((GD0SpecialAnimationImageResources) GD0SpecialAnimationImageResources.instance);
    }

    public static GD0SpecialAnimationImageResources getInstance() {
        return ((GD0SpecialAnimationImageResources) GD0SpecialAnimationImageResources.instance);
    }

    private final ImageCopyUtil imageCopyUtil = ImageCopyUtil.getInstance();

    private final ImageScaleUtil imageScaleUtil = ImageScaleUtil.getInstance();

    private final ImageCache imageCache = ImageCacheFactory.getInstance();

    private final GDResources gdResources = GDResources.getInstance();

    private final PlatformAssetManager platformAssetManager = PlatformAssetManager.getInstance();

    private final GD0SpecialAnimationResources animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources.getInstance();

    //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
    public BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>ImageArrayList = new BasicArrayListD();

    public int get</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Width(final int createIndex) {
        return ((int) ((((Image[]) this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>ImageArrayList.get(createIndex)))[0].getWidth()));
    }

    public int get</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Height(final int createIndex) {
        return ((int) ((((Image[]) this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>ImageArrayList.get(createIndex)))[0].getHeight()));
    }

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ResourceArray;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Rectangle;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Rectangle;

    //Animation Total: 1
    public Rectangle UFORectangle;

    private Image[] UFOImageArray;

    public int UFOWidth(int index) {
        return this.UFOImageArray[index].getWidth();
    }

    public int UFOHeight(int index) {
        return this.UFOImageArray[index].getHeight();
    }

    public final String[] UFOResourceArray;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ResourceArray;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Rectangle;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangle;

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceArray;

    //objects - all - touch - END
    public GD0SpecialAnimationImageResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.CONSTRUCTOR, this, this.@commonStrings.CONSTRUCTOR);
        final PointFactory pointFactory = PointFactory.getInstance();
        final ABHashtable&lt;Object, Object&gt; hashTable = this.imageCache.getHashtableP();
        //final int scale = scale2;
        final float scale = GD0LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = 1.0f;
        //objects - image - cache - START
        int size;
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ResourceArray = new String[] {this.gdResources.@A18_25_SPACE_SHIPS_05};
        final Image </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@INVADER1_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ResourceArray = new String[] {this.gdResources.@A18_25_SPACE_SHIPS_29};
        final Image </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@INVADER2_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ResourceArray = new String[] {this.gdResources.@A18_25_SPACE_SHIPS_44};
        final Image </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@INVADER3_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ResourceArray = new String[] {this.gdResources.@PLAYER_18_25_SPACE_SHIPS_46};
        final Image </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@SHIP_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray = new String[] {this.gdResources.@BG_2};
        final Image </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@BACKGROUND_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ResourceArray = new String[] {this.gdResources.@LASER};
        final Image </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@BULLET_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ResourceArray = new String[] {this.gdResources.@LEFT};
        final Image </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@LEFT_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ResourceArray = new String[] {this.gdResources.@RIGHT};
        final Image </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@RIGHT_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>ImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ResourceArray = new String[] {this.gdResources.@FIRE};
        final Image </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@FIRE_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>ImageArray[0].getHeight());
        //Object name = </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
        //Object name = </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
        //Animation Total: 1
        this.@UFOResourceArray = new String[] {this.gdResources.@SPACESTATION_002};
        final Image UFOImage0 = this.imageCache.getWithKey(this.UFOResourceArray[0]);
        //                    }
        this.@UFOImageArray = new Image[] {UFOImage0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.UFO_IMAGE_ARRAY_NAME, UFOResourceArray, UFOImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@UFO_IMAGE_ARRAY_NAME, this.UFOImageArray);
        this.@UFORectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.UFOImageArray[0].getWidth(), this.UFOImageArray[0].getHeight());
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ResourceArray = new String[] {this.gdResources.@BOMB};
        final Image </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@BOMB_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>ImageArray[0].getHeight());
        //Object name = </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
        //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceArray = new String[] {this.gdResources.@BASE};
        final Image </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@BASE_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ImageArray[0].getHeight());
        //layout - objectsGroups - LayoutImageResources - START
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>ImageArrayList.add(this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>ImageArray);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>ImageArrayList.add(this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>ImageArray);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>ImageArrayList.add(this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>ImageArray);
    }

    public void validateSprites(final String name, final String[] resourceArray, final Image[] imageArray) {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final int size = imageArray.length;
        Image image;
        for (int index = 0; index &lt; size; index++) {
            image = imageArray[index];
            if (image.getWidth() &gt; image.getHeight() &amp;&amp; image.getWidth() % image.getHeight() != 0) {
                this.@logUtil.put(new StringMaker().appendint(index).append(name).appendint(image.getWidth()).append(commonSeps.@COLON).appendint(image.getHeight()).toString(), this, this.@commonStrings.PROCESS, new Exception());
            }
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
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

//Layout name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationImageResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationImageResources getInstanceOrCreate() throws Exception {
        if (GD1SpecialAnimationImageResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationImageResources.instance = new GD1SpecialAnimationImageResources();
        }
        return ((GD1SpecialAnimationImageResources) GD1SpecialAnimationImageResources.instance);
    }

    public static GD1SpecialAnimationImageResources getInstance() {
        return ((GD1SpecialAnimationImageResources) GD1SpecialAnimationImageResources.instance);
    }

    private final ImageCopyUtil imageCopyUtil = ImageCopyUtil.getInstance();

    private final ImageScaleUtil imageScaleUtil = ImageScaleUtil.getInstance();

    private final ImageCache imageCache = ImageCacheFactory.getInstance();

    private final GDResources gdResources = GDResources.getInstance();

    private final PlatformAssetManager platformAssetManager = PlatformAssetManager.getInstance();

    private final GD1SpecialAnimationResources animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources.getInstance();

    //Animation Total: 1
    public Rectangle </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Rectangle;

    private Image[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray;

    public int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Width(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[index].getWidth();
    }

    public int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Height(int index) {
        return this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[index].getHeight();
    }

    public final String[] </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Rectangle;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Rectangle;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Rectangle;

    //Animation Total: 0
    public Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangle;

    //objects - all - touch - END
    public GD1SpecialAnimationImageResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.CONSTRUCTOR, this, this.@commonStrings.CONSTRUCTOR);
        final PointFactory pointFactory = PointFactory.getInstance();
        final ABHashtable&lt;Object, Object&gt; hashTable = this.imageCache.getHashtableP();
        //final int scale = scale2;
        final float scale = GD1LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
        //objects - image - cache - START
        int size;
        //Animation Total: 1
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray = new String[] {this.gdResources.@BG_2};
        final Image </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Image0 = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray[0]);
        //                    }
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray = new Image[] {</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Image0};
        //this.validateSprites(animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray);
        hashTable.put(this.animationInterfaceFactoryInterfaceFactory.@BACKGROUND_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray);
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getWidth(), this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>ImageArray[0].getHeight());
        //Object name = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
        //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
        //Object name = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Rectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
        //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangle = new Rectangle(pointFactory.@ZERO_ZERO, 0, 0);
    }

    public void validateSprites(final String name, final String[] resourceArray, final Image[] imageArray) {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final int size = imageArray.length;
        Image image;
        for (int index = 0; index &lt; size; index++) {
            image = imageArray[index];
            if (image.getWidth() &gt; image.getHeight() &amp;&amp; image.getWidth() % image.getHeight() != 0) {
                this.@logUtil.put(new StringMaker().appendint(index).append(name).appendint(image.getWidth()).append(commonSeps.@COLON).appendint(image.getHeight()).toString(), this, this.@commonStrings.PROCESS, new Exception());
            }
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
