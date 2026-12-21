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
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="node19564" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="node22392" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12092"/>
<xsl:call-template name="part24176"/>
<xsl:call-template name="part36277"/>
<xsl:call-template name="part48657"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part54271"/>
<xsl:call-template name="part66348"/>
<xsl:call-template name="part78420"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        

class Graphics;






class GDExtensionGDNodes;

class Group;
class GroupFactory;


class DestroyOutsideBehavior;
class GDBehavior;





class GDNode;

class GDNodeUtil;



class PointFactory;

class GameTickDisplayInfoSingleton;
class MotionGestureInput;

class GDMotionGestureEventListener;
class AllBinaryLayer;
class LayerManagerEvent;
class LayerManagerEventHandler;
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;
class TouchMotionGestureFactory;
class StringUtil;
class CommonStrings;


class LogUtil;


class TimeDelayHelper;
class NullUtil;
class ArrayUtil;
class BasicArrayList;
class BasicArrayListD;
class SmallIntegerSingletonFactory;

class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDSceneGlobals.h"
#if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyGDGameLayerListOfList.h") &amp;&amp; __has_include("EnemyGDGameLayerListOfList.h")
#include "EnemyGDGameLayerListOfList.h"
#else
class EnemyGDGameLayerListOfList;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyGDGameLayerRemoveListOfList.h") &amp;&amp; __has_include("EnemyGDGameLayerRemoveListOfList.h")
#include "EnemyGDGameLayerRemoveListOfList.h"
#else
class EnemyGDGameLayerRemoveListOfList;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyCacheGDGameLayerListOfList.h") &amp;&amp; __has_include("EnemyCacheGDGameLayerListOfList.h")
#include "EnemyCacheGDGameLayerListOfList.h"
#else
class EnemyCacheGDGameLayerListOfList;
#endif
#if !__has_include("org/allbinary/game/canvas/Object.h") &amp;&amp; __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutGlobals name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationGlobals: public GDSceneGlobals {

    private: static Object* instance;

    public: static GD0SpecialAnimationGlobals* getInstanceOrCreate();

    public: static GD0SpecialAnimationGlobals* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GroupFactory* groupFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: PointFactory* pointFactory;

    private: GDNodeUtil* gdNodeUtil;

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    public: const std::string PROCESS_RELEASE = "processReleased";

    public: bool highscoreSubmissionComplete = false;

    public: GDNode* LandscapeBasesGDNode;

    public: GDNode* PortraitBasesGDNode;

    public: Graphics* graphics;

    public: const std::string ENEMY_OBJECT_GROUPS_NAME = "Enemy";

    public: Group* EnemyGroupInterface;

    public: BasicArrayList* EnemyGDGameLayerListOfList;

    public: BasicArrayList* EnemyGDGameLayerRemoveListOfList;

    public: BasicArrayList* EnemyCacheGDGameLayerListOfList;

    public: BasicArrayList* EnemyGDConditionWithGroupActionsList;

    public: BasicArrayList* Invader1GDGameLayerList;

    public: BasicArrayList* Invader1RemoveList;

    public: BasicArrayList* Invader1RectangleList;

    public: const std::string INVADER = "Invader";

    public: BasicArrayList* Invader2GDGameLayerList;

    public: BasicArrayList* Invader2RemoveList;

    public: BasicArrayList* Invader2RectangleList;

    public: BasicArrayList* Invader3GDGameLayerList;

    public: BasicArrayList* Invader3RemoveList;

    public: BasicArrayList* Invader3RectangleList;

    public: BasicArrayList* ShipGDGameLayerList;

    public: BasicArrayList* ShipRemoveList;

    public: BasicArrayList* ShipRectangleList;

    public: const std::string SHIP = "Ship";

    public: BasicArrayList* BackgroundGDGameLayerList;

    public: BasicArrayList* BackgroundRemoveList;

    public: BasicArrayList* BackgroundRectangleList;

    public: BasicArrayList* BulletGDGameLayerList;

    public: BasicArrayList* BulletRemoveList;

    public: BasicArrayList* BulletRectangleList;

    public: BasicArrayList* LeftGDGameLayerList;

    public: BasicArrayList* LeftRemoveList;

    public: BasicArrayList* LeftRectangleList;

    public: BasicArrayList* RightGDGameLayerList;

    public: BasicArrayList* RightRemoveList;

    public: BasicArrayList* RightRectangleList;

    public: BasicArrayList* FireGDGameLayerList;

    public: BasicArrayList* FireRemoveList;

    public: BasicArrayList* FireRectangleList;

    public: BasicArrayList* ScoreTEXTGDGameLayerList;

    public: BasicArrayList* ScoreTEXTRemoveList;

    public: BasicArrayList* ScoreTEXTRectangleList;

    public: BasicArrayList* ScoreNUMGDGameLayerList;

    public: BasicArrayList* ScoreNUMRemoveList;

    public: BasicArrayList* ScoreNUMRectangleList;

    public: BasicArrayList* UFOGDGameLayerList;

    public: BasicArrayList* UFORemoveList;

    public: BasicArrayList* UFORectangleList;

    public: BasicArrayList* BombGDGameLayerList;

    public: BasicArrayList* BombRemoveList;

    public: BasicArrayList* BombRectangleList;

    public: BasicArrayList* CountGDGameLayerList;

    public: BasicArrayList* CountRemoveList;

    public: BasicArrayList* CountRectangleList;

    public: BasicArrayList* BombTextNUMGDGameLayerList;

    public: BasicArrayList* BombTextNUMRemoveList;

    public: BasicArrayList* BombTextNUMRectangleList;

    public: BasicArrayList* BaseGDGameLayerList;

    public: BasicArrayList* BaseRemoveList;

    public: BasicArrayList* BaseRectangleList;

    public: BasicArrayList* ShipGDInstanceGDGameLayerList;

    public: BasicArrayList* BackgroundGDInstanceGDGameLayerList;

    public: BasicArrayList* LeftGDInstanceGDGameLayerList;

    public: BasicArrayList* RightGDInstanceGDGameLayerList;

    public: BasicArrayList* FireGDInstanceGDGameLayerList;

    public: BasicArrayList* ScoreTEXTGDInstanceGDGameLayerList;

    public: BasicArrayList* ScoreNUMGDInstanceGDGameLayerList;

    public: BasicArrayList* CountGDInstanceGDGameLayerList;

    public: BasicArrayList* BombTextNUMGDInstanceGDGameLayerList;

    public: BasicArrayList* BaseGDInstanceGDGameLayerList;

    public: GDBehavior* destroyOutsideBehavior;

    public: BasicArrayList* Invader1CacheGDGameLayerList;

    public: BasicArrayList* Invader2CacheGDGameLayerList;

    public: BasicArrayList* Invader3CacheGDGameLayerList;

    public: BasicArrayList* ShipCacheGDGameLayerList;

    public: BasicArrayList* BackgroundCacheGDGameLayerList;

    public: BasicArrayList* BulletCacheGDGameLayerList;

    public: BasicArrayList* LeftCacheGDGameLayerList;

    public: BasicArrayList* RightCacheGDGameLayerList;

    public: BasicArrayList* FireCacheGDGameLayerList;

    public: BasicArrayList* ScoreTEXTCacheGDGameLayerList;

    public: BasicArrayList* ScoreNUMCacheGDGameLayerList;

    public: BasicArrayList* UFOCacheGDGameLayerList;

    public: BasicArrayList* BombCacheGDGameLayerList;

    public: BasicArrayList* CountCacheGDGameLayerList;

    public: BasicArrayList* BombTextNUMCacheGDGameLayerList;

    public: BasicArrayList* BaseCacheGDGameLayerList;

    public: const std::string INVADER1_OBJECT_NAME = "Invader1";

    public: const std::string INVADER2_OBJECT_NAME = "Invader2";

    public: const std::string INVADER3_OBJECT_NAME = "Invader3";

    public: const std::string SHIP_OBJECT_NAME = "Ship";

    public: const std::string BACKGROUND_OBJECT_NAME = "Background";

    public: const std::string BULLET_OBJECT_NAME = "Bullet";

    public: const std::string LEFT_OBJECT_NAME = "Left";

    public: const std::string RIGHT_OBJECT_NAME = "Right";

    public: const std::string FIRE_OBJECT_NAME = "Fire";

    public: const std::string SCORETEXT_OBJECT_NAME = "ScoreTEXT";

    public: const std::string SCORENUM_OBJECT_NAME = "ScoreNUM";

    public: const std::string UFO_OBJECT_NAME = "UFO";

    public: const std::string BOMB_OBJECT_NAME = "Bomb";

    public: const std::string COUNT_OBJECT_NAME = "Count";

    public: const std::string BOMBTEXTNUM_OBJECT_NAME = "BombTextNUM";

    public: const std::string BASE_OBJECT_NAME = "Base";

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    public: const std::string SPRITE;

    public: const std::string TEXTOBJECT__TEXT;

    public: int32_t enemyDirection = 0;

    public: int32_t enemyCount = 0;

    public: int32_t delayNominator = 0;

    public: int32_t enemyRow = 0;

    public: int32_t invader1Count = 0;

    public: int32_t invader2Count = 0;

    public: int32_t invader3Count = 0;

    public: int64_t UFOTime = 0;

    public: int32_t bombCount = 0;

    public: int32_t randomValue = 0;

    public: int32_t BOMB_MAX = 0;

    public: int32_t bombFrequency = 0;

    public: void reset();

    public: TimeDelayHelper* InvaderTimerTimeDelayHelper;

    public: GDNode* mouseButtonGDNode_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>;

    public: TimeDelayHelper* UFOTimerTimeDelayHelper;

    public: GDMotionGestureEventListener* eventListenerInterfaceLastPoint;

    public: GDNode* lastPointGDNode;

    public: int32_t inUseMotionEventListIndex = 0;

    public: int32_t processingMotionEventListIndex = 0;

    public: std::vector&lt;BasicArrayList*&gt; motionEventListOfList;

    public: int32_t inUseScrollingMotionEventListIndex = 0;

    public: int32_t processingScrollingMotionEventListIndex = 0;

    public: std::vector&lt;BasicArrayList*&gt; scrollingMotionEventListOfList;

    public: MotionGestureInput* lastMotionGestureInput;

    public: MotionGestureInput* lastScrollingMotionGestureInput;

    public: Group* Invader1GroupInterface = {};

    public: Group* Invader2GroupInterface = {};

    public: Group* Invader3GroupInterface = {};

    public: Group* ShipGroupInterface = {};

    public: Group* BackgroundGroupInterface = {};

    public: Group* BulletGroupInterface = {};

    public: Group* LeftGroupInterface = {};

    public: Group* RightGroupInterface = {};

    public: Group* FireGroupInterface = {};

    public: Group* ScoreTEXTGroupInterface = {};

    public: Group* ScoreNUMGroupInterface = {};

    public: Group* UFOGroupInterface = {};

    public: Group* BombGroupInterface = {};

    public: Group* CountGroupInterface = {};

    public: Group* BombTextNUMGroupInterface = {};

    public: Group* BaseGroupInterface = {};

    public: BasicArrayList* Invader1GDGameLayerDestroyedList;

    public: BasicArrayList* Invader2GDGameLayerDestroyedList;

    public: BasicArrayList* Invader3GDGameLayerDestroyedList;

    public: BasicArrayList* ShipGDGameLayerDestroyedList;

    public: BasicArrayList* BackgroundGDGameLayerDestroyedList;
