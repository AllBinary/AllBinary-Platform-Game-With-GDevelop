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
<xsl:when test="$index=0 and $partition=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12068"/>
</xsl:when>
<xsl:when test="$index=0 and $partition=1">
<xsl:call-template name="part14150"/>
<xsl:call-template name="part26222"/>
</xsl:when>
<xsl:when test="$index=1 and $partition=0">
<xsl:call-template name="part28304"/>
<xsl:call-template name="part40418"/>
</xsl:when>
<xsl:when test="$index=1 and $partition=1">
<xsl:call-template name="part42497"/>
<xsl:call-template name="part54611"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        










class GameGlobalsFactory;

class GD0LayoutUtil;
class GD0GDObjectsFactory;
class GD0SpecialAnimationGDResources;
class GD0SpecialAnimationGlobals;
class GD0SpecialAnimationImageResources;
class GDExtensionGDNodes;
class GDGameGlobals;
class GDGameSoftwareInfo;












class GDBehaviorUtil;



class PointFactory;

class SmallBasicColorCacheFactory;
class BasicColorUtil;

class GameTickDisplayInfoSingleton;






class StringUtil;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;


class NullUtil;
class ArrayUtil;


class SmallIntegerSingletonFactory;


class AbeClientInformationInterface;


class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0ExternalAction0GDNodes
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD0ExternalAction0GDNodes* getInstance();


            
    public: GD0ExternalAction0GDNodes();
        
    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: PointFactory* pointFactory;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationImageResources* imageResources;

    private: GD0SpecialAnimationGDResources* resources;

    private: AbeClientInformationInterface* abeClientInformation;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons = 1;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_H_COMPLETE
        









#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;
#endif












#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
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






#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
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


#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/action/GD0ExternalAction0GDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/ABToGBUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDResources.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/PathFindingBehavior.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerComposite.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/thread/PathFindingThreadPool.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;

      
#include &lt;org/allbinary/string/CommonPhoneStrings.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

</xsl:text>
</xsl:template>

<xsl:template name="part12068">
<xsl:text>      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //LayoutExternalAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>

