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
<xsl:variable name="symbolBOMB_MAX" select="(//variables)[18]/name"/>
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
<xsl:variable name="symbolInvaderTimer" select="translate((//parameters)[238], '&quot;', '')"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:variable name="symbolUFOTime" select="(//variables)[15]/name"/>
<xsl:variable name="symbolbombFrequency" select="(//variables)[19]/name"/>
<xsl:variable name="symboldefaultDenominator" select="(//variables)[3]/name"/>
<xsl:variable name="symboldelayNominator" select="(//variables)[10]/name"/>
<xsl:variable name="symbolenemyDirection" select="(//variables)[8]/name"/>
<xsl:variable name="symbolenemyRow" select="(//variables)[11]/name"/>
<xsl:variable name="symbolrandomValue" select="(//variables)[17]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//game
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDUtil;

//LayoutGlobals name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationGlobals extends GDSceneGlobals {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationGlobals getInstanceOrCreate() {
        if (GD0SpecialAnimationGlobals.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationGlobals.instance = new GD0SpecialAnimationGlobals();
        }
        return ((GD0SpecialAnimationGlobals) GD0SpecialAnimationGlobals.instance);
    }

    public static GD0SpecialAnimationGlobals getInstance() {
        return ((GD0SpecialAnimationGlobals) GD0SpecialAnimationGlobals.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final GroupFactory groupFactory = GroupFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GDNodeUtil gdNodeUtil = GDNodeUtil.getInstance();

    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    //private final GDGameLayerStrings gameLayerStrings = GDGameLayerStrings.getInstance();
    public final String PROCESS_RELEASE = 'processReleased';

    //This layout should not be the highscore layout
    public boolean highscoreSubmissionComplete = false;

    //variablesStructures - END
    public GDNode Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>sGDNode = this.gdNodeUtil.@NULL_GDNODE;

    public GDNode Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>sGDNode = this.gdNodeUtil.@NULL_GDNODE;

    //objectsWithOnceCondition=
    public final Graphics graphics = new Graphics();

    //objectsGroups - START
    public final String ENEMY_OBJECT_GROUPS_NAME = '</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>';

    public final Group </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.ENEMY_OBJECT_GROUPS_NAME);

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerRemoveListOfList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>CacheGDGameLayerListOfList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDConditionWithGroupActionsList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>RectangleList = new BasicArrayListD();

    public final String INVADER = 'Invader';

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>RectangleList = new BasicArrayListD();

    public final String SHIP = '</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>';

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList UFOGDObjectList = new BasicArrayListD();
    public final BasicArrayList UFOGDGameLayerList = new BasicArrayListD();

    public final BasicArrayList UFORemoveList = new BasicArrayListD();

    public final BasicArrayList UFORectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RectangleList = new BasicArrayListD();

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //behaviorsAsString=DestroyOutsideBehavior::DestroyOutside,DestroyOutsideBehavior::DestroyOutside,
    public final GDBehavior destroyOutsideBehavior = new DestroyOutsideBehavior();

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Behavior name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside extraBorder=0
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Behavior name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside extraBorder=0
    public final BasicArrayList UFOCacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMCacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Sprite - create properties
    public final String INVADER1_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>';

    //Sprite - create properties
    public final String INVADER2_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>';

    //Sprite - create properties
    public final String INVADER3_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>';

    //Sprite - create properties
    public final String SHIP_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>';

    //Sprite - create properties
    public final String BACKGROUND_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>';

    //Sprite - create properties
    public final String BULLET_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>';

    //Sprite - create properties
    public final String LEFT_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>';

    //Sprite - create properties
    public final String RIGHT_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>';

    //Sprite - create properties
    public final String FIRE_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>';

    //TextObject::Text - create properties
    public final String SCORETEXT_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>';

    //TextObject::Text - create properties
    public final String SCORENUM_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>';

    //Sprite - create properties
    public final String UFO_OBJECT_NAME = 'UFO';

    //Sprite - create properties
    public final String BOMB_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>';

    //TextObject::Text - create properties
    public final String COUNT_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>';

    //TextObject::Text - create properties
    public final String BOMBTEXTNUM_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM';

    //Sprite - create properties
    public final String BASE_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>';

    //objects - all - //objectsClassProperty2 - END
    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    //uniqueValues - Layout - START 
    public final String SPRITE = this.gameGlobals.@SPRITE;

    public final String TEXTOBJECT__TEXT = this.gameGlobals.@TEXTOBJECT__TEXT;

    //globals - //variables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> - value=0
    public int </xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
    public int enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> - value=0
    public int </xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> - value=0
    public int </xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
    public int invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
    public int invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
    public int invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> - value=0
    public long </xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
    public int bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> - value=0
    public int </xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> - value=0
    public int </xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 0;

    //globals - //variables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text> - value=0
    public int </xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text> = 0;

    //resetVariables
    public void reset() {
        //resetVariables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> - value=0
        this.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
        this.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> - value=0
        this.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> - value=0
        this.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
        this.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
        this.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
        this.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> - value=0
        this.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> - value=0
        this.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> - value=0
        this.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> - value=0
        this.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 0;
        //resetVariables - //variable - //number - name=</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text> - value=0
        this.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text> = 0;
    }

    //Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,
    public TimeDelayHelper </xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>TimeDelayHelper = new TimeDelayHelper(((int) (1000 * this.gdUtil.Variable(this.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>))));

    //public EventListenerInterface eventListenerInterface_19564 = ;
    public GDNode mouseButtonGDNode_19564 = this.gdNodeUtil.@NULL_GDNODE;

    //Condition nodeId=N86263 - 20727 type=Timer parameters=,15,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,
    public TimeDelayHelper </xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>rTimeDelayHelper = new TimeDelayHelper(((int) (1000 * 15)));

    //eventsClassProperty - //externalLayouts - END
    public GDMotionGestureEventListener eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;

    public GDNode lastPointGDNode = this.gdNodeUtil.@NULL_GDNODE;

    public int inUseMotionEventListIndex = 0;

    public int processingMotionEventListIndex = 0;

    public BasicArrayList[] motionEventListOfList = new BasicArrayList[] {new BasicArrayListD(), new BasicArrayListD()};

    public int inUseScrollingMotionEventListIndex = 0;

    public int processingScrollingMotionEventListIndex = 0;

    public BasicArrayList[] scrollingMotionEventListOfList = new BasicArrayList[] {new BasicArrayListD(), new BasicArrayListD()};

    //public GDNode currentButtonGDNodePressed = null;
    @groovy.transform.PackageScope MotionGestureInput lastMotionGestureInput = this.touchMotionGestureFactory.@NO_MOTION;

    @groovy.transform.PackageScope MotionGestureInput lastScrollingMotionGestureInput = this.touchMotionGestureFactory.@NO_MOTION;

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GroupInterface;

    //Object name = UFO as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group UFOGroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GroupInterface;

    //objects - all - //layerManagerEventListenerList - START
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList UFOGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //objects - all - //layerManagerEventListenerList - END
    private final LayerManagerEventListener layerManagerEventListener;

    private GD0SpecialAnimationGlobals() {
        //final int scale = scale2;
        final float scale = GD0LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = 1.0f;
        //Object name = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.INVADER1_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.INVADER2_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.INVADER3_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.SHIP_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.BACKGROUND_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.BULLET_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.LEFT_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.RIGHT_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.FIRE_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.SCORETEXT_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.SCORENUM_OBJECT_NAME);
        //Object name = UFO as Sprite - //With tags  - //With variables  - //With effects 
        this.@UFOGroupInterface = this.groupFactory.getNextGroupByName(this.UFO_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.BOMB_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.COUNT_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGroupInterface = this.groupFactory.getNextGroupByName(this.BOMBTEXTNUM_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.BASE_OBJECT_NAME);
        //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.add(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>RemoveList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>CacheGDGameLayerList);
        //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.add(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>RemoveList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>CacheGDGameLayerList);
        //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.add(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>RemoveList);
        this.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>CacheGDGameLayerList);
        //eventsClassPropertyArrayActions - END
        final LayerManagerEventHandler layerManagerEventHandler = LayerManagerEventHandler.getInstance();
        //local class LayoutSceneLayerManagerEventListener is a member class
        ;
        this.@layerManagerEventListener = new LayoutSceneLayerManagerEventListener(this);
        layerManagerEventHandler.addListener(this.layerManagerEventListener);
    }

    public void layerManagerEventListenerRemove(final AllBinaryLayer layerInterface) {
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.UFOGDGameLayerDestroyedList.contains(layerInterface)) {
            this.UFOGDGameLayerDestroyedList.remove(layerInterface);
            if (!this.UFOCacheGDGameLayerList.contains(layerInterface)) {
                this.UFOCacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
    }


    class LayoutSceneLayerManagerEventListener extends LayerManagerEventListener {
        private final GD0SpecialAnimationGlobals gdGameGlobals;

        public LayoutSceneLayerManagerEventListener(final GD0SpecialAnimationGlobals gdGameGlobals) {
            this.@gdGameGlobals = gdGameGlobals;
        }

        @Override
        public void onDeleteLayerManagerEvent(final LayerManagerEvent layerManagerEvent) throws Exception {
            final AllBinaryLayer layerInterface = layerManagerEvent.getLayerInterface();
            this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface);
        }

    }
}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//game
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDUtil;