</xsl:text>
</xsl:template>

<xsl:template name="part12092">
<xsl:text>
    public: BasicArrayList* BulletGDGameLayerDestroyedList;

    public: BasicArrayList* LeftGDGameLayerDestroyedList;

    public: BasicArrayList* RightGDGameLayerDestroyedList;

    public: BasicArrayList* FireGDGameLayerDestroyedList;

    public: BasicArrayList* ScoreTEXTGDGameLayerDestroyedList;

    public: BasicArrayList* ScoreNUMGDGameLayerDestroyedList;

    public: BasicArrayList* UFOGDGameLayerDestroyedList;

    public: BasicArrayList* BombGDGameLayerDestroyedList;

    public: BasicArrayList* CountGDGameLayerDestroyedList;

    public: BasicArrayList* BombTextNUMGDGameLayerDestroyedList;

    public: BasicArrayList* BaseGDGameLayerDestroyedList;

    private: LayerManagerEventListener* layerManagerEventListener = {};

private: GD0SpecialAnimationGlobals();

    public: void layerManagerEventListenerRemove(AllBinaryLayer* layerInterface);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_H_COMPLETE
        
#if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif






#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/identification/Group.h&gt;)
#include &lt;org/allbinary/game/identification/Group.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/identification/GroupFactory.h&gt;)
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehavior.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehavior.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/AllBinaryLayer.h&gt;)
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif


