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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node18188" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="node18241" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="node18301" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="node18375" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="node19236" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="node19296" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="node19356" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="node19416" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="node19476" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="node19559" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="node19564" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="node19883" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="node19906" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="node19968" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="node20030" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="node20121" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="node20144" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node20258" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="node20354" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="node20432" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="node20497" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="node20520" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="node20603" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="node20699" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="node20722" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="node20805" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="node20877" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="node20991" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="node21014" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="node21072" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="node21095" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="node21172" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="node21241" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="node21267" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="node22250" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node22387" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node22392" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="node22424" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12082"/>
<xsl:call-template name="part24203"/>
<xsl:call-template name="part36322"/>
<xsl:call-template name="part48397"/>
<xsl:call-template name="part60529"/>
<xsl:call-template name="part72624"/>
<xsl:call-template name="part84724"/>
<xsl:call-template name="part96811"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part101147"/>
<xsl:call-template name="part113223"/>
<xsl:call-template name="part125371"/>
<xsl:call-template name="part137461"/>
<xsl:call-template name="part149556"/>
<xsl:call-template name="part161719"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*layoutName=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_H

        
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

class AllBinaryGameLayerManager;
class GDGameLayer;
class GDFormInputProcessor;
class BaseGDNodeStats;

class GDNodes;
class GDNodeUtil;
class GDUtil;

class GDNodeStatsFactory;


class PointFactory;
class Rectangle;

class BasicColorFactory;
class BasicColorSetUtil;
class MyCanvas;
class MotionGestureInput;
class TouchMotionGestureFactory;
class BasicMotionGesturesHandler;
class MotionGestureEvent;
class MovedMotionGesturesHandler;
class ScrolledMotionGesturesHandler;

class RectangleCollisionUtil;

class StringMaker;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;

class NullUtil;
class ArrayUtil;
class BasicArrayList;
class BasicArrayListD;




















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h") &amp;&amp; __has_include("GDGlobalsSpecialAnimation.h")
#include "GDGlobalsSpecialAnimation.h"
#else
class GDGlobalsSpecialAnimation;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationBuilder.h") &amp;&amp; __has_include("GD0SpecialAnimationBuilder.h")
#include "GD0SpecialAnimationBuilder.h"
#else
class GD0SpecialAnimationBuilder;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/CountGDGameLayer.h") &amp;&amp; __has_include("CountGDGameLayer.h")
#include "CountGDGameLayer.h"
#else
class CountGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Count.h") &amp;&amp; __has_include("Count.h")
#include "Count.h"
#else
class Count;
#endif
#if !__has_include("org/allbinary/game/canvas/CountGDobject.h") &amp;&amp; __has_include("CountGDobject.h")
#include "CountGDobject.h"
#else
class CountGDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayer.h") &amp;&amp; __has_include("ScoreNUMGDGameLayer.h")
#include "ScoreNUMGDGameLayer.h"
#else
class ScoreNUMGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUM.h") &amp;&amp; __has_include("ScoreNUM.h")
#include "ScoreNUM.h"
#else
class ScoreNUM;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMGDobject.h") &amp;&amp; __has_include("ScoreNUMGDobject.h")
#include "ScoreNUMGDobject.h"
#else
class ScoreNUMGDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h") &amp;&amp; __has_include("ScoreTEXTGDGameLayer.h")
#include "ScoreTEXTGDGameLayer.h"
#else
class ScoreTEXTGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXT.h") &amp;&amp; __has_include("ScoreTEXT.h")
#include "ScoreTEXT.h"
#else
class ScoreTEXT;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTGDobject.h") &amp;&amp; __has_include("ScoreTEXTGDobject.h")
#include "ScoreTEXTGDobject.h"
#else
class ScoreTEXTGDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayer.h") &amp;&amp; __has_include("BombTextNUMGDGameLayer.h")
#include "BombTextNUMGDGameLayer.h"
#else
class BombTextNUMGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUM.h") &amp;&amp; __has_include("BombTextNUM.h")
#include "BombTextNUM.h"
#else
class BombTextNUM;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMGDobject.h") &amp;&amp; __has_include("BombTextNUMGDobject.h")
#include "BombTextNUMGDobject.h"
#else
class BombTextNUMGDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/ShipGDGameLayerList.h") &amp;&amp; __has_include("ShipGDGameLayerList.h")
#include "ShipGDGameLayerList.h"
#else
class ShipGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BackgroundGDGameLayerList.h") &amp;&amp; __has_include("BackgroundGDGameLayerList.h")
#include "BackgroundGDGameLayerList.h"
#else
class BackgroundGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/LeftGDGameLayerList.h") &amp;&amp; __has_include("LeftGDGameLayerList.h")
#include "LeftGDGameLayerList.h"
#else
class LeftGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/RightGDGameLayerList.h") &amp;&amp; __has_include("RightGDGameLayerList.h")
#include "RightGDGameLayerList.h"
#else
class RightGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/FireGDGameLayerList.h") &amp;&amp; __has_include("FireGDGameLayerList.h")
#include "FireGDGameLayerList.h"
#else
class FireGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayerList.h") &amp;&amp; __has_include("ScoreTEXTGDGameLayerList.h")
#include "ScoreTEXTGDGameLayerList.h"
#else
class ScoreTEXTGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayerList.h") &amp;&amp; __has_include("ScoreNUMGDGameLayerList.h")
#include "ScoreNUMGDGameLayerList.h"
#else
class ScoreNUMGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/CountGDGameLayerList.h") &amp;&amp; __has_include("CountGDGameLayerList.h")
#include "CountGDGameLayerList.h"
#else
class CountGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayerList.h") &amp;&amp; __has_include("BombTextNUMGDGameLayerList.h")
#include "BombTextNUMGDGameLayerList.h"
#else
class BombTextNUMGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader1GDGameLayerList.h") &amp;&amp; __has_include("Invader1GDGameLayerList.h")
#include "Invader1GDGameLayerList.h"
#else
class Invader1GDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader1CacheGDGameLayerList.h") &amp;&amp; __has_include("Invader1CacheGDGameLayerList.h")
#include "Invader1CacheGDGameLayerList.h"
#else
class Invader1CacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader2GDGameLayerList.h") &amp;&amp; __has_include("Invader2GDGameLayerList.h")
#include "Invader2GDGameLayerList.h"
#else
class Invader2GDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader2CacheGDGameLayerList.h") &amp;&amp; __has_include("Invader2CacheGDGameLayerList.h")
#include "Invader2CacheGDGameLayerList.h"
#else
class Invader2CacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader3GDGameLayerList.h") &amp;&amp; __has_include("Invader3GDGameLayerList.h")
#include "Invader3GDGameLayerList.h"
#else
class Invader3GDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader3CacheGDGameLayerList.h") &amp;&amp; __has_include("Invader3CacheGDGameLayerList.h")
#include "Invader3CacheGDGameLayerList.h"
#else
class Invader3CacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/ShipCacheGDGameLayerList.h") &amp;&amp; __has_include("ShipCacheGDGameLayerList.h")
#include "ShipCacheGDGameLayerList.h"
#else
class ShipCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h") &amp;&amp; __has_include("BackgroundCacheGDGameLayerList.h")
#include "BackgroundCacheGDGameLayerList.h"
#else
class BackgroundCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BulletGDGameLayerList.h") &amp;&amp; __has_include("BulletGDGameLayerList.h")
#include "BulletGDGameLayerList.h"
#else
class BulletGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BulletCacheGDGameLayerList.h") &amp;&amp; __has_include("BulletCacheGDGameLayerList.h")
#include "BulletCacheGDGameLayerList.h"
#else
class BulletCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/LeftCacheGDGameLayerList.h") &amp;&amp; __has_include("LeftCacheGDGameLayerList.h")
#include "LeftCacheGDGameLayerList.h"
#else
class LeftCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/RightCacheGDGameLayerList.h") &amp;&amp; __has_include("RightCacheGDGameLayerList.h")
#include "RightCacheGDGameLayerList.h"
#else
class RightCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/FireCacheGDGameLayerList.h") &amp;&amp; __has_include("FireCacheGDGameLayerList.h")
#include "FireCacheGDGameLayerList.h"
#else
class FireCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTRectangleList.h") &amp;&amp; __has_include("ScoreTEXTRectangleList.h")
#include "ScoreTEXTRectangleList.h"
#else
class ScoreTEXTRectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTCacheGDGameLayerList.h") &amp;&amp; __has_include("ScoreTEXTCacheGDGameLayerList.h")
#include "ScoreTEXTCacheGDGameLayerList.h"
#else
class ScoreTEXTCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMRectangleList.h") &amp;&amp; __has_include("ScoreNUMRectangleList.h")
#include "ScoreNUMRectangleList.h"
#else
class ScoreNUMRectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMCacheGDGameLayerList.h") &amp;&amp; __has_include("ScoreNUMCacheGDGameLayerList.h")
#include "ScoreNUMCacheGDGameLayerList.h"
#else
class ScoreNUMCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/UFOGDGameLayerList.h") &amp;&amp; __has_include("UFOGDGameLayerList.h")
#include "UFOGDGameLayerList.h"
#else
class UFOGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/UFOCacheGDGameLayerList.h") &amp;&amp; __has_include("UFOCacheGDGameLayerList.h")
#include "UFOCacheGDGameLayerList.h"
#else
class UFOCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BombGDGameLayerList.h") &amp;&amp; __has_include("BombGDGameLayerList.h")
#include "BombGDGameLayerList.h"
#else
class BombGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BombCacheGDGameLayerList.h") &amp;&amp; __has_include("BombCacheGDGameLayerList.h")
#include "BombCacheGDGameLayerList.h"
#else
class BombCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/CountRectangleList.h") &amp;&amp; __has_include("CountRectangleList.h")
#include "CountRectangleList.h"
#else
class CountRectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/CountCacheGDGameLayerList.h") &amp;&amp; __has_include("CountCacheGDGameLayerList.h")
#include "CountCacheGDGameLayerList.h"
#else
class CountCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMRectangleList.h") &amp;&amp; __has_include("BombTextNUMRectangleList.h")
#include "BombTextNUMRectangleList.h"
</xsl:text>
</xsl:template>

