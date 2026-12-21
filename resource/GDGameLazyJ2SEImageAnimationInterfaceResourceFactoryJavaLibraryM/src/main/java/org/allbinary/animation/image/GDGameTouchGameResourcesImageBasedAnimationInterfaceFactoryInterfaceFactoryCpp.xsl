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
<xsl:call-template name="part12068"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part15091"/>
<xsl:call-template name="part27240"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        











#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
class GD0LayoutUtil;
class GD0SpecialAnimationResources;
class OpenGLFeatureFactory;
class Features;
class GraphicsFeatureFactory;

class PointFactory;

class ImageCache;
class ImageCacheFactory;








template&lt;typename T1, typename T2&gt; class ABHashtable;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory: public BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    private: PointFactory* pointFactory;

    private: GD0SpecialAnimationResources* specialAnimationResources;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons = 1;

    private: const int32_t animationScale = 1;

public: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(ABHashtable&lt;Object*, Object*&gt;* hashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleHashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleArrayHashtable);

                //@Throws(Exception.constructor)
            
    public: void init(int32_t level);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void init(ImageCache* imageCache, int32_t level);

    public: bool isLoadingLevel(int32_t level);

    public: bool isFeature();

                //@Throws(Exception.constructor)
            
    private: void addRectangles();


};

            


        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE
        










#if __has_include(&lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/Features.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/image/ImageCache.h&gt;)
#include &lt;org/allbinary/image/ImageCache.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCacheFactory.h&gt;)
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;
#endif








#if __has_include(&lt;org/allbinary/util/ABHashtable.h&gt;)
#include &lt;org/allbinary/util/ABHashtable.h&gt;
#endif




        #endif
//@@ABSOURCE@@
/*instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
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
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/image/opengles/OpenGLImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/math/PrimitiveIntUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogFactory.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/media/ScaleProperties.h&gt;

      
#include &lt;org/allbinary/logic/StdUtil.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(ABHashtable&lt;Object*, Object*&gt;* hashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleHashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleArrayHashtable) : BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable), pointFactory(PointFactory::getInstance()), specialAnimationResources(GD0SpecialAnimationResources::getInstance()), scale(GD0LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -&gt; void{
this-&gt;init(ImageCacheFactory::getInstance(), level);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(ImageCache* imageCache, int32_t level) -&gt; void{

                        if(this-&gt;isInitialized())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
</xsl:text>
</xsl:template>

<xsl:template name="part12068">
<xsl:text>                        return ;

                                    }
                                

        try {
            
    int32_t NaN = 0;;
    

    int16_t angleIncrement = 1;;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
    
}


    auto GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(int32_t level) -&gt; bool{

                        if(level == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -&gt; bool{

    Features* features = Features::getInstance();;
    

    GraphicsFeatureFactory* graphicsFeatureFactory = GraphicsFeatureFactory::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

                        if(features-&gt;isFeature(graphicsFeatureFactory-&gt;IMAGE_GRAPHICS) &amp;&amp; features-&gt;isFeature(graphicsFeatureFactory-&gt;IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features-&gt;isDefault(openGLFeatureFactory-&gt;OPENGL) &amp;&amp; (features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_2D_AND_3D) || features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_3D)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addRectangles() -&gt; void{
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP</xsl:text>
</xsl:template>

<xsl:template name="part15091">
<xsl:text>/*instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        











#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
class GD1LayoutUtil;
class GD1SpecialAnimationResources;
class OpenGLFeatureFactory;
class Features;
class GraphicsFeatureFactory;

class PointFactory;

class ImageCache;
class ImageCacheFactory;








template&lt;typename T1, typename T2&gt; class ABHashtable;


class GDConfig;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory: public BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    private: PointFactory* pointFactory;

    private: GD1SpecialAnimationResources* specialAnimationResources;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons;

    private: const int32_t animationScale = 1;

public: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(ABHashtable&lt;Object*, Object*&gt;* hashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleHashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleArrayHashtable);

                //@Throws(Exception.constructor)
            
    public: void init(int32_t level);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void init(ImageCache* imageCache, int32_t level);

    public: bool isLoadingLevel(int32_t level);

    public: bool isFeature();

                //@Throws(Exception.constructor)
            
    private: void addRectangles();


};

            


        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE
        










#if __has_include(&lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/Features.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/image/ImageCache.h&gt;)
#include &lt;org/allbinary/image/ImageCache.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCacheFactory.h&gt;)
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;
#endif








#if __has_include(&lt;org/allbinary/util/ABHashtable.h&gt;)
#include &lt;org/allbinary/util/ABHashtable.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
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
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/image/opengles/OpenGLImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/math/PrimitiveIntUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogFactory.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/media/ScaleProperties.h&gt;

      
#include &lt;org/allbinary/logic/StdUtil.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(ABHashtable&lt;Object*, Object*&gt;* hashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleHashtable, ABHashtable&lt;Object*, Object*&gt;* rectangleArrayHashtable) : BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable), pointFactory(PointFactory::getInstance()), specialAnimationResources(GD1SpecialAnimationResources::getInstance()), scale(GD1LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2), scaleTouchButtons(GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0)){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -&gt; void{
this-&gt;init(ImageCacheFactory::getInstance(), level);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(ImageCache* imageCache, int32_t level) -&gt; void{

                        if(this-&gt;isInitialized())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part27240">
<xsl:text>                        
                        
                        return ;

                                    }
                                

        try {
            
    int32_t NaN = 0;;
    

    int16_t angleIncrement = 1;;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
    
}


    auto GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(int32_t level) -&gt; bool{

                        if(level == 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -&gt; bool{

    Features* features = Features::getInstance();;
    

    GraphicsFeatureFactory* graphicsFeatureFactory = GraphicsFeatureFactory::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

                        if(features-&gt;isFeature(graphicsFeatureFactory-&gt;IMAGE_GRAPHICS) &amp;&amp; features-&gt;isFeature(graphicsFeatureFactory-&gt;IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features-&gt;isDefault(openGLFeatureFactory-&gt;OPENGL) &amp;&amp; (features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_2D_AND_3D) || features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_3D)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addRectangles() -&gt; void{
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMETOUCHGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