#if __has_include(&lt;org/allbinary/time/TimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerListOfList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerListOfList.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerRemoveListOfList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerRemoveListOfList.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyCacheGDGameLayerListOfList.h")
#include "org/allbinary/game/canvas/EnemyCacheGDGameLayerListOfList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#endif

        #endif
//@@ABSOURCE@@
/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayerManager.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Font.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/SWTUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerStrings.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/util/event/EventListenerInterface.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerListOfList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerListOfList.h"
#elif __has_include("EnemyGDGameLayerListOfList.h")
</xsl:text>
</xsl:template>

<xsl:template name="part24176">
<xsl:text>#include "EnemyGDGameLayerListOfList.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerRemoveListOfList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerRemoveListOfList.h"
#elif __has_include("EnemyGDGameLayerRemoveListOfList.h")
#include "EnemyGDGameLayerRemoveListOfList.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyCacheGDGameLayerListOfList.h")
#include "org/allbinary/game/canvas/EnemyCacheGDGameLayerListOfList.h"
#elif __has_include("EnemyCacheGDGameLayerListOfList.h")
#include "EnemyCacheGDGameLayerListOfList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif
//LayoutGlobals name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationGlobals::instance) GD0SpecialAnimationGlobals::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0SpecialAnimationGlobals::getInstanceOrCreate() -&gt; GD0SpecialAnimationGlobals*{

                        if(GD0SpecialAnimationGlobals::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD0SpecialAnimationGlobals::instance= new GD0SpecialAnimationGlobals();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimationGlobals*&gt;(GD0SpecialAnimationGlobals::instance);
}


    auto GD0SpecialAnimationGlobals::getInstance() -&gt; GD0SpecialAnimationGlobals*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimationGlobals*&gt;(GD0SpecialAnimationGlobals::instance);
}


    auto GD0SpecialAnimationGlobals::reset() -&gt; void{
this-&gt;enemyDirection= 0;
    
this-&gt;enemyCount= 0;
    
this-&gt;delayNominator= 0;
    
this-&gt;enemyRow= 0;
    
this-&gt;invader1Count= 0;
    
this-&gt;invader2Count= 0;
    
this-&gt;invader3Count= 0;
    
this-&gt;UFOTime= 0;
    
this-&gt;bombCount= 0;
    
this-&gt;randomValue= 0;
    
this-&gt;BOMB_MAX= 0;
    
this-&gt;bombFrequency= 0;
    
}


GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), groupFactory(GroupFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), pointFactory(PointFactory::getInstance()), gdNodeUtil(GDNodeUtil::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()), LandscapeBasesGDNode(this-&gt;gdNodeUtil-&gt;NULL_GDNODE), PortraitBasesGDNode(this-&gt;gdNodeUtil-&gt;NULL_GDNODE), graphics(new Graphics()), EnemyGroupInterface(this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;ENEMY_OBJECT_GROUPS_NAME)), EnemyGDGameLayerListOfList(new BasicArrayListD()), EnemyGDGameLayerRemoveListOfList(new BasicArrayListD()), EnemyCacheGDGameLayerListOfList(new BasicArrayListD()), EnemyGDConditionWithGroupActionsList(new BasicArrayListD()), Invader1GDGameLayerList(new BasicArrayListD()), Invader1RemoveList(new BasicArrayListD()), Invader1RectangleList(new BasicArrayListD()), Invader2GDGameLayerList(new BasicArrayListD()), Invader2RemoveList(new BasicArrayListD()), Invader2RectangleList(new BasicArrayListD()), Invader3GDGameLayerList(new BasicArrayListD()), Invader3RemoveList(new BasicArrayListD()), Invader3RectangleList(new BasicArrayListD()), ShipGDGameLayerList(new BasicArrayListD()), ShipRemoveList(new BasicArrayListD()), ShipRectangleList(new BasicArrayListD()), BackgroundGDGameLayerList(new BasicArrayListD()), BackgroundRemoveList(new BasicArrayListD()), BackgroundRectangleList(new BasicArrayListD()), BulletGDGameLayerList(new BasicArrayListD()), BulletRemoveList(new BasicArrayListD()), BulletRectangleList(new BasicArrayListD()), LeftGDGameLayerList(new BasicArrayListD()), LeftRemoveList(new BasicArrayListD()), LeftRectangleList(new BasicArrayListD()), RightGDGameLayerList(new BasicArrayListD()), RightRemoveList(new BasicArrayListD()), RightRectangleList(new BasicArrayListD()), FireGDGameLayerList(new BasicArrayListD()), FireRemoveList(new BasicArrayListD()), FireRectangleList(new BasicArrayListD()), ScoreTEXTGDGameLayerList(new BasicArrayListD()), ScoreTEXTRemoveList(new BasicArrayListD()), ScoreTEXTRectangleList(new BasicArrayListD()), ScoreNUMGDGameLayerList(new BasicArrayListD()), ScoreNUMRemoveList(new BasicArrayListD()), ScoreNUMRectangleList(new BasicArrayListD()), UFOGDGameLayerList(new BasicArrayListD()), UFORemoveList(new BasicArrayListD()), UFORectangleList(new BasicArrayListD()), BombGDGameLayerList(new BasicArrayListD()), BombRemoveList(new BasicArrayListD()), BombRectangleList(new BasicArrayListD()), CountGDGameLayerList(new BasicArrayListD()), CountRemoveList(new BasicArrayListD()), CountRectangleList(new BasicArrayListD()), BombTextNUMGDGameLayerList(new BasicArrayListD()), BombTextNUMRemoveList(new BasicArrayListD()), BombTextNUMRectangleList(new BasicArrayListD()), BaseGDGameLayerList(new BasicArrayListD()), BaseRemoveList(new BasicArrayListD()), BaseRectangleList(new BasicArrayListD()), ShipGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BackgroundGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), LeftGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), RightGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), FireGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ScoreTEXTGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ScoreNUMGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), CountGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BombTextNUMGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BaseGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), destroyOutsideBehavior(new DestroyOutsideBehavior()), Invader1CacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Invader2CacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Invader3CacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ShipCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BackgroundCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BulletCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), LeftCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), RightCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), FireCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ScoreTEXTCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ScoreNUMCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), UFOCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BombCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), CountCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BombTextNUMCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BaseCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), SPRITE(this-&gt;gameGlobals-&gt;SPRITE), TEXTOBJECT__TEXT(this-&gt;gameGlobals-&gt;TEXTOBJECT__TEXT), InvaderTimerTimeDelayHelper(new TimeDelayHelper(static_cast&lt;int32_t&gt;((1000 *this-&gt;gdUtil-&gt;Variable(this-&gt;delayNominator) /this-&gt;gdUtil-&gt;GlobalVariable(this-&gt;gameGlobals-&gt;defaultDenominator))))), mouseButtonGDNode_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>(this-&gt;gdNodeUtil-&gt;NULL_GDNODE), UFOTimerTimeDelayHelper(new TimeDelayHelper(static_cast&lt;int32_t&gt;((1000 *15)))), eventListenerInterfaceLastPoint(GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER), lastPointGDNode(this-&gt;gdNodeUtil-&gt;NULL_GDNODE), motionEventListOfList(
                                                        {
                                                            new BasicArrayListD(),new BasicArrayListD()
                                                        }), scrollingMotionEventListOfList(
                                                        {
                                                            new BasicArrayListD(),new BasicArrayListD()
                                                        }), lastMotionGestureInput(this-&gt;touchMotionGestureFactory-&gt;NO_MOTION), lastScrollingMotionGestureInput(this-&gt;touchMotionGestureFactory-&gt;NO_MOTION), Invader1GDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Invader2GDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Invader3GDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ShipGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BackgroundGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BulletGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), LeftGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), RightGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), FireGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ScoreTEXTGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), ScoreNUMGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), UFOGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BombGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), CountGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BombTextNUMGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BaseGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)){

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    
this-&gt;Invader1GroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;INVADER1_OBJECT_NAME);
    