<xsl:template name="part12082">
<xsl:text>#else
class BombTextNUMRectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMCacheGDGameLayerList.h") &amp;&amp; __has_include("BombTextNUMCacheGDGameLayerList.h")
#include "BombTextNUMCacheGDGameLayerList.h"
#else
class BombTextNUMCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BaseGDGameLayerList.h") &amp;&amp; __has_include("BaseGDGameLayerList.h")
#include "BaseGDGameLayerList.h"
#else
class BaseGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BaseCacheGDGameLayerList.h") &amp;&amp; __has_include("BaseCacheGDGameLayerList.h")
#include "BaseCacheGDGameLayerList.h"
#else
class BaseCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") &amp;&amp; __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimation: public GDSpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GD0SpecialAnimation* getInstance(MyCanvas* abCanvas, AllBinaryGameLayerManager* allBinaryGameLayerManager);

    public: static GD0SpecialAnimation* getInstance();

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: PointFactory* pointFactory;

    private: RectangleCollisionUtil* rectangleCollisionUtil;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: StringMaker* stringBuilder;

    private: GDNodes* gdNodes;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GDGlobalsSpecialAnimation* gdGlobalsSpecialAnimation;

    private: GD0SpecialAnimationGlobals* globals = {};

    private: GD0SpecialAnimationBuilder* builder = {};

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    private: bool clear = false;

private: GD0SpecialAnimation();

                //@Throws(Exception.constructor)
            
    private: void processMotionEvents();

    public: void process();

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void textObjectText5(int32_t x, int32_t y);

    private: void textObjectText6(int32_t x, int32_t y);

    private: void textObjectText7(int32_t x, int32_t y);

    private: void textObjectText8(int32_t x, int32_t y);

    public: void open();

    public: void close();

                //@Throws(Exception.constructor)
            
    public: void reinitInstances();

    public: void reset();

    public: GDSceneGlobals* getGlobals();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/form/GDFormInputProcessor.h&gt;)
#include &lt;org/allbinary/game/layer/form/GDFormInputProcessor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodes.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;)
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;
#endif

#if __has_include(&lt;org/allbinary/math/RectangleCollisionUtil.h&gt;)
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;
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




#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationBuilder.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDGameLayer.h")
#include "org/allbinary/game/canvas/CountGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Count.h")
#include "org/allbinary/game/canvas/Count.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDobject.h")
#include "org/allbinary/game/canvas/CountGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUM.h")
#include "org/allbinary/game/canvas/ScoreNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDobject.h")
#include "org/allbinary/game/canvas/ScoreNUMGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXT.h")
#include "org/allbinary/game/canvas/ScoreTEXT.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDobject.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/BombTextNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUM.h")
#include "org/allbinary/game/canvas/BombTextNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDobject.h")
#include "org/allbinary/game/canvas/BombTextNUMGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayerList.h")
#include "org/allbinary/game/canvas/ShipGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/LeftGDGameLayerList.h")
#include "org/allbinary/game/canvas/LeftGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/RightGDGameLayerList.h")
#include "org/allbinary/game/canvas/RightGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/FireGDGameLayerList.h")
#include "org/allbinary/game/canvas/FireGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreNUMGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDGameLayerList.h")
#include "org/allbinary/game/canvas/CountGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombTextNUMGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1GDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader1GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader1CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2GDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader2GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader2CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3GDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader3GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3CacheGDGameLayerList.h")
</xsl:text>
</xsl:template>

<xsl:template name="part24203">
<xsl:text>#include "org/allbinary/game/canvas/Invader3CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/ShipCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayerList.h")
#include "org/allbinary/game/canvas/BulletGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BulletCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/LeftCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/LeftCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/RightCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/RightCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/FireCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/FireCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTRectangleList.h")
#include "org/allbinary/game/canvas/ScoreTEXTRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreTEXTCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMRectangleList.h")
#include "org/allbinary/game/canvas/ScoreNUMRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreNUMCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOGDGameLayerList.h")
#include "org/allbinary/game/canvas/UFOGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/UFOCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountRectangleList.h")
#include "org/allbinary/game/canvas/CountRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/CountCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMRectangleList.h")
#include "org/allbinary/game/canvas/BombTextNUMRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombTextNUMCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayerList.h")
#include "org/allbinary/game/canvas/BaseGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BaseCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutName=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimation.h"
        
#include &lt;org/allbinary/game/ag/layer/weapon/mine/MineLayer.h&gt;
#include &lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;
#include &lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoreTextBox.h&gt;
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/configuration/GameDifficultyOptions.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoresCanvas.h&gt;
#include &lt;org/allbinary/animation/image/ImageArraySpecialAnimation.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/PlayerInput.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h&gt;
#include &lt;org/allbinary/physics/movement/BasicGravityConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/CustomGravityConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/DelayedConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/NoBasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/OscillateVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/PreciseConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/SimpleGravityVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/XYOscillateVelocityMovement.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h&gt;
#include &lt;org/allbinary/animation/IndexedAnimationBehavior.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/emulator/swt/SWTRunnableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h&gt;
#include &lt;org/allbinary/game/combat/destroy/DestroyedLayerProcessor.h&gt;
#include &lt;org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/PressGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h&gt;
#include &lt;org/allbinary/game/layer/behavior/DraggableBehavior.h&gt;
#include &lt;org/allbinary/game/layer/behavior/PathFindingBehavior.h&gt;
#include &lt;org/allbinary/game/layer/drop/DropLayerProcessor.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/game/terrain/TerrainEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/font/UpdateMyFontProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/ShaderOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformTextureOpenGLProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/SingleSensorGameUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/layer/SingleLayerLayerProcessor.h&gt;
#include &lt;org/allbinary/logic/io/AbFileInputStream.h&gt;
#include &lt;org/allbinary/logic/io/AbFileOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullReader.h&gt;
#include &lt;org/allbinary/logic/io/NullWriter.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/audio/NoPlayer.h&gt;
#include &lt;org/allbinary/media/audio/PCClipWavPlayer.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;org/allbinary/physics/movement/BasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/ConstantVelocityNotifyViewChangeMovement.h&gt;
#include &lt;org/allbinary/physics/movement/NoZBasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/view/event/ViewPositionEventHandler.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/input/event/RawKeyEventHandler.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/form/GDFormInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part36322">
<xsl:text>
      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#elif __has_include("GDSpecialAnimation.h")
