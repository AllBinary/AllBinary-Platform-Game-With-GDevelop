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
<xsl:call-template name="part0"/>
<xsl:call-template name="part12072"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        


class GDConfig;
class GDUtil;
class AnimationBehavior;







class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

class GDExtensionGDNodes;










class PointFactory;

class BasicColor;
class BasicColorUtil;
class SmallBasicColorCacheFactory;







class Features;
class OpenGLFeatureFactory;
class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h") &amp;&amp; __has_include("GDGlobalSpecialAnimationResources.h")
#include "GDGlobalSpecialAnimationResources.h"
#else
class GDGlobalSpecialAnimationResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGlobalsGDResources: public SpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GDGlobalsGDResources* getInstanceOrCreate();

    public: static GDGlobalsGDResources* getInstance();

    private: BasicColorUtil* basicColorUtil;

    private: PointFactory* pointFactory;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GDGlobalSpecialAnimationResources* specialAnimationResources;

    private: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* animationInterfaceFactoryInterfaceFactory;

private: GDGlobalsGDResources();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_H_COMPLETE
        

#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif







#if __has_include(&lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif










#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif







#if __has_include(&lt;org/allbinary/game/configuration/feature/Features.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGlobalsGDResources.h"
        
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/NullAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/RotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBase.h&gt;

      
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h"
#elif __has_include("GDGlobalSpecialAnimationResources.h")
#include "GDGlobalSpecialAnimationResources.h"
#endif

decltype(GDGlobalsGDResources::instance) GDGlobalsGDResources::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GDGlobalsGDResources::getInstanceOrCreate() -&gt; GDGlobalsGDResources*{

                        if(GDGlobalsGDResources::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GDGlobalsGDResources::instance= new GDGlobalsGDResources();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GDGlobalsGDResources*&gt;(GDGlobalsGDResources::instance);
}


    auto GDGlobalsGDResources::getInstance() -&gt; GDGlobalsGDResources*{
</xsl:text>
</xsl:template>

<xsl:template name="part12072">
<xsl:text>


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GDGlobalsGDResources*&gt;(GDGlobalsGDResources::instance);
}


GDGlobalsGDResources::GDGlobalsGDResources() : SpecialAnimation(AnimationBehavior::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), pointFactory(PointFactory::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), specialAnimationResources(GDGlobalSpecialAnimationResources::getInstance()), animationInterfaceFactoryInterfaceFactory(new GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    Features* features = Features::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

    bool isThreed = false;;
    

                        if(features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_2D_AND_3D) || features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_3D))
                        
                                    {
                                    isThreed= true;
    

                                    }
                                
this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;init( -1);
    

    float scale = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    int32_t colorAsInt = 0;;
    

    BasicColor* basicColor;;
    

    int32_t size = 0;;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSGDRESOURCES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