this-&gt;Invader2GroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;INVADER2_OBJECT_NAME);
    
this-&gt;Invader3GroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;INVADER3_OBJECT_NAME);
    
this-&gt;ShipGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;SHIP_OBJECT_NAME);
    
this-&gt;BackgroundGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;BACKGROUND_OBJECT_NAME);
    
this-&gt;BulletGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;BULLET_OBJECT_NAME);
    
this-&gt;LeftGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;LEFT_OBJECT_NAME);
</xsl:text>
</xsl:template>

<xsl:template name="part36277">
<xsl:text>    
this-&gt;RightGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;RIGHT_OBJECT_NAME);
    
this-&gt;FireGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;FIRE_OBJECT_NAME);
    
this-&gt;ScoreTEXTGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;SCORETEXT_OBJECT_NAME);
    
this-&gt;ScoreNUMGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;SCORENUM_OBJECT_NAME);
    
this-&gt;UFOGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;UFO_OBJECT_NAME);
    
this-&gt;BombGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;BOMB_OBJECT_NAME);
    
this-&gt;CountGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;COUNT_OBJECT_NAME);
    
this-&gt;BombTextNUMGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;BOMBTEXTNUM_OBJECT_NAME);
    
this-&gt;BaseGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;BASE_OBJECT_NAME);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerListOfList, this-&gt;Invader1GDGameLayerList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerRemoveListOfList, this-&gt;Invader1RemoveList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyCacheGDGameLayerListOfList, this-&gt;Invader1CacheGDGameLayerList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerListOfList, this-&gt;Invader2GDGameLayerList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerRemoveListOfList, this-&gt;Invader2RemoveList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyCacheGDGameLayerListOfList, this-&gt;Invader2CacheGDGameLayerList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerListOfList, this-&gt;Invader3GDGameLayerList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerRemoveListOfList, this-&gt;Invader3RemoveList));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyCacheGDGameLayerListOfList, this-&gt;Invader3CacheGDGameLayerList));;
    

    LayerManagerEventHandler* layerManagerEventHandler = LayerManagerEventHandler::getInstance();;
    