#include "GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h"
#elif __has_include("GDGlobalsSpecialAnimation.h")
#include "GDGlobalsSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationBuilder.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationBuilder.h"
#elif __has_include("GD0SpecialAnimationBuilder.h")
#include "GD0SpecialAnimationBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDGameLayer.h")
#include "org/allbinary/game/canvas/CountGDGameLayer.h"
#elif __has_include("CountGDGameLayer.h")
#include "CountGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Count.h")
#include "org/allbinary/game/canvas/Count.h"
#elif __has_include("Count.h")
#include "Count.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDobject.h")
#include "org/allbinary/game/canvas/CountGDobject.h"
#elif __has_include("CountGDobject.h")
#include "CountGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreNUMGDGameLayer.h"
#elif __has_include("ScoreNUMGDGameLayer.h")
#include "ScoreNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUM.h")
#include "org/allbinary/game/canvas/ScoreNUM.h"
#elif __has_include("ScoreNUM.h")
#include "ScoreNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDobject.h")
#include "org/allbinary/game/canvas/ScoreNUMGDobject.h"
#elif __has_include("ScoreNUMGDobject.h")
#include "ScoreNUMGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h"
#elif __has_include("ScoreTEXTGDGameLayer.h")
#include "ScoreTEXTGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXT.h")
#include "org/allbinary/game/canvas/ScoreTEXT.h"
#elif __has_include("ScoreTEXT.h")
#include "ScoreTEXT.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDobject.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDobject.h"
#elif __has_include("ScoreTEXTGDobject.h")
#include "ScoreTEXTGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/BombTextNUMGDGameLayer.h"
#elif __has_include("BombTextNUMGDGameLayer.h")
#include "BombTextNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUM.h")
#include "org/allbinary/game/canvas/BombTextNUM.h"
#elif __has_include("BombTextNUM.h")
#include "BombTextNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDobject.h")
#include "org/allbinary/game/canvas/BombTextNUMGDobject.h"
#elif __has_include("BombTextNUMGDobject.h")
#include "BombTextNUMGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayerList.h")
#include "org/allbinary/game/canvas/ShipGDGameLayerList.h"
#elif __has_include("ShipGDGameLayerList.h")
#include "ShipGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayerList.h"
#elif __has_include("BackgroundGDGameLayerList.h")
#include "BackgroundGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/LeftGDGameLayerList.h")
#include "org/allbinary/game/canvas/LeftGDGameLayerList.h"
#elif __has_include("LeftGDGameLayerList.h")
#include "LeftGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/RightGDGameLayerList.h")
#include "org/allbinary/game/canvas/RightGDGameLayerList.h"
#elif __has_include("RightGDGameLayerList.h")
#include "RightGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/FireGDGameLayerList.h")
#include "org/allbinary/game/canvas/FireGDGameLayerList.h"
#elif __has_include("FireGDGameLayerList.h")
#include "FireGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDGameLayerList.h"
#elif __has_include("ScoreTEXTGDGameLayerList.h")
#include "ScoreTEXTGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreNUMGDGameLayerList.h"
#elif __has_include("ScoreNUMGDGameLayerList.h")
#include "ScoreNUMGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDGameLayerList.h")
#include "org/allbinary/game/canvas/CountGDGameLayerList.h"
#elif __has_include("CountGDGameLayerList.h")
#include "CountGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombTextNUMGDGameLayerList.h"
#elif __has_include("BombTextNUMGDGameLayerList.h")
#include "BombTextNUMGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1GDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader1GDGameLayerList.h"
#elif __has_include("Invader1GDGameLayerList.h")
#include "Invader1GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader1CacheGDGameLayerList.h"
#elif __has_include("Invader1CacheGDGameLayerList.h")
#include "Invader1CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2GDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader2GDGameLayerList.h"
#elif __has_include("Invader2GDGameLayerList.h")
#include "Invader2GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader2CacheGDGameLayerList.h"
#elif __has_include("Invader2CacheGDGameLayerList.h")
#include "Invader2CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3GDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader3GDGameLayerList.h"
#elif __has_include("Invader3GDGameLayerList.h")
#include "Invader3GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Invader3CacheGDGameLayerList.h"
#elif __has_include("Invader3CacheGDGameLayerList.h")
#include "Invader3CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/ShipCacheGDGameLayerList.h"
#elif __has_include("ShipCacheGDGameLayerList.h")
#include "ShipCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h"
#elif __has_include("BackgroundCacheGDGameLayerList.h")
#include "BackgroundCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayerList.h")
#include "org/allbinary/game/canvas/BulletGDGameLayerList.h"
#elif __has_include("BulletGDGameLayerList.h")
#include "BulletGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BulletCacheGDGameLayerList.h"
#elif __has_include("BulletCacheGDGameLayerList.h")
#include "BulletCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/LeftCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/LeftCacheGDGameLayerList.h"
#elif __has_include("LeftCacheGDGameLayerList.h")
#include "LeftCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/RightCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/RightCacheGDGameLayerList.h"
#elif __has_include("RightCacheGDGameLayerList.h")
#include "RightCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/FireCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/FireCacheGDGameLayerList.h"
#elif __has_include("FireCacheGDGameLayerList.h")
#include "FireCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTRectangleList.h")
#include "org/allbinary/game/canvas/ScoreTEXTRectangleList.h"
#elif __has_include("ScoreTEXTRectangleList.h")
#include "ScoreTEXTRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreTEXTCacheGDGameLayerList.h"
#elif __has_include("ScoreTEXTCacheGDGameLayerList.h")
#include "ScoreTEXTCacheGDGameLayerList.h"
</xsl:text>
</xsl:template>

<xsl:template name="part48397">
<xsl:text>#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMRectangleList.h")
#include "org/allbinary/game/canvas/ScoreNUMRectangleList.h"
#elif __has_include("ScoreNUMRectangleList.h")
#include "ScoreNUMRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/ScoreNUMCacheGDGameLayerList.h"
#elif __has_include("ScoreNUMCacheGDGameLayerList.h")
#include "ScoreNUMCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOGDGameLayerList.h")
#include "org/allbinary/game/canvas/UFOGDGameLayerList.h"
#elif __has_include("UFOGDGameLayerList.h")
#include "UFOGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/UFOCacheGDGameLayerList.h"
#elif __has_include("UFOCacheGDGameLayerList.h")
#include "UFOCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombGDGameLayerList.h"
#elif __has_include("BombGDGameLayerList.h")
#include "BombGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombCacheGDGameLayerList.h"
#elif __has_include("BombCacheGDGameLayerList.h")
#include "BombCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountRectangleList.h")
#include "org/allbinary/game/canvas/CountRectangleList.h"
#elif __has_include("CountRectangleList.h")
#include "CountRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/CountCacheGDGameLayerList.h"
#elif __has_include("CountCacheGDGameLayerList.h")
#include "CountCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMRectangleList.h")
#include "org/allbinary/game/canvas/BombTextNUMRectangleList.h"
#elif __has_include("BombTextNUMRectangleList.h")
#include "BombTextNUMRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombTextNUMCacheGDGameLayerList.h"
#elif __has_include("BombTextNUMCacheGDGameLayerList.h")
#include "BombTextNUMCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayerList.h")
#include "org/allbinary/game/canvas/BaseGDGameLayerList.h"
#elif __has_include("BaseGDGameLayerList.h")
#include "BaseGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BaseCacheGDGameLayerList.h"
#elif __has_include("BaseCacheGDGameLayerList.h")
#include "BaseCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
//Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimation::instance) GD0SpecialAnimation::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GD0SpecialAnimation::getInstance(MyCanvas* abCanvas, AllBinaryGameLayerManager* allBinaryGameLayerManager) -&gt; GD0SpecialAnimation*{

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    
abToGBUtil-&gt;abCanvas= abCanvas;
    
abToGBUtil-&gt;allBinaryGameLayerManager= allBinaryGameLayerManager;
    

                        if(GD0SpecialAnimation::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD0SpecialAnimation::instance= new GD0SpecialAnimation();
    

                                    }
                                
                        else {
                            
    GD0SpecialAnimation* myInstance = dynamic_cast&lt;GD0SpecialAnimation*&gt;(GD0SpecialAnimation::instance);;
    
myInstance-&gt;reinitInstances();
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimation*&gt;(GD0SpecialAnimation::instance);
}


    auto GD0SpecialAnimation::getInstance() -&gt; GD0SpecialAnimation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimation*&gt;(GD0SpecialAnimation::instance);
}


GD0SpecialAnimation::GD0SpecialAnimation() : nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), pointFactory(PointFactory::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), stringBuilder(new StringMaker()), gdNodes(GDNodeUtil::getInstance()-&gt;getOrCreateInstance(int32_t(0))), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), gdGlobalsSpecialAnimation(GDGlobalsSpecialAnimation::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()){
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;reset(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::reset(values...); return receiver-&gt;reset(values...); }(this-&gt;gdNodeStatsFactory));;
    
this-&gt;globals= GD0SpecialAnimationGlobals::getInstanceOrCreate();
    
GD0GDObjectsFactory::getInstanceOrCreate();
    
this-&gt;builder= new GD0SpecialAnimationBuilder();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;log(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::log(values...); return receiver-&gt;log(values...); }(this-&gt;gdNodeStatsFactory, this-&gt;stringBuilder, this));;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0SpecialAnimation::processMotionEvents() -&gt; void{

    BasicArrayList* motionEventList = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;motionEventListOfList[this-&gt;globals-&gt;processingMotionEventListIndex]);;
    

    int32_t motionEventSize = motionEventList-&gt;size();;
    

    MotionGestureEvent* motionGestureEvent;;
    

    MotionGestureInput* motionGestureInput;;
    

    bool pressedAlready = false;;
    



        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
motionGestureEvent= dynamic_cast&lt;MotionGestureEvent*&gt;(motionEventList-&gt;get(index));
    
