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
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12069"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part16996"/>
<xsl:call-template name="part29116"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GameGlobalsFactory;
class GDExtensionGDNodes;




class GroupLayerManagerListener;

class BaseGDNodeStats;

class GDNodes;
class GDNodeStatsFactory;
class GDNodeUtil;




class SmallBasicColorCacheFactory;
class BasicColorUtil;
class GameTickDisplayInfoSingleton;

class TouchScreenFactory;
class TouchMotionGestureFactory;

class RectangleCollisionUtil;




class StringUtil;

class NullUtil;
class SmallIntegerSingletonFactory;


class GameTickTimeDelayHelperFactory;
class GameTickTimeDelayHelper;
class ArrayUtil;




class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalCondition name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationExternalConditionGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD0SpecialAnimationExternalConditionGDNodes* getInstance();

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: RectangleCollisionUtil* rectangleCollisionUtil;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: TouchScreenFactory* touchScreenFactory;

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GroupLayerManagerListener* groupLayerManagerListener;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDNodes* gdNodes;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationImageResources* imageResources;

private: GD0SpecialAnimationExternalConditionGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;)
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodes.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;)
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/math/RectangleCollisionUtil.h&gt;)
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationExternalConditionGDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12069">
<xsl:text>
      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/logic/system/os/GenericOperatingSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/os/OperatingSystemFactory.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/thread/NullRunnable.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
//LayoutExternalCondition name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationExternalConditionGDNodes::instance) GD0SpecialAnimationExternalConditionGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0SpecialAnimationExternalConditionGDNodes::getInstance() -&gt; GD0SpecialAnimationExternalConditionGDNodes* { static std::unique_ptr&lt;GD0SpecialAnimationExternalConditionGDNodes&gt; value(new GD0SpecialAnimationExternalConditionGDNodes()); return value.get(); }


GD0SpecialAnimationExternalConditionGDNodes::GD0SpecialAnimationExternalConditionGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), touchScreenFactory(TouchScreenFactory::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), groupLayerManagerListener(GroupLayerManagerListener::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdNodes(GDNodeUtil::getInstance()-&gt;getOrCreateInstance(int32_t(0))), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()), imageResources(GD0SpecialAnimationImageResources::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONEXTERNALCONDITIONGDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part16996">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GameGlobalsFactory;
class GDExtensionGDNodes;




class GroupLayerManagerListener;

class BaseGDNodeStats;

class GDNodes;
class GDNodeStatsFactory;
class GDNodeUtil;




class SmallBasicColorCacheFactory;
class BasicColorUtil;
class GameTickDisplayInfoSingleton;

class TouchScreenFactory;
class TouchMotionGestureFactory;

class RectangleCollisionUtil;




class StringUtil;

class NullUtil;
class SmallIntegerSingletonFactory;


class GameTickTimeDelayHelperFactory;
class GameTickTimeDelayHelper;
class ArrayUtil;




class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalCondition name=Title
class GD1SpecialAnimationExternalConditionGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD1SpecialAnimationExternalConditionGDNodes* getInstance();

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: RectangleCollisionUtil* rectangleCollisionUtil;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: TouchScreenFactory* touchScreenFactory;

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GroupLayerManagerListener* groupLayerManagerListener;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDNodes* gdNodes;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationImageResources* imageResources;

private: GD1SpecialAnimationExternalConditionGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;)
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodes.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;)
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/math/RectangleCollisionUtil.h&gt;)
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationExternalConditionGDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part29116">
<xsl:text>
      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/logic/system/os/GenericOperatingSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/os/OperatingSystemFactory.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/thread/NullRunnable.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
//LayoutExternalCondition name=Title
decltype(GD1SpecialAnimationExternalConditionGDNodes::instance) GD1SpecialAnimationExternalConditionGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1SpecialAnimationExternalConditionGDNodes::getInstance() -&gt; GD1SpecialAnimationExternalConditionGDNodes* { static std::unique_ptr&lt;GD1SpecialAnimationExternalConditionGDNodes&gt; value(new GD1SpecialAnimationExternalConditionGDNodes()); return value.get(); }


GD1SpecialAnimationExternalConditionGDNodes::GD1SpecialAnimationExternalConditionGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), touchScreenFactory(TouchScreenFactory::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), groupLayerManagerListener(GroupLayerManagerListener::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdNodes(GDNodeUtil::getInstance()-&gt;getOrCreateInstance(1)), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()), imageResources(GD1SpecialAnimationImageResources::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONEXTERNALCONDITIONGDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