//inner=true member= isStatic=
class LayoutSceneLayerManagerEventListener: public LayerManagerEventListener {

    private: GD0SpecialAnimationGlobals* gdGameGlobals;

public: LayoutSceneLayerManagerEventListener(GD0SpecialAnimationGlobals* gdGameGlobals){
this-&gt;gdGameGlobals= gdGameGlobals;
    
}


                //@Throws(Exception.constructor)
            
    public: void onDeleteLayerManagerEvent(LayerManagerEvent* layerManagerEvent){

    AllBinaryLayer* layerInterface = layerManagerEvent-&gt;getLayerInterface();;
    
this-&gt;gdGameGlobals-&gt;layerManagerEventListenerRemove(layerInterface);
    
}


};

            

                    //Otherwise - statement - EmptyStmt

this-&gt;layerManagerEventListener= new LayoutSceneLayerManagerEventListener(this);
    
layerManagerEventHandler-&gt;addListener(this-&gt;layerManagerEventListener);
    
}


    auto GD0SpecialAnimationGlobals::layerManagerEventListenerRemove(AllBinaryLayer* layerInterface) -&gt; void{

                        if(this-&gt;Invader1GDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;Invader1GDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;Invader1CacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;Invader1CacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;Invader2GDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;Invader2GDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;Invader2CacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;Invader2CacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;Invader3GDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;Invader3GDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;Invader3CacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;Invader3CacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;ShipGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;ShipGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;ShipCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;ShipCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;BackgroundGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;BackgroundGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;BackgroundCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;BackgroundCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;BulletGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;BulletGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;BulletCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;BulletCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;LeftGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;LeftGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;LeftCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;LeftCacheGDGameLayerList, layerInterface));;
</xsl:text>
</xsl:template>