motionGestureInput= motionGestureEvent-&gt;getMotionGesture();
    

                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;PRESSED)))
                        
                                    {
                                    this-&gt;globals-&gt;lastMotionGestureInput= motionGestureInput;
    
pressedAlready= true;
    

                                    }
                                
                             else 
                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    
                        if(pressedAlready)
                        
                                    {
                                    motionEventSize= index;
    
break;

                    

                                    }
                                
this-&gt;globals-&gt;lastMotionGestureInput= motionGestureInput;
    

                                    }
                                
this-&gt;globals-&gt;lastPointGDNode-&gt;processMotion(motionGestureEvent, this-&gt;globals-&gt;lastMotionGestureInput);
    
this-&gt;globals-&gt;mouseButtonGDNode_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>-&gt;processMotion(motionGestureEvent, this-&gt;globals-&gt;lastMotionGestureInput);
    

                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    this-&gt;globals-&gt;mouseButtonGDNode_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>-&gt;processReleased();
    

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
motionEventList-&gt;removeAt(int32_t(0));
    
}


    BasicArrayList* scrollingMotionEventList = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;scrollingMotionEventListOfList[this-&gt;globals-&gt;processingMotionEventListIndex]);;
    
motionEventSize= scrollingMotionEventList-&gt;size();
    
pressedAlready= false;
    



        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
motionGestureEvent= dynamic_cast&lt;MotionGestureEvent*&gt;(scrollingMotionEventList-&gt;get(index));
    
motionGestureInput= motionGestureEvent-&gt;getMotionGesture();
    

                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;PRESSED)))
                        
                                    {
                                    this-&gt;globals-&gt;lastMotionGestureInput= motionGestureInput;
    
pressedAlready= true;
    

                                    }
                                
                             else 
                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    
                        if(pressedAlready)
                        
                                    {
                                    motionEventSize= index;
    
break;

                    

                                    }
                                
this-&gt;globals-&gt;lastScrollingMotionGestureInput= motionGestureInput;
    

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
scrollingMotionEventList-&gt;removeAt(int32_t(0));
    
}

}


    auto GD0SpecialAnimation::process() -&gt; void{

        try {
            this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;loop();
    

                        if(this-&gt;globals-&gt;processingMotionEventListIndex == 0)
                        
                                    {
                                    this-&gt;globals-&gt;processingMotionEventListIndex= 1;
    
this-&gt;globals-&gt;inUseMotionEventListIndex= 0;
    

                                    }
                                
                        else {
                            this-&gt;globals-&gt;processingMotionEventListIndex= 0;
</xsl:text>
</xsl:template>

<xsl:template name="part60529">
<xsl:text>    
this-&gt;globals-&gt;inUseMotionEventListIndex= 1;
    

                        }
                            

                        if(this-&gt;globals-&gt;processingScrollingMotionEventListIndex == 0)
                        
                                    {
                                    this-&gt;globals-&gt;processingScrollingMotionEventListIndex= 1;
    
this-&gt;globals-&gt;inUseScrollingMotionEventListIndex= 0;
    

                                    }
                                
                        else {
                            this-&gt;globals-&gt;processingScrollingMotionEventListIndex= 0;
    
this-&gt;globals-&gt;inUseScrollingMotionEventListIndex= 1;
    

                        }
                            
this-&gt;processMotionEvents();
    
this-&gt;gdNodes-&gt;process();
    
this-&gt;gdGlobalsSpecialAnimation-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18188"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18241"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18301"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18375"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19236"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19296"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19356"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19416"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19476"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19559"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19883"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19906"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19968"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20030"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20121"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20144"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20258"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20354"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20432"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20497"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20520"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20603"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20699"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20722"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20805"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20877"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20991"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21014"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21072"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21095"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21172"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21241"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21267"/><xsl:text>]-&gt;process();
    

    int32_t size= 0;;
    

                        if(this-&gt;globals-&gt;Invader1GDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;Invader1GDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Invader1GDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;Invader2GDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;Invader2GDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Invader2GDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;Invader3GDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;Invader3GDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Invader3GDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;ShipGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;ShipGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ShipGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;BulletGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    
    BasicArrayList* removeList = new BasicArrayListD();;
    
size= this-&gt;globals-&gt;BulletGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;process(values...)) { if (auto* widget = dynamic_cast&lt;DestroyOutsideBehavior*&gt;(receiver)) return widget-&gt;DestroyOutsideBehavior::process(values...); if (auto* widget = dynamic_cast&lt;DraggableBehavior*&gt;(receiver)) return widget-&gt;DraggableBehavior::process(values...); if (auto* widget = dynamic_cast&lt;PathFindingBehavior*&gt;(receiver)) return widget-&gt;PathFindingBehavior::process(values...); return receiver-&gt;process(values...); }(this-&gt;globals-&gt;destroyOutsideBehavior, this-&gt;globals-&gt;BulletGDGameLayerList, index, this-&gt;globals-&gt;graphics)))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(removeList, this-&gt;globals-&gt;BulletGDGameLayerList-&gt;get(index)));;
    

                                    }
                                
}


    GDGameLayer* gdGameLayer;;
</xsl:text>
</xsl:template>

<xsl:template name="part72624">
<xsl:text>    



        
                        for (
    int32_t index = 0;index &lt; removeList-&gt;size(); index++)
        {
gdGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(removeList-&gt;get(index));
    
gdGameLayer-&gt;setDestroyed(true);
    
}

size= this-&gt;globals-&gt;BulletGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BulletGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;LeftGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;LeftGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;LeftGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;RightGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;RightGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;RightGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;FireGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;FireGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;FireGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;UFOGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    
    BasicArrayList* removeList = new BasicArrayListD();;
    
size= this-&gt;globals-&gt;UFOGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;process(values...)) { if (auto* widget = dynamic_cast&lt;DestroyOutsideBehavior*&gt;(receiver)) return widget-&gt;DestroyOutsideBehavior::process(values...); if (auto* widget = dynamic_cast&lt;DraggableBehavior*&gt;(receiver)) return widget-&gt;DraggableBehavior::process(values...); if (auto* widget = dynamic_cast&lt;PathFindingBehavior*&gt;(receiver)) return widget-&gt;PathFindingBehavior::process(values...); return receiver-&gt;process(values...); }(this-&gt;globals-&gt;destroyOutsideBehavior, this-&gt;globals-&gt;UFOGDGameLayerList, index, this-&gt;globals-&gt;graphics)))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(removeList, this-&gt;globals-&gt;UFOGDGameLayerList-&gt;get(index)));;
    

                                    }
                                
}


    GDGameLayer* gdGameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; removeList-&gt;size(); index++)
        {
gdGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(removeList-&gt;get(index));
    
gdGameLayer-&gt;setDestroyed(true);
    
}