//LayoutGlobals name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationGlobals extends GDSceneGlobals {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationGlobals getInstanceOrCreate() {
        if (GD1SpecialAnimationGlobals.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationGlobals.instance = new GD1SpecialAnimationGlobals();
        }
        return ((GD1SpecialAnimationGlobals) GD1SpecialAnimationGlobals.instance);
    }

    public static GD1SpecialAnimationGlobals getInstance() {
        return ((GD1SpecialAnimationGlobals) GD1SpecialAnimationGlobals.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final GroupFactory groupFactory = GroupFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GDNodeUtil gdNodeUtil = GDNodeUtil.getInstance();

    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    //private final GDGameLayerStrings gameLayerStrings = GDGameLayerStrings.getInstance();
    public final String PROCESS_RELEASE = 'processReleased';

    //This layout should not be the highscore layout
    public boolean highscoreSubmissionComplete = false;

    //objectsWithOnceCondition=
    public final Graphics graphics = new Graphics();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RectangleList = new BasicArrayListD();

    //public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDObjectList = new BasicArrayListD();
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRemoveList = new BasicArrayListD();

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangleList = new BasicArrayListD();

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Layout specific objects
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //TileMap::TileMap:content 
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bCacheGDGameLayerList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //Sprite - create properties
    public final String BACKGROUND_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>';

    //TextObject::Text - create properties
    public final String TITLE_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>';

    //TextObject::Text - create properties
    public final String INSTRUCTION1_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>';

    //TextObject::Text - create properties
    public final String INSTRUCTION2_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>';

    //TextObject::Text - create properties
    public final String INSTRUCTION1B_OBJECT_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b';

    //objects - all - //objectsClassProperty2 - END
    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    //uniqueValues - Layout - START 
    public final String SPRITE = this.gameGlobals.@SPRITE;

    public final String TEXTOBJECT__TEXT = this.gameGlobals.@TEXTOBJECT__TEXT;

    //resetVariables
    public void reset() {
    }

    //public EventListenerInterface eventListenerInterface_22392 = ;
    public GDNode mouseButtonGDNode_22392 = this.gdNodeUtil.@NULL_GDNODE;

    //eventsClassProperty - //externalLayouts - END
    public GDMotionGestureEventListener eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;

    public GDNode lastPointGDNode = this.gdNodeUtil.@NULL_GDNODE;

    public int inUseMotionEventListIndex = 0;

    public int processingMotionEventListIndex = 0;

    public BasicArrayList[] motionEventListOfList = new BasicArrayList[] {new BasicArrayListD(), new BasicArrayListD()};

    public int inUseScrollingMotionEventListIndex = 0;

    public int processingScrollingMotionEventListIndex = 0;

    public BasicArrayList[] scrollingMotionEventListOfList = new BasicArrayList[] {new BasicArrayListD(), new BasicArrayListD()};

    //public GDNode currentButtonGDNodePressed = null;
    @groovy.transform.PackageScope MotionGestureInput lastMotionGestureInput = this.touchMotionGestureFactory.@NO_MOTION;

    @groovy.transform.PackageScope MotionGestureInput lastScrollingMotionGestureInput = this.touchMotionGestureFactory.@NO_MOTION;

    //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GroupInterface;

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
    @groovy.transform.PackageScope final Group </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGroupInterface;

    //objects - all - //layerManagerEventListenerList - START
    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    public final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.@NULL_OBJECT_ARRAY);

    //objects - all - //layerManagerEventListenerList - END
    private final LayerManagerEventListener layerManagerEventListener;

    private GD1SpecialAnimationGlobals() {
        //final int scale = scale2;
        final float scale = GD1LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
        //Object name = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.BACKGROUND_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.TITLE_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.INSTRUCTION1_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.INSTRUCTION2_OBJECT_NAME);
        //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
        this.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGroupInterface = this.groupFactory.getNextGroupByName(this.INSTRUCTION1B_OBJECT_NAME);
        //eventsClassPropertyArrayActions - END
        final LayerManagerEventHandler layerManagerEventHandler = LayerManagerEventHandler.getInstance();
        //local class LayoutSceneLayerManagerEventListener is a member class
        ;
        this.@layerManagerEventListener = new LayoutSceneLayerManagerEventListener(this);
        layerManagerEventHandler.addListener(this.layerManagerEventListener);
    }

    public void layerManagerEventListenerRemove(final AllBinaryLayer layerInterface) {
        //Sprite - Add to cache
        if (this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList.add(layerInterface);
            } else {
            }
        }
    }


    class LayoutSceneLayerManagerEventListener extends LayerManagerEventListener {
        private final GD1SpecialAnimationGlobals gdGameGlobals;

        public LayoutSceneLayerManagerEventListener(final GD1SpecialAnimationGlobals gdGameGlobals) {
            this.@gdGameGlobals = gdGameGlobals;
        }

        @Override
        public void onDeleteLayerManagerEvent(final LayerManagerEvent layerManagerEvent) throws Exception {
            final AllBinaryLayer layerInterface = layerManagerEvent.getLayerInterface();
            this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface);
        }

    }
}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