<xsl:template name="part48657">
<xsl:text>    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;RightGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;RightGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;RightCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;RightCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;FireGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;FireGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;FireCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;FireCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;UFOGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;UFOGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;UFOCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;UFOCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;BombGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;BombGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;BombCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;BombCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                

                        if(this-&gt;BaseGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;BaseGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;BaseCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;BaseCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGLOBALS_CPP</xsl:text>
</xsl:template>

<xsl:template name="part54271">
<xsl:text>/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        

class Graphics;




class GDConfig;

class GDExtensionGDNodes;

class Group;
class GroupFactory;









class GDNode;

class GDNodeUtil;



class PointFactory;

class GameTickDisplayInfoSingleton;
class MotionGestureInput;

class GDMotionGestureEventListener;
class AllBinaryLayer;
class LayerManagerEvent;
class LayerManagerEventHandler;
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;
class TouchMotionGestureFactory;
class StringUtil;
class CommonStrings;


class LogUtil;



class NullUtil;
class ArrayUtil;
class BasicArrayList;
class BasicArrayListD;
class SmallIntegerSingletonFactory;

class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDSceneGlobals.h"
#if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Object.h") &amp;&amp; __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutGlobals name=Title
class GD1SpecialAnimationGlobals: public GDSceneGlobals {

    private: static Object* instance;

    public: static GD1SpecialAnimationGlobals* getInstanceOrCreate();

    public: static GD1SpecialAnimationGlobals* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GroupFactory* groupFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: PointFactory* pointFactory;

    private: GDNodeUtil* gdNodeUtil;

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    public: const std::string PROCESS_RELEASE = "processReleased";

    public: bool highscoreSubmissionComplete = false;

    public: Graphics* graphics;

    public: BasicArrayList* BackgroundGDGameLayerList;

    public: BasicArrayList* BackgroundRemoveList;

    public: BasicArrayList* BackgroundRectangleList;

    public: BasicArrayList* TitleGDGameLayerList;

    public: BasicArrayList* TitleRemoveList;

    public: BasicArrayList* TitleRectangleList;

    public: BasicArrayList* Instruction1GDGameLayerList;

    public: BasicArrayList* Instruction1RemoveList;

    public: BasicArrayList* Instruction1RectangleList;

    public: BasicArrayList* Instruction2GDGameLayerList;

    public: BasicArrayList* Instruction2RemoveList;

    public: BasicArrayList* Instruction2RectangleList;

    public: BasicArrayList* Instruction1bGDGameLayerList;

    public: BasicArrayList* Instruction1bRemoveList;

    public: BasicArrayList* Instruction1bRectangleList;

    public: BasicArrayList* BackgroundGDInstanceGDGameLayerList;

    public: BasicArrayList* TitleGDInstanceGDGameLayerList;

    public: BasicArrayList* Instruction1GDInstanceGDGameLayerList;

    public: BasicArrayList* Instruction2GDInstanceGDGameLayerList;

    public: BasicArrayList* Instruction1bGDInstanceGDGameLayerList;

    public: BasicArrayList* BackgroundCacheGDGameLayerList;

    public: BasicArrayList* TitleCacheGDGameLayerList;

    public: BasicArrayList* Instruction1CacheGDGameLayerList;

    public: BasicArrayList* Instruction2CacheGDGameLayerList;

    public: BasicArrayList* Instruction1bCacheGDGameLayerList;

    public: const std::string BACKGROUND_OBJECT_NAME = "Background";

    public: const std::string TITLE_OBJECT_NAME = "Title";

    public: const std::string INSTRUCTION1_OBJECT_NAME = "Instruction1";

    public: const std::string INSTRUCTION2_OBJECT_NAME = "Instruction2";

    public: const std::string INSTRUCTION1B_OBJECT_NAME = "Instruction1b";

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    public: const std::string SPRITE;

    public: const std::string TEXTOBJECT__TEXT;

    public: void reset();

    public: GDNode* mouseButtonGDNode_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>;

    public: GDMotionGestureEventListener* eventListenerInterfaceLastPoint;

    public: GDNode* lastPointGDNode;

    public: int32_t inUseMotionEventListIndex = 0;

    public: int32_t processingMotionEventListIndex = 0;

    public: std::vector&lt;BasicArrayList*&gt; motionEventListOfList;

    public: int32_t inUseScrollingMotionEventListIndex = 0;

    public: int32_t processingScrollingMotionEventListIndex = 0;

    public: std::vector&lt;BasicArrayList*&gt; scrollingMotionEventListOfList;

    public: MotionGestureInput* lastMotionGestureInput;

    public: MotionGestureInput* lastScrollingMotionGestureInput;

    public: Group* BackgroundGroupInterface = {};

    public: Group* TitleGroupInterface = {};

    public: Group* Instruction1GroupInterface = {};

    public: Group* Instruction2GroupInterface = {};

    public: Group* Instruction1bGroupInterface = {};

    public: BasicArrayList* BackgroundGDGameLayerDestroyedList;

    public: BasicArrayList* TitleGDGameLayerDestroyedList;

    public: BasicArrayList* Instruction1GDGameLayerDestroyedList;

    public: BasicArrayList* Instruction2GDGameLayerDestroyedList;

    public: BasicArrayList* Instruction1bGDGameLayerDestroyedList;

    private: LayerManagerEventListener* layerManagerEventListener = {};

private: GD1SpecialAnimationGlobals();

    public: void layerManagerEventListenerRemove(AllBinaryLayer* layerInterface);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_H_COMPLETE
        
#if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/identification/Group.h&gt;)
#include &lt;org/allbinary/game/identification/Group.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/identification/GroupFactory.h&gt;)
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;
#endif









#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/AllBinaryLayer.h&gt;)
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#endif

        #endif
//@@ABSOURCE@@
/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayerManager.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part66348">
<xsl:text>#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Font.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/SWTUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerStrings.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/util/event/EventListenerInterface.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif
//LayoutGlobals name=Title
decltype(GD1SpecialAnimationGlobals::instance) GD1SpecialAnimationGlobals::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1SpecialAnimationGlobals::getInstanceOrCreate() -&gt; GD1SpecialAnimationGlobals*{

                        if(GD1SpecialAnimationGlobals::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD1SpecialAnimationGlobals::instance= new GD1SpecialAnimationGlobals();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimationGlobals*&gt;(GD1SpecialAnimationGlobals::instance);
}


    auto GD1SpecialAnimationGlobals::getInstance() -&gt; GD1SpecialAnimationGlobals*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimationGlobals*&gt;(GD1SpecialAnimationGlobals::instance);
}


    auto GD1SpecialAnimationGlobals::reset() -&gt; void{
}


GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), groupFactory(GroupFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), pointFactory(PointFactory::getInstance()), gdNodeUtil(GDNodeUtil::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()), graphics(new Graphics()), BackgroundGDGameLayerList(new BasicArrayListD()), BackgroundRemoveList(new BasicArrayListD()), BackgroundRectangleList(new BasicArrayListD()), TitleGDGameLayerList(new BasicArrayListD()), TitleRemoveList(new BasicArrayListD()), TitleRectangleList(new BasicArrayListD()), Instruction1GDGameLayerList(new BasicArrayListD()), Instruction1RemoveList(new BasicArrayListD()), Instruction1RectangleList(new BasicArrayListD()), Instruction2GDGameLayerList(new BasicArrayListD()), Instruction2RemoveList(new BasicArrayListD()), Instruction2RectangleList(new BasicArrayListD()), Instruction1bGDGameLayerList(new BasicArrayListD()), Instruction1bRemoveList(new BasicArrayListD()), Instruction1bRectangleList(new BasicArrayListD()), BackgroundGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), TitleGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction1GDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction2GDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction1bGDInstanceGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), BackgroundCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), TitleCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction1CacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction2CacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction1bCacheGDGameLayerList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), SPRITE(this-&gt;gameGlobals-&gt;SPRITE), TEXTOBJECT__TEXT(this-&gt;gameGlobals-&gt;TEXTOBJECT__TEXT), mouseButtonGDNode_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>(this-&gt;gdNodeUtil-&gt;NULL_GDNODE), eventListenerInterfaceLastPoint(GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER), lastPointGDNode(this-&gt;gdNodeUtil-&gt;NULL_GDNODE), motionEventListOfList(
                                                        {
                                                            new BasicArrayListD(),new BasicArrayListD()
                                                        }), scrollingMotionEventListOfList(
                                                        {
                                                            new BasicArrayListD(),new BasicArrayListD()
                                                        }), lastMotionGestureInput(this-&gt;touchMotionGestureFactory-&gt;NO_MOTION), lastScrollingMotionGestureInput(this-&gt;touchMotionGestureFactory-&gt;NO_MOTION), BackgroundGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), TitleGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction1GDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction2GDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)), Instruction1bGDGameLayerDestroyedList(new BasicArrayList(this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)){

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    
this-&gt;BackgroundGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;BACKGROUND_OBJECT_NAME);
    