GD0ExternalAction0GDNodes::GD0ExternalAction0GDNodes() : stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), pointFactory(PointFactory::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()), imageResources(GD0SpecialAnimationImageResources::getInstance()), resources(GD0SpecialAnimationGDResources::getInstance()), abeClientInformation(dynamic_cast&lt;AbeClientInformationInterface*&gt;(GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION)), scale(GD0LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2) {
        }
        decltype(GD0ExternalAction0GDNodes::instance) GD0ExternalAction0GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0ExternalAction0GDNodes::getInstance() -&gt; GD0ExternalAction0GDNodes* { static std::unique_ptr&lt;GD0ExternalAction0GDNodes&gt; value(new GD0ExternalAction0GDNodes()); return value.get(); }




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION0GDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part14150">
<xsl:text>/*objectsGroupsAsString=,,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        










class GameGlobalsFactory;

class GD0LayoutUtil;
class GD0GDObjectsFactory;
class GD0SpecialAnimationGDResources;
class GD0SpecialAnimationGlobals;
class GD0SpecialAnimationImageResources;
class GDExtensionGDNodes;
class GDGameGlobals;
class GDGameSoftwareInfo;












class GDBehaviorUtil;



class PointFactory;

class SmallBasicColorCacheFactory;
class BasicColorUtil;

class GameTickDisplayInfoSingleton;






class StringUtil;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;


class NullUtil;
class ArrayUtil;


class SmallIntegerSingletonFactory;


class AbeClientInformationInterface;


class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0ExternalAction1GDNodes
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD0ExternalAction1GDNodes* getInstance();


            
    public: GD0ExternalAction1GDNodes();
        
    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: PointFactory* pointFactory;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationImageResources* imageResources;

    private: GD0SpecialAnimationGDResources* resources;

    private: AbeClientInformationInterface* abeClientInformation;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons = 1;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_H_COMPLETE
        









#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;
#endif












#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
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






#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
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


#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/action/GD0ExternalAction1GDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/ABToGBUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDResources.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/PathFindingBehavior.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerComposite.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/thread/PathFindingThreadPool.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;

      
#include &lt;org/allbinary/string/CommonPhoneStrings.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

</xsl:text>
</xsl:template>

<xsl:template name="part26222">
<xsl:text>      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //LayoutExternalAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>

GD0ExternalAction1GDNodes::GD0ExternalAction1GDNodes() : stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), pointFactory(PointFactory::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()), imageResources(GD0SpecialAnimationImageResources::getInstance()), resources(GD0SpecialAnimationGDResources::getInstance()), abeClientInformation(dynamic_cast&lt;AbeClientInformationInterface*&gt;(GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION)), scale(GD0LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2) {
        }
        decltype(GD0ExternalAction1GDNodes::instance) GD0ExternalAction1GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0ExternalAction1GDNodes::getInstance() -&gt; GD0ExternalAction1GDNodes* { static std::unique_ptr&lt;GD0ExternalAction1GDNodes&gt; value(new GD0ExternalAction1GDNodes()); return value.get(); }




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD0EXTERNALACTION1GDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part28304">
<xsl:text>/*objectsGroupsAsString=,,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        







class GDConfig;


class GameGlobalsFactory;

class GD1LayoutUtil;
class GD1GDObjectsFactory;
class GD1SpecialAnimationGDResources;
class GD1SpecialAnimationGlobals;
class GD1SpecialAnimationImageResources;
class GDExtensionGDNodes;
class GDGameGlobals;
class GDGameSoftwareInfo;












class GDBehaviorUtil;



class PointFactory;

class SmallBasicColorCacheFactory;
class BasicColorUtil;

class GameTickDisplayInfoSingleton;






class StringUtil;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;


class NullUtil;
class ArrayUtil;


class SmallIntegerSingletonFactory;


class AbeClientInformationInterface;


class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalAction name=Title
class GD1ExternalAction0GDNodes
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD1ExternalAction0GDNodes* getInstance();


            
    public: GD1ExternalAction0GDNodes();
        
    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: PointFactory* pointFactory;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationImageResources* imageResources;

    private: GD1SpecialAnimationGDResources* resources;

    private: AbeClientInformationInterface* abeClientInformation;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_H_COMPLETE
        






#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif


#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;
#endif












#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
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






#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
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


#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/action/GD1ExternalAction0GDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/ABToGBUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDResources.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/PathFindingBehavior.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerComposite.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/thread/PathFindingThreadPool.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;

      
#include &lt;org/allbinary/string/CommonPhoneStrings.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part40418">
<xsl:text>
      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //LayoutExternalAction name=Title

GD1ExternalAction0GDNodes::GD1ExternalAction0GDNodes() : stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), pointFactory(PointFactory::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()), imageResources(GD1SpecialAnimationImageResources::getInstance()), resources(GD1SpecialAnimationGDResources::getInstance()), abeClientInformation(dynamic_cast&lt;AbeClientInformationInterface*&gt;(GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION)), scale(GD1LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2), scaleTouchButtons(GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0)) {
        }
        decltype(GD1ExternalAction0GDNodes::instance) GD1ExternalAction0GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1ExternalAction0GDNodes::getInstance() -&gt; GD1ExternalAction0GDNodes* { static std::unique_ptr&lt;GD1ExternalAction0GDNodes&gt; value(new GD1ExternalAction0GDNodes()); return value.get(); }




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION0GDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part42497">
<xsl:text>/*objectsGroupsAsString=,,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        







class GDConfig;


class GameGlobalsFactory;

class GD1LayoutUtil;
class GD1GDObjectsFactory;
class GD1SpecialAnimationGDResources;
class GD1SpecialAnimationGlobals;
class GD1SpecialAnimationImageResources;
class GDExtensionGDNodes;
class GDGameGlobals;
class GDGameSoftwareInfo;












class GDBehaviorUtil;



class PointFactory;

class SmallBasicColorCacheFactory;
class BasicColorUtil;

class GameTickDisplayInfoSingleton;






class StringUtil;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;


class NullUtil;
class ArrayUtil;


class SmallIntegerSingletonFactory;


class AbeClientInformationInterface;


class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutExternalAction name=Title
class GD1ExternalAction1GDNodes
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD1ExternalAction1GDNodes* getInstance();


            
    public: GD1ExternalAction1GDNodes();
        
    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: PointFactory* pointFactory;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationImageResources* imageResources;

    private: GD1SpecialAnimationGDResources* resources;

    private: AbeClientInformationInterface* abeClientInformation;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_H_COMPLETE
        






#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif


#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;
#endif












#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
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






#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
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


#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/node/action/GD1ExternalAction1GDNodes.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/ABToGBUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1GDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalsGDResources.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/GDStructure.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/PathFindingBehavior.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerComposite.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/thread/PathFindingThreadPool.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;

      
#include &lt;org/allbinary/string/CommonPhoneStrings.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part54611">
<xsl:text>
      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //LayoutExternalAction name=Title

GD1ExternalAction1GDNodes::GD1ExternalAction1GDNodes() : stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), pointFactory(PointFactory::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()), imageResources(GD1SpecialAnimationImageResources::getInstance()), resources(GD1SpecialAnimationGDResources::getInstance()), abeClientInformation(dynamic_cast&lt;AbeClientInformationInterface*&gt;(GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION)), scale(GD1LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2), scaleTouchButtons(GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0)) {
        }
        decltype(GD1ExternalAction1GDNodes::instance) GD1ExternalAction1GDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1ExternalAction1GDNodes::getInstance() -&gt; GD1ExternalAction1GDNodes* { static std::unique_ptr&lt;GD1ExternalAction1GDNodes&gt; value(new GD1ExternalAction1GDNodes()); return value.get(); }




        #endif //ORG_ALLBINARY_GAME_CANVAS_NODE_ACTION_GD1EXTERNALACTION1GDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