size= this-&gt;globals-&gt;UFOGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;UFOGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;BombGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;BombGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BombGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;CountGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;CountGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;CountGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;BaseGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;BaseGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BaseGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                
this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;lastStartTime= this-&gt;gameTickTimeDelayHelper-&gt;startTime;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}

}


    auto GD0SpecialAnimation::paint(Graphics* graphics, int32_t x, int32_t y) -&gt; void{

    BasicColorSetUtil* basicColorUtil = BasicColorSetUtil::getInstance();;
    
basicColorUtil-&gt;setBasicColorP3(graphics, BasicColorFactory::getInstance()-&gt;RED, BasicColorFactory::getInstance()-&gt;RED-&gt;intValue());
    
this-&gt;textObjectText5(x, y);
    
this-&gt;textObjectText6(x, y);
    
this-&gt;textObjectText7(x, y);
    
this-&gt;textObjectText8(x, y);
    
}


    auto GD0SpecialAnimation::textObjectText5(int32_t x, int32_t y) -&gt; void{

    int32_t CountSize = this-&gt;globals-&gt;CountRectangleList-&gt;size();;
    

                        if(CountSize != 0)
                        
                                    {
                                    
    GDGameLayer* CountGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;CountGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Count* CountGDobject = dynamic_cast&lt;GD0GDObjectsFactory::Count*&gt;(CountGDGameLayer-&gt;gdObject);;
    

    int32_t CountX = x +CountGDobject-&gt;xP;;
    

    int32_t CountY = y +CountGDobject-&gt;yP;;
</xsl:text>
</xsl:template>

<xsl:template name="part84724">
<xsl:text>    

    Rectangle* CountRectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(CountX, CountY), CountGDobject-&gt;Width(this-&gt;globals-&gt;graphics), CountGDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;CountRectangleList, CountRectangle));;
    

                                    }
                                
}


    auto GD0SpecialAnimation::textObjectText6(int32_t x, int32_t y) -&gt; void{

    int32_t ScoreNUMSize = this-&gt;globals-&gt;ScoreNUMRectangleList-&gt;size();;
    

                        if(ScoreNUMSize != 0)
                        
                                    {
                                    
    GDGameLayer* ScoreNUMGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::ScoreNUM* ScoreNUMGDobject = dynamic_cast&lt;GD0GDObjectsFactory::ScoreNUM*&gt;(ScoreNUMGDGameLayer-&gt;gdObject);;
    

    int32_t ScoreNUMX = x +ScoreNUMGDobject-&gt;xP;;
    

    int32_t ScoreNUMY = y +ScoreNUMGDobject-&gt;yP;;
    

    Rectangle* ScoreNUMRectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(ScoreNUMX, ScoreNUMY), ScoreNUMGDobject-&gt;Width(this-&gt;globals-&gt;graphics), ScoreNUMGDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ScoreNUMRectangleList, ScoreNUMRectangle));;
    

                                    }
                                
}


    auto GD0SpecialAnimation::textObjectText7(int32_t x, int32_t y) -&gt; void{

    int32_t ScoreTEXTSize = this-&gt;globals-&gt;ScoreTEXTRectangleList-&gt;size();;
    

                        if(ScoreTEXTSize != 0)
                        
                                    {
                                    
    GDGameLayer* ScoreTEXTGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::ScoreTEXT* ScoreTEXTGDobject = dynamic_cast&lt;GD0GDObjectsFactory::ScoreTEXT*&gt;(ScoreTEXTGDGameLayer-&gt;gdObject);;
    

    int32_t ScoreTEXTX = x +ScoreTEXTGDobject-&gt;xP;;
    

    int32_t ScoreTEXTY = y +ScoreTEXTGDobject-&gt;yP;;
    

    Rectangle* ScoreTEXTRectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(ScoreTEXTX, ScoreTEXTY), ScoreTEXTGDobject-&gt;Width(this-&gt;globals-&gt;graphics), ScoreTEXTGDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ScoreTEXTRectangleList, ScoreTEXTRectangle));;
    

                                    }
                                
}


    auto GD0SpecialAnimation::textObjectText8(int32_t x, int32_t y) -&gt; void{

    int32_t BombTextNUMSize = this-&gt;globals-&gt;BombTextNUMRectangleList-&gt;size();;
    

                        if(BombTextNUMSize != 0)
                        
                                    {
                                    
    GDGameLayer* BombTextNUMGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::BombTextNUM* BombTextNUMGDobject = dynamic_cast&lt;GD0GDObjectsFactory::BombTextNUM*&gt;(BombTextNUMGDGameLayer-&gt;gdObject);;
    

    int32_t BombTextNUMX = x +BombTextNUMGDobject-&gt;xP;;
    

    int32_t BombTextNUMY = y +BombTextNUMGDobject-&gt;yP;;
    

    Rectangle* BombTextNUMRectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(BombTextNUMX, BombTextNUMY), BombTextNUMGDobject-&gt;Width(this-&gt;globals-&gt;graphics), BombTextNUMGDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BombTextNUMRectangleList, BombTextNUMRectangle));;
    

                                    }
                                
}


    auto GD0SpecialAnimation::open() -&gt; void{
BasicMotionGesturesHandler::getInstance()-&gt;addListenerInterface(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
MovedMotionGesturesHandler::getInstance()-&gt;addListenerInterface(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
ScrolledMotionGesturesHandler::getInstance()-&gt;addListenerInterface(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
GDFormInputProcessor::getInstance()-&gt;open();
    
}


    auto GD0SpecialAnimation::close() -&gt; void{
GDFormInputProcessor::getInstance()-&gt;close();
    
MovedMotionGesturesHandler::getInstance()-&gt;removeListener(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
BasicMotionGesturesHandler::getInstance()-&gt;removeListener(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
ScrolledMotionGesturesHandler::getInstance()-&gt;removeListener(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    

    std::vector&lt;BasicArrayList*&gt; motionEventListOfList = this-&gt;globals-&gt;motionEventListOfList;;
    

    int32_t size = static_cast&lt;int32_t&gt;(motionEventListOfList.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

    BasicArrayList* motionEventList = motionEventListOfList[index];;
    
motionEventList-&gt;clear();
    
}

this-&gt;globals-&gt;lastMotionGestureInput= this-&gt;touchMotionGestureFactory-&gt;NO_MOTION;
    
}


                //@Throws(Exception.constructor)
            
    auto GD0SpecialAnimation::reinitInstances() -&gt; void{

                        if(!this-&gt;clear)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this-&gt;globals-&gt;reset();
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

    int32_t size= 0;;
    

    GDGameLayer* gameLayer;;
    
size= this-&gt;globals-&gt;ShipGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ShipGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;ShipGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;ShipGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;LeftGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;LeftGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;LeftGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;LeftGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;RightGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;RightGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;RightGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;RightGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;FireGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;FireGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;FireGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;FireGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;ScoreTEXTGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ScoreTEXTGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;ScoreTEXTGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;ScoreNUMGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ScoreNUMGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;ScoreNUMGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;CountGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
</xsl:text>
</xsl:template>

<xsl:template name="part96811">
<xsl:text>        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;CountGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;CountGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;CountGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;BombTextNUMGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BombTextNUMGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;BombTextNUMGDInstanceGDGameLayerList);
    
this-&gt;builder-&gt;build();
    
this-&gt;logUtil-&gt;putF("This layout should not be the highscore layout", this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;globals-&gt;highscoreSubmissionComplete= false;
    
this-&gt;clear= false;
    
}


    auto GD0SpecialAnimation::reset() -&gt; void{
this-&gt;clear= true;
    
GDFormInputProcessor::getInstance()-&gt;reset();
    
this-&gt;globals-&gt;Invader1GDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Invader1CacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Invader2GDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Invader2CacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Invader3GDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Invader3CacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;ShipGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;ShipCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BackgroundCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BulletGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BulletCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;LeftGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;LeftCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;RightGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;RightCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;FireGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;FireCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;ScoreTEXTRectangleList-&gt;clear();
    
this-&gt;globals-&gt;ScoreTEXTCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;ScoreNUMRectangleList-&gt;clear();
    
this-&gt;globals-&gt;ScoreNUMCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;UFOGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;UFOCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BombGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BombCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;CountGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;CountRectangleList-&gt;clear();
    
this-&gt;globals-&gt;CountCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BombTextNUMRectangleList-&gt;clear();
    
this-&gt;globals-&gt;BombTextNUMCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BaseGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BaseCacheGDGameLayerList-&gt;clear();
    
this-&gt;gdNodes-&gt;clear();
    
}


    auto GD0SpecialAnimation::getGlobals() -&gt; GDSceneGlobals*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;globals;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATION_CPP</xsl:text>
</xsl:template>

<xsl:template name="part101147">
<xsl:text>/*layoutName=Title
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_H

        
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

class AllBinaryGameLayerManager;
class GDGameLayer;
class GDFormInputProcessor;
class BaseGDNodeStats;

class GDNodes;
class GDNodeUtil;
class GDUtil;

class GDNodeStatsFactory;


class PointFactory;
class Rectangle;

class BasicColorFactory;
class BasicColorSetUtil;
class MyCanvas;
class MotionGestureInput;
class TouchMotionGestureFactory;
class BasicMotionGesturesHandler;
class MotionGestureEvent;
class MovedMotionGesturesHandler;
class ScrolledMotionGesturesHandler;

class RectangleCollisionUtil;

class StringMaker;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;

class NullUtil;
class ArrayUtil;
class BasicArrayList;




class GDConfig;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h") &amp;&amp; __has_include("GDGlobalsSpecialAnimation.h")
#include "GDGlobalsSpecialAnimation.h"
#else
class GDGlobalsSpecialAnimation;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationBuilder.h") &amp;&amp; __has_include("GD1SpecialAnimationBuilder.h")
#include "GD1SpecialAnimationBuilder.h"
#else
class GD1SpecialAnimationBuilder;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleGDGameLayer.h") &amp;&amp; __has_include("TitleGDGameLayer.h")
#include "TitleGDGameLayer.h"
#else
class TitleGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Title.h") &amp;&amp; __has_include("Title.h")
#include "Title.h"
#else
class Title;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleGDobject.h") &amp;&amp; __has_include("TitleGDobject.h")
#include "TitleGDobject.h"
#else
class TitleGDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2GDGameLayer.h") &amp;&amp; __has_include("Instruction2GDGameLayer.h")
#include "Instruction2GDGameLayer.h"
#else
class Instruction2GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2.h") &amp;&amp; __has_include("Instruction2.h")
#include "Instruction2.h"
#else
class Instruction2;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2GDobject.h") &amp;&amp; __has_include("Instruction2GDobject.h")
#include "Instruction2GDobject.h"
#else
class Instruction2GDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1GDGameLayer.h") &amp;&amp; __has_include("Instruction1GDGameLayer.h")
#include "Instruction1GDGameLayer.h"
#else
class Instruction1GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1.h") &amp;&amp; __has_include("Instruction1.h")
#include "Instruction1.h"
#else
class Instruction1;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1GDobject.h") &amp;&amp; __has_include("Instruction1GDobject.h")
#include "Instruction1GDobject.h"
#else
class Instruction1GDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bGDGameLayer.h") &amp;&amp; __has_include("Instruction1bGDGameLayer.h")
#include "Instruction1bGDGameLayer.h"
#else
class Instruction1bGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1b.h") &amp;&amp; __has_include("Instruction1b.h")
#include "Instruction1b.h"
#else
class Instruction1b;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bGDobject.h") &amp;&amp; __has_include("Instruction1bGDobject.h")
#include "Instruction1bGDobject.h"
#else
class Instruction1bGDobject;
#endif
#if !__has_include("org/allbinary/game/canvas/BackgroundGDGameLayerList.h") &amp;&amp; __has_include("BackgroundGDGameLayerList.h")
#include "BackgroundGDGameLayerList.h"
#else
class BackgroundGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleGDGameLayerList.h") &amp;&amp; __has_include("TitleGDGameLayerList.h")
#include "TitleGDGameLayerList.h"
#else
class TitleGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1GDGameLayerList.h") &amp;&amp; __has_include("Instruction1GDGameLayerList.h")
#include "Instruction1GDGameLayerList.h"
#else
class Instruction1GDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2GDGameLayerList.h") &amp;&amp; __has_include("Instruction2GDGameLayerList.h")
#include "Instruction2GDGameLayerList.h"
#else
class Instruction2GDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bGDGameLayerList.h") &amp;&amp; __has_include("Instruction1bGDGameLayerList.h")
#include "Instruction1bGDGameLayerList.h"
#else
class Instruction1bGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h") &amp;&amp; __has_include("BackgroundCacheGDGameLayerList.h")
#include "BackgroundCacheGDGameLayerList.h"
#else
class BackgroundCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleRectangleList.h") &amp;&amp; __has_include("TitleRectangleList.h")
#include "TitleRectangleList.h"
#else
class TitleRectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleCacheGDGameLayerList.h") &amp;&amp; __has_include("TitleCacheGDGameLayerList.h")
#include "TitleCacheGDGameLayerList.h"
#else
class TitleCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1RectangleList.h") &amp;&amp; __has_include("Instruction1RectangleList.h")
#include "Instruction1RectangleList.h"
#else
class Instruction1RectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1CacheGDGameLayerList.h") &amp;&amp; __has_include("Instruction1CacheGDGameLayerList.h")
#include "Instruction1CacheGDGameLayerList.h"
#else
class Instruction1CacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2RectangleList.h") &amp;&amp; __has_include("Instruction2RectangleList.h")
#include "Instruction2RectangleList.h"
#else
class Instruction2RectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2CacheGDGameLayerList.h") &amp;&amp; __has_include("Instruction2CacheGDGameLayerList.h")
#include "Instruction2CacheGDGameLayerList.h"
#else
class Instruction2CacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bRectangleList.h") &amp;&amp; __has_include("Instruction1bRectangleList.h")
#include "Instruction1bRectangleList.h"
#else
class Instruction1bRectangleList;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bCacheGDGameLayerList.h") &amp;&amp; __has_include("Instruction1bCacheGDGameLayerList.h")
#include "Instruction1bCacheGDGameLayerList.h"
#else
class Instruction1bCacheGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") &amp;&amp; __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Layout name=Title
class GD1SpecialAnimation: public GDSpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GD1SpecialAnimation* getInstance(MyCanvas* abCanvas, AllBinaryGameLayerManager* allBinaryGameLayerManager);

    public: static GD1SpecialAnimation* getInstance();

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: PointFactory* pointFactory;

    private: RectangleCollisionUtil* rectangleCollisionUtil;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: StringMaker* stringBuilder;

    private: GDNodes* gdNodes;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GDGlobalsSpecialAnimation* gdGlobalsSpecialAnimation;

    private: GD1SpecialAnimationGlobals* globals = {};

    private: GD1SpecialAnimationBuilder* builder = {};

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    private: bool clear = false;

private: GD1SpecialAnimation();

                //@Throws(Exception.constructor)
            
    private: void processMotionEvents();

    public: void process();

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void textObjectText1(int32_t x, int32_t y);

    private: void textObjectText2(int32_t x, int32_t y);

    private: void textObjectText4(int32_t x, int32_t y);

    private: void textObjectText5(int32_t x, int32_t y);

    public: void open();

    public: void close();

                //@Throws(Exception.constructor)
            
    public: void reinitInstances();

    public: void reset();

    public: GDSceneGlobals* getGlobals();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/form/GDFormInputProcessor.h&gt;)
#include &lt;org/allbinary/game/layer/form/GDFormInputProcessor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodes.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part113223">
<xsl:text>#endif


#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;)
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;
#endif

#if __has_include(&lt;org/allbinary/math/RectangleCollisionUtil.h&gt;)
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;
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




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationBuilder.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDGameLayer.h")
#include "org/allbinary/game/canvas/TitleGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Title.h")
#include "org/allbinary/game/canvas/Title.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDobject.h")
#include "org/allbinary/game/canvas/TitleGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction2GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2.h")
#include "org/allbinary/game/canvas/Instruction2.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDobject.h")
#include "org/allbinary/game/canvas/Instruction2GDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1.h")
#include "org/allbinary/game/canvas/Instruction1.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDobject.h")
#include "org/allbinary/game/canvas/Instruction1GDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1bGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1b.h")
#include "org/allbinary/game/canvas/Instruction1b.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDobject.h")
#include "org/allbinary/game/canvas/Instruction1bGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDGameLayerList.h")
#include "org/allbinary/game/canvas/TitleGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction2GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1bGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleRectangleList.h")
#include "org/allbinary/game/canvas/TitleRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/TitleCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1RectangleList.h")
#include "org/allbinary/game/canvas/Instruction1RectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2RectangleList.h")
#include "org/allbinary/game/canvas/Instruction2RectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction2CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bRectangleList.h")
#include "org/allbinary/game/canvas/Instruction1bRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1bCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutName=Title
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimation.h"
        
#include &lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;
#include &lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoreTextBox.h&gt;
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/configuration/GameDifficultyOptions.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoresCanvas.h&gt;
#include &lt;org/allbinary/animation/image/ImageArraySpecialAnimation.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/PlayerInput.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h&gt;
#include &lt;org/allbinary/physics/movement/BasicGravityConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/CustomGravityConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/DelayedConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/NoBasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/OscillateVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/PreciseConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/SimpleGravityVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/XYOscillateVelocityMovement.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h&gt;
#include &lt;org/allbinary/animation/IndexedAnimationBehavior.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/emulator/swt/SWTRunnableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/combat/destroy/DestroyedLayerProcessor.h&gt;
#include &lt;org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part125371">
<xsl:text>#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/PressGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/layer/drop/DropLayerProcessor.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/game/terrain/TerrainEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/font/UpdateMyFontProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/ShaderOpenGLProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/SingleSensorGameUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/layer/SingleLayerLayerProcessor.h&gt;
#include &lt;org/allbinary/logic/io/AbFileInputStream.h&gt;
#include &lt;org/allbinary/logic/io/AbFileOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullReader.h&gt;
#include &lt;org/allbinary/logic/io/NullWriter.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/audio/NoPlayer.h&gt;
#include &lt;org/allbinary/media/audio/PCClipWavPlayer.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;org/allbinary/physics/movement/BasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/ConstantVelocityNotifyViewChangeMovement.h&gt;
#include &lt;org/allbinary/physics/movement/NoZBasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/view/event/ViewPositionEventHandler.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/input/event/RawKeyEventHandler.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/form/GDFormInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#elif __has_include("GDSpecialAnimation.h")
#include "GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDGlobalsSpecialAnimation.h"
#elif __has_include("GDGlobalsSpecialAnimation.h")
#include "GDGlobalsSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationBuilder.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationBuilder.h"
#elif __has_include("GD1SpecialAnimationBuilder.h")
#include "GD1SpecialAnimationBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDGameLayer.h")
#include "org/allbinary/game/canvas/TitleGDGameLayer.h"
#elif __has_include("TitleGDGameLayer.h")
#include "TitleGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Title.h")
#include "org/allbinary/game/canvas/Title.h"
#elif __has_include("Title.h")
#include "Title.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDobject.h")
#include "org/allbinary/game/canvas/TitleGDobject.h"
#elif __has_include("TitleGDobject.h")
#include "TitleGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction2GDGameLayer.h"
#elif __has_include("Instruction2GDGameLayer.h")
#include "Instruction2GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2.h")
#include "org/allbinary/game/canvas/Instruction2.h"
#elif __has_include("Instruction2.h")
#include "Instruction2.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDobject.h")
#include "org/allbinary/game/canvas/Instruction2GDobject.h"
#elif __has_include("Instruction2GDobject.h")
#include "Instruction2GDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1GDGameLayer.h"
#elif __has_include("Instruction1GDGameLayer.h")
#include "Instruction1GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1.h")
#include "org/allbinary/game/canvas/Instruction1.h"
#elif __has_include("Instruction1.h")
#include "Instruction1.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDobject.h")
#include "org/allbinary/game/canvas/Instruction1GDobject.h"
#elif __has_include("Instruction1GDobject.h")
#include "Instruction1GDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1bGDGameLayer.h"
#elif __has_include("Instruction1bGDGameLayer.h")
#include "Instruction1bGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1b.h")
#include "org/allbinary/game/canvas/Instruction1b.h"
#elif __has_include("Instruction1b.h")
#include "Instruction1b.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDobject.h")
#include "org/allbinary/game/canvas/Instruction1bGDobject.h"
#elif __has_include("Instruction1bGDobject.h")
#include "Instruction1bGDobject.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayerList.h"
#elif __has_include("BackgroundGDGameLayerList.h")
#include "BackgroundGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDGameLayerList.h")
#include "org/allbinary/game/canvas/TitleGDGameLayerList.h"
#elif __has_include("TitleGDGameLayerList.h")
#include "TitleGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1GDGameLayerList.h"
#elif __has_include("Instruction1GDGameLayerList.h")
#include "Instruction1GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction2GDGameLayerList.h"
#elif __has_include("Instruction2GDGameLayerList.h")
#include "Instruction2GDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1bGDGameLayerList.h"
#elif __has_include("Instruction1bGDGameLayerList.h")
#include "Instruction1bGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/BackgroundCacheGDGameLayerList.h"
#elif __has_include("BackgroundCacheGDGameLayerList.h")
#include "BackgroundCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleRectangleList.h")
#include "org/allbinary/game/canvas/TitleRectangleList.h"
#elif __has_include("TitleRectangleList.h")
</xsl:text>
</xsl:template>

<xsl:template name="part137461">
<xsl:text>#include "TitleRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/TitleCacheGDGameLayerList.h"
#elif __has_include("TitleCacheGDGameLayerList.h")
#include "TitleCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1RectangleList.h")
#include "org/allbinary/game/canvas/Instruction1RectangleList.h"
#elif __has_include("Instruction1RectangleList.h")
#include "Instruction1RectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1CacheGDGameLayerList.h"
#elif __has_include("Instruction1CacheGDGameLayerList.h")
#include "Instruction1CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2RectangleList.h")
#include "org/allbinary/game/canvas/Instruction2RectangleList.h"
#elif __has_include("Instruction2RectangleList.h")
#include "Instruction2RectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2CacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction2CacheGDGameLayerList.h"
#elif __has_include("Instruction2CacheGDGameLayerList.h")
#include "Instruction2CacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bRectangleList.h")
#include "org/allbinary/game/canvas/Instruction1bRectangleList.h"
#elif __has_include("Instruction1bRectangleList.h")
#include "Instruction1bRectangleList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bCacheGDGameLayerList.h")
#include "org/allbinary/game/canvas/Instruction1bCacheGDGameLayerList.h"
#elif __has_include("Instruction1bCacheGDGameLayerList.h")
#include "Instruction1bCacheGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
//Layout name=Title
decltype(GD1SpecialAnimation::instance) GD1SpecialAnimation::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GD1SpecialAnimation::getInstance(MyCanvas* abCanvas, AllBinaryGameLayerManager* allBinaryGameLayerManager) -&gt; GD1SpecialAnimation*{

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    
abToGBUtil-&gt;abCanvas= abCanvas;
    
abToGBUtil-&gt;allBinaryGameLayerManager= allBinaryGameLayerManager;
    

                        if(GD1SpecialAnimation::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD1SpecialAnimation::instance= new GD1SpecialAnimation();
    

                                    }
                                
                        else {
                            
    GD1SpecialAnimation* myInstance = dynamic_cast&lt;GD1SpecialAnimation*&gt;(GD1SpecialAnimation::instance);;
    
myInstance-&gt;reinitInstances();
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimation*&gt;(GD1SpecialAnimation::instance);
}


    auto GD1SpecialAnimation::getInstance() -&gt; GD1SpecialAnimation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimation*&gt;(GD1SpecialAnimation::instance);
}


GD1SpecialAnimation::GD1SpecialAnimation() : nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), pointFactory(PointFactory::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), stringBuilder(new StringMaker()), gdNodes(GDNodeUtil::getInstance()-&gt;getOrCreateInstance(1)), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), gdGlobalsSpecialAnimation(GDGlobalsSpecialAnimation::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()){
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;reset(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::reset(values...); return receiver-&gt;reset(values...); }(this-&gt;gdNodeStatsFactory));;
    
this-&gt;globals= GD1SpecialAnimationGlobals::getInstanceOrCreate();
    
GD1GDObjectsFactory::getInstanceOrCreate();
    
this-&gt;builder= new GD1SpecialAnimationBuilder();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;log(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::log(values...); return receiver-&gt;log(values...); }(this-&gt;gdNodeStatsFactory, this-&gt;stringBuilder, this));;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1SpecialAnimation::processMotionEvents() -&gt; void{

    BasicArrayList* motionEventList = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;motionEventListOfList[this-&gt;globals-&gt;processingMotionEventListIndex]);;
    

    int32_t motionEventSize = motionEventList-&gt;size();;
    

    MotionGestureEvent* motionGestureEvent;;
    

    MotionGestureInput* motionGestureInput;;
    

    bool pressedAlready = false;;
    



        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
motionGestureEvent= dynamic_cast&lt;MotionGestureEvent*&gt;(motionEventList-&gt;get(index));
    
motionGestureInput= motionGestureEvent-&gt;getMotionGesture();
    

                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;PRESSED)))
                        
                                    {
                                    this-&gt;globals-&gt;lastMotionGestureInput= motionGestureInput;
    
pressedAlready= true;
    

                                    }
                                
                             else 
                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    
                        if(pressedAlready)
                        
                                    {
                                    motionEventSize= index;
    
break;

                    

                                    }
                                
this-&gt;globals-&gt;lastMotionGestureInput= motionGestureInput;
    

                                    }
                                
this-&gt;globals-&gt;lastPointGDNode-&gt;processMotion(motionGestureEvent, this-&gt;globals-&gt;lastMotionGestureInput);
    
this-&gt;globals-&gt;mouseButtonGDNode_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>-&gt;processMotion(motionGestureEvent, this-&gt;globals-&gt;lastMotionGestureInput);
    

                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    this-&gt;globals-&gt;mouseButtonGDNode_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>-&gt;processReleased();
    

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
motionEventList-&gt;removeAt(int32_t(0));
    
}


    BasicArrayList* scrollingMotionEventList = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;scrollingMotionEventListOfList[this-&gt;globals-&gt;processingMotionEventListIndex]);;
    
motionEventSize= scrollingMotionEventList-&gt;size();
    
pressedAlready= false;
    



        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
motionGestureEvent= dynamic_cast&lt;MotionGestureEvent*&gt;(scrollingMotionEventList-&gt;get(index));
    
motionGestureInput= motionGestureEvent-&gt;getMotionGesture();
    

                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;PRESSED)))
                        
                                    {
                                    this-&gt;globals-&gt;lastMotionGestureInput= motionGestureInput;
    
pressedAlready= true;
    

                                    }
                                
                             else 
                        if((dynamic_cast&lt;const void*&gt;(motionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    
                        if(pressedAlready)
                        
                                    {
                                    motionEventSize= index;
    
break;

                    

                                    }
                                
this-&gt;globals-&gt;lastScrollingMotionGestureInput= motionGestureInput;
    

                                    }
                                
}




        
                        for (
    int32_t index = 0;index &lt; motionEventSize; index++)
        {
scrollingMotionEventList-&gt;removeAt(int32_t(0));
    
}

}


    auto GD1SpecialAnimation::process() -&gt; void{

        try {
            this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;loop();
    

                        if(this-&gt;globals-&gt;processingMotionEventListIndex == 0)
                        
                                    {
                                    this-&gt;globals-&gt;processingMotionEventListIndex= 1;
    
this-&gt;globals-&gt;inUseMotionEventListIndex= 0;
    

                                    }
                                
                        else {
                            this-&gt;globals-&gt;processingMotionEventListIndex= 0;
    
this-&gt;globals-&gt;inUseMotionEventListIndex= 1;
    

                        }
                            

                        if(this-&gt;globals-&gt;processingScrollingMotionEventListIndex == 0)
                        
                                    {
                                    this-&gt;globals-&gt;processingScrollingMotionEventListIndex= 1;
    
this-&gt;globals-&gt;inUseScrollingMotionEventListIndex= 0;
    

                                    }
                                
                        else {
                            this-&gt;globals-&gt;processingScrollingMotionEventListIndex= 0;
    
this-&gt;globals-&gt;inUseScrollingMotionEventListIndex= 1;
    

                        }
                            
this-&gt;processMotionEvents();
    
this-&gt;gdNodes-&gt;process();
    
this-&gt;gdGlobalsSpecialAnimation-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
</xsl:text>
</xsl:template>

<xsl:template name="part149556">
<xsl:text>    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22250"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22387"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22424"/><xsl:text>]-&gt;process();
    

    int32_t size= 0;;
    

                        if(this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;TitleGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;TitleGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;TitleGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                

                        if(this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;objectArray != this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    size= this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;size();
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= (dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;get(index)));
    
gameLayer-&gt;process(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
gameLayer-&gt;animate(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
}


                                    }
                                
this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;lastStartTime= this-&gt;gameTickTimeDelayHelper-&gt;startTime;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}

}


    auto GD1SpecialAnimation::paint(Graphics* graphics, int32_t x, int32_t y) -&gt; void{

    BasicColorSetUtil* basicColorUtil = BasicColorSetUtil::getInstance();;
    
basicColorUtil-&gt;setBasicColorP3(graphics, BasicColorFactory::getInstance()-&gt;RED, BasicColorFactory::getInstance()-&gt;RED-&gt;intValue());
    
this-&gt;textObjectText1(x, y);
    
this-&gt;textObjectText2(x, y);
    
this-&gt;textObjectText4(x, y);
    
this-&gt;textObjectText5(x, y);
    
}


    auto GD1SpecialAnimation::textObjectText1(int32_t x, int32_t y) -&gt; void{

    int32_t TitleSize = this-&gt;globals-&gt;TitleRectangleList-&gt;size();;
    

                        if(TitleSize != 0)
                        
                                    {
                                    
    GDGameLayer* TitleGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;TitleGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD1GDObjectsFactory::Title* TitleGDobject = dynamic_cast&lt;GD1GDObjectsFactory::Title*&gt;(TitleGDGameLayer-&gt;gdObject);;
    

    int32_t TitleX = x +TitleGDobject-&gt;xP;;
    

    int32_t TitleY = y +TitleGDobject-&gt;yP;;
    

    Rectangle* TitleRectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(TitleX, TitleY), TitleGDobject-&gt;Width(this-&gt;globals-&gt;graphics), TitleGDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;TitleRectangleList, TitleRectangle));;
    

                                    }
                                
}


    auto GD1SpecialAnimation::textObjectText2(int32_t x, int32_t y) -&gt; void{

    int32_t Instruction2Size = this-&gt;globals-&gt;Instruction2RectangleList-&gt;size();;
    

                        if(Instruction2Size != 0)
                        
                                    {
                                    
    GDGameLayer* Instruction2GDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;get(int32_t(0)));;
    

    GD1GDObjectsFactory::Instruction2* Instruction2GDobject = dynamic_cast&lt;GD1GDObjectsFactory::Instruction2*&gt;(Instruction2GDGameLayer-&gt;gdObject);;
    

    int32_t Instruction2X = x +Instruction2GDobject-&gt;xP;;
    

    int32_t Instruction2Y = y +Instruction2GDobject-&gt;yP;;
    

    Rectangle* Instruction2Rectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(Instruction2X, Instruction2Y), Instruction2GDobject-&gt;Width(this-&gt;globals-&gt;graphics), Instruction2GDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction2RectangleList, Instruction2Rectangle));;
    

                                    }
                                
}


    auto GD1SpecialAnimation::textObjectText4(int32_t x, int32_t y) -&gt; void{

    int32_t Instruction1Size = this-&gt;globals-&gt;Instruction1RectangleList-&gt;size();;
    

                        if(Instruction1Size != 0)
                        
                                    {
                                    
    GDGameLayer* Instruction1GDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;get(int32_t(0)));;
    

    GD1GDObjectsFactory::Instruction1* Instruction1GDobject = dynamic_cast&lt;GD1GDObjectsFactory::Instruction1*&gt;(Instruction1GDGameLayer-&gt;gdObject);;
    

    int32_t Instruction1X = x +Instruction1GDobject-&gt;xP;;
    

    int32_t Instruction1Y = y +Instruction1GDobject-&gt;yP;;
    

    Rectangle* Instruction1Rectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(Instruction1X, Instruction1Y), Instruction1GDobject-&gt;Width(this-&gt;globals-&gt;graphics), Instruction1GDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction1RectangleList, Instruction1Rectangle));;
    

                                    }
                                
}


    auto GD1SpecialAnimation::textObjectText5(int32_t x, int32_t y) -&gt; void{

    int32_t Instruction1bSize = this-&gt;globals-&gt;Instruction1bRectangleList-&gt;size();;
    

                        if(Instruction1bSize != 0)
                        
                                    {
                                    
    GDGameLayer* Instruction1bGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD1GDObjectsFactory::Instruction1b* Instruction1bGDobject = dynamic_cast&lt;GD1GDObjectsFactory::Instruction1b*&gt;(Instruction1bGDGameLayer-&gt;gdObject);;
    

    int32_t Instruction1bX = x +Instruction1bGDobject-&gt;xP;;
    

    int32_t Instruction1bY = y +Instruction1bGDobject-&gt;yP;;
    

    Rectangle* Instruction1bRectangle = new Rectangle(this-&gt;pointFactory-&gt;createXY(Instruction1bX, Instruction1bY), Instruction1bGDobject-&gt;Width(this-&gt;globals-&gt;graphics), Instruction1bGDobject-&gt;Height(this-&gt;globals-&gt;graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction1bRectangleList, Instruction1bRectangle));;
    

                                    }
                                
}


    auto GD1SpecialAnimation::open() -&gt; void{
BasicMotionGesturesHandler::getInstance()-&gt;addListenerInterface(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
MovedMotionGesturesHandler::getInstance()-&gt;addListenerInterface(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
ScrolledMotionGesturesHandler::getInstance()-&gt;addListenerInterface(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
GDFormInputProcessor::getInstance()-&gt;open();
    
}


    auto GD1SpecialAnimation::close() -&gt; void{
GDFormInputProcessor::getInstance()-&gt;close();
    
MovedMotionGesturesHandler::getInstance()-&gt;removeListener(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
BasicMotionGesturesHandler::getInstance()-&gt;removeListener(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    
ScrolledMotionGesturesHandler::getInstance()-&gt;removeListener(this-&gt;globals-&gt;eventListenerInterfaceLastPoint);
    

    std::vector&lt;BasicArrayList*&gt; motionEventListOfList = this-&gt;globals-&gt;motionEventListOfList;;
</xsl:text>
</xsl:template>

<xsl:template name="part161719">
<xsl:text>    

    int32_t size = static_cast&lt;int32_t&gt;(motionEventListOfList.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

    BasicArrayList* motionEventList = motionEventListOfList[index];;
    
motionEventList-&gt;clear();
    
}

this-&gt;globals-&gt;lastMotionGestureInput= this-&gt;touchMotionGestureFactory-&gt;NO_MOTION;
    
}


                //@Throws(Exception.constructor)
            
    auto GD1SpecialAnimation::reinitInstances() -&gt; void{

                        if(!this-&gt;clear)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this-&gt;globals-&gt;reset();
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

    int32_t size= 0;;
    

    GDGameLayer* gameLayer;;
    
size= this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;TitleGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;TitleGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;TitleGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;TitleGDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;Instruction1GDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction1GDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;Instruction1GDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;Instruction2GDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction2GDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;Instruction2GDInstanceGDGameLayerList);
    
size= this-&gt;globals-&gt;Instruction1bGDInstanceGDGameLayerList-&gt;size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;Instruction1bGDInstanceGDGameLayerList-&gt;get(index));
    
gameLayer-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()-&gt;add(gameLayer);
    
gameLayer-&gt;gdObject-&gt;reset();
    
gameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
allBinaryGameLayerManager-&gt;insert(gameLayer);
    
}

this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;addAllList(this-&gt;globals-&gt;Instruction1bGDInstanceGDGameLayerList);
    
this-&gt;builder-&gt;build();
    
this-&gt;logUtil-&gt;putF("This layout should not be the highscore layout", this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;globals-&gt;highscoreSubmissionComplete= false;
    
this-&gt;clear= false;
    
}


    auto GD1SpecialAnimation::reset() -&gt; void{
this-&gt;clear= true;
    
GDFormInputProcessor::getInstance()-&gt;reset();
    
this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;BackgroundCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;TitleGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;TitleRectangleList-&gt;clear();
    
this-&gt;globals-&gt;TitleCacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Instruction1RectangleList-&gt;clear();
    
this-&gt;globals-&gt;Instruction1CacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Instruction2RectangleList-&gt;clear();
    
this-&gt;globals-&gt;Instruction2CacheGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;clear();
    
this-&gt;globals-&gt;Instruction1bRectangleList-&gt;clear();
    
this-&gt;globals-&gt;Instruction1bCacheGDGameLayerList-&gt;clear();
    
this-&gt;gdNodes-&gt;clear();
    
}


    auto GD1SpecialAnimation::getGlobals() -&gt; GDSceneGlobals*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;globals;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATION_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