this-&gt;TitleGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;TITLE_OBJECT_NAME);
    
this-&gt;Instruction1GroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;INSTRUCTION1_OBJECT_NAME);
    
this-&gt;Instruction2GroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;INSTRUCTION2_OBJECT_NAME);
    
this-&gt;Instruction1bGroupInterface= this-&gt;groupFactory-&gt;getNextGroupByName(this-&gt;INSTRUCTION1B_OBJECT_NAME);
    

    LayerManagerEventHandler* layerManagerEventHandler = LayerManagerEventHandler::getInstance();;
    

//inner=true member= isStatic=
class LayoutSceneLayerManagerEventListener: public LayerManagerEventListener {

    private: GD1SpecialAnimationGlobals* gdGameGlobals;

public: LayoutSceneLayerManagerEventListener(GD1SpecialAnimationGlobals* gdGameGlobals){
this-&gt;gdGameGlobals= gdGameGlobals;
    
}


                //@Throws(Exception.constructor)
            
    public: void onDeleteLayerManagerEvent(LayerManagerEvent* layerManagerEvent){

    AllBinaryLayer* layerInterface = layerManagerEvent-&gt;getLayerInterface();;
    
this-&gt;gdGameGlobals-&gt;layerManagerEventListenerRemove(layerInterface);
    
}


};

            

                    //Otherwise - statement - EmptyStmt

this-&gt;layerManagerEventListener= new LayoutSceneLayerManagerEventListener(this);
    
layerManagerEventHandler-&gt;addListener(this-&gt;layerManagerEventListener);
</xsl:text>
</xsl:template>

<xsl:template name="part78420">
<xsl:text>    
}


    auto GD1SpecialAnimationGlobals::layerManagerEventListenerRemove(AllBinaryLayer* layerInterface) -&gt; void{

                        if(this-&gt;BackgroundGDGameLayerDestroyedList-&gt;contains(layerInterface))
                        
                                    {
                                    this-&gt;BackgroundGDGameLayerDestroyedList-&gt;remove(layerInterface);
    

                        if(!this-&gt;BackgroundCacheGDGameLayerList-&gt;contains(layerInterface))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;BackgroundCacheGDGameLayerList, layerInterface));;
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGLOBALS_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
