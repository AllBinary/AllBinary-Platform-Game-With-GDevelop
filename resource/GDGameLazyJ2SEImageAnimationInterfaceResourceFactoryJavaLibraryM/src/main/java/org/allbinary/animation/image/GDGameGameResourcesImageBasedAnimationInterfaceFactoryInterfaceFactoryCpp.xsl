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
<xsl:call-template name="part12101"/>
<xsl:call-template name="part24178"/>
<xsl:call-template name="part36278"/>
<xsl:call-template name="part48507"/>
<xsl:call-template name="part60668"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part70300"/>
<xsl:call-template name="part82474"/>
<xsl:call-template name="part94550"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class Image;

class AnimationBehaviorFactory;
class AnimationInterfaceFactoryInterface;
class AnimationInterfaceFactoryInterfaceComposite;
class BaseAnimationInterfaceFactoryInterfaceComposite;
class IndexedAnimationBehaviorFactory;


class BasicAnimationInterfaceFactoryInterface;


#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
class LazyImageRotationAnimationFactory;
class AllBinaryJ2SEImageRotationAnimationFactory;

class CustomTextAnimationFactory;

class GD0LayoutUtil;
class GD0SpecialAnimationResources;
class ResourceLoadingLevelFactory;
class OpenGLFeatureFactory;
class Features;
class GraphicsFeatureFactory;

class PointFactory;
class Rectangle;
class GameTickDisplayInfoSingleton;
class ImageCache;
class ImageCacheFactory;





class StringUtil;
class ScaleProperties;
class StdUtil;




















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h") &amp;&amp; __has_include("GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#else
class GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
#endif
#if !__has_include("org/allbinary/animation/image/BackgroundLayerInfo.h") &amp;&amp; __has_include("BackgroundLayerInfo.h")
#include "BackgroundLayerInfo.h"
#else
class BackgroundLayerInfo;
#endif
#if !__has_include("org/allbinary/animation/image/LeftLayerInfo.h") &amp;&amp; __has_include("LeftLayerInfo.h")
#include "LeftLayerInfo.h"
#else
class LeftLayerInfo;
#endif
#if !__has_include("org/allbinary/animation/image/FireLayerInfo.h") &amp;&amp; __has_include("FireLayerInfo.h")
#include "FireLayerInfo.h"
#else
class FireLayerInfo;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory: public BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    private: StringUtil* stringUtil;

    private: PointFactory* pointFactory;

    private: GD0SpecialAnimationResources* specialAnimationResources;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons = 1;

    private: const int32_t animationScale = 1;

public: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();

                //@Throws(Exception.constructor)
            
    public: void init(int32_t level);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void init(ImageCache* imageCache, int32_t level);

    public: const int32_t NaN = 0;

    private: const int16_t angleIncrement = 1;

    private: std::vector&lt;int32_t&gt; sequenceArray;

                //@Throws(Exception.constructor)
            
    private: void addInvader1SpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addInvader2SpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addInvader3SpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addShipSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addBackgroundSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addBulletSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addLeftSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addRightSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addFireSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addScoreTEXTTextObjectAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addScoreNUMTextObjectAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addUFOSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addBombSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addCountTextObjectAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addBombTextNUMTextObjectAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addBaseSpriteAnimations(ImageCache* imageCache);

    public: bool isLoadingLevel(int32_t level);

    public: bool isFeature();

                //@Throws(Exception.constructor)
            
    private: void addRectangles();


};

            


        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Image.h&gt;)
#include &lt;javax/microedition/lcdui/Image.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;)
#include &lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/resource/ResourceLoadingLevelFactory.h&gt;)
#include &lt;org/allbinary/game/resource/ResourceLoadingLevelFactory.h&gt;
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
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCache.h&gt;)
#include &lt;org/allbinary/image/ImageCache.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCacheFactory.h&gt;)
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;
#endif





#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/ScaleProperties.h&gt;)
#include &lt;org/allbinary/media/ScaleProperties.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/StdUtil.h&gt;)
#include &lt;org/allbinary/logic/StdUtil.h&gt;
#endif




#if __has_include("org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/image/BackgroundLayerInfo.h")
#include "org/allbinary/animation/image/BackgroundLayerInfo.h"
#endif
#if __has_include("org/allbinary/animation/image/LeftLayerInfo.h")
#include "org/allbinary/animation/image/LeftLayerInfo.h"
#endif
#if __has_include("org/allbinary/animation/image/FireLayerInfo.h")
#include "org/allbinary/animation/image/FireLayerInfo.h"
#endif

        #endif
//@@ABSOURCE@@
/*instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12101">
<xsl:text>#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/compound/ScrollBarAnimationInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/mapping/InputToGameKeyMapping.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;string&gt;
#include &lt;type_traits&gt;
#include &lt;vector&gt;
template&lt;class T, class A&gt; static bool cppDesktopNull(const std::vector&lt;T,A&gt;&amp; value) { return value.empty(); }
template&lt;class T&gt; static bool cppDesktopNull(const T&amp; value) {
    if constexpr (std::is_same_v&lt;T, std::string&gt;) return value.empty();
    else if constexpr (std::is_pointer_v&lt;T&gt;) return value == nullptr;
    else return false;
}


            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;javax/microedition/lcdui/Font.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/NullRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;

      
#include &lt;org/allbinary/game/resource/ResourceLoadingLevelFactory.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/math/PrimitiveIntUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogFactory.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/media/ScaleProperties.h&gt;

      
#include &lt;org/allbinary/logic/StdUtil.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#elif __has_include("GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/image/BackgroundLayerInfo.h")
#include "org/allbinary/animation/image/BackgroundLayerInfo.h"
#elif __has_include("BackgroundLayerInfo.h")
#include "BackgroundLayerInfo.h"
#endif
#if __has_include("org/allbinary/animation/image/LeftLayerInfo.h")
#include "org/allbinary/animation/image/LeftLayerInfo.h"
#elif __has_include("LeftLayerInfo.h")
#include "LeftLayerInfo.h"
#endif
#if __has_include("org/allbinary/animation/image/FireLayerInfo.h")
#include "org/allbinary/animation/image/FireLayerInfo.h"
#elif __has_include("FireLayerInfo.h")
#include "FireLayerInfo.h"
#endif


GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil::getInstance()-&gt;createHashtable(), StdUtil::getInstance()-&gt;createHashtable(), StdUtil::getInstance()-&gt;createHashtable()), stringUtil(StringUtil::getInstance()), pointFactory(PointFactory::getInstance()), specialAnimationResources(GD0SpecialAnimationResources::getInstance()), scale(GD0LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2), sequenceArray({ -1}){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -&gt; void{
this-&gt;init(ImageCacheFactory::getInstance(), level);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(ImageCache* imageCache, int32_t level) -&gt; void{

                        if(this-&gt;isInitialized())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

        try {
            
    GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();;
    
this-&gt;addInvader1SpriteAnimations(imageCache);
    
this-&gt;addInvader2SpriteAnimations(imageCache);
    
this-&gt;addInvader3SpriteAnimations(imageCache);
    
this-&gt;addShipSpriteAnimations(imageCache);
    
this-&gt;addBackgroundSpriteAnimations(imageCache);
    
this-&gt;addBulletSpriteAnimations(imageCache);
    
this-&gt;addLeftSpriteAnimations(imageCache);
    
this-&gt;addRightSpriteAnimations(imageCache);
    
this-&gt;addFireSpriteAnimations(imageCache);
    
this-&gt;addScoreTEXTTextObjectAnimations(imageCache);
    
this-&gt;addScoreNUMTextObjectAnimations(imageCache);
    
this-&gt;addUFOSpriteAnimations(imageCache);
    
this-&gt;addBombSpriteAnimations(imageCache);
    
this-&gt;addCountTextObjectAnimations(imageCache);
    
this-&gt;addBombTextNUMTextObjectAnimations(imageCache);
    
this-&gt;addBaseSpriteAnimations(imageCache);
    
(new GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this-&gt;getHashtable(), this-&gt;getRectangleHashtable(), this-&gt;getRectangleArrayOfArraysHashtable()))-&gt;init( -1);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addInvader1SpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; Invader1ImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;INVADER1_IMAGE_ARRAY_NAME));;
    

                        if(Invader1ImageArray.empty())
                        
                                    {
                                    


                            throw Exception("Invader1ImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("Invader1ImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            
</xsl:text>
</xsl:template>

<xsl:template name="part24178">
<xsl:text>
    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Invader1AnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, int32_t(0), new AllBinaryJ2SEImageRotationAnimationFactory(Invader1ImageArray[0], Invader1ImageArray[0]-&gt;getWidth(), Invader1ImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory( -1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INVADER1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Invader1AnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INVADER1_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Invader1ProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* Invader1LayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), Invader1ImageArray[0]-&gt;getHeight(), Invader1ImageArray[0]-&gt;getHeight());;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;INVADER1_RECTANGLE_NAME, Invader1LayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addInvader2SpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; Invader2ImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;INVADER2_IMAGE_ARRAY_NAME));;
    

                        if(Invader2ImageArray.empty())
                        
                                    {
                                    


                            throw Exception("Invader2ImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("Invader2ImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Invader2AnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 1, new AllBinaryJ2SEImageRotationAnimationFactory(Invader2ImageArray[0], Invader2ImageArray[0]-&gt;getWidth(), Invader2ImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INVADER2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Invader2AnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INVADER2_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Invader2ProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* Invader2LayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), Invader2ImageArray[0]-&gt;getHeight(), Invader2ImageArray[0]-&gt;getHeight());;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;INVADER2_RECTANGLE_NAME, Invader2LayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* Invader21CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((48 -0) *hackScale)), static_cast&lt;int32_t&gt;(((48 -0) *hackScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= Invader21CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INVADER2_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addInvader3SpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; Invader3ImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;INVADER3_IMAGE_ARRAY_NAME));;
    

                        if(Invader3ImageArray.empty())
                        
                                    {
                                    


                            throw Exception("Invader3ImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("Invader3ImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Invader3AnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 2, new AllBinaryJ2SEImageRotationAnimationFactory(Invader3ImageArray[0], Invader3ImageArray[0]-&gt;getWidth(), Invader3ImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INVADER3_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Invader3AnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INVADER3_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Invader3ProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* Invader3LayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), Invader3ImageArray[0]-&gt;getHeight(), Invader3ImageArray[0]-&gt;getHeight());;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;INVADER3_RECTANGLE_NAME, Invader3LayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* Invader31CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((48 -0) *hackScale)), static_cast&lt;int32_t&gt;(((48 -0) *hackScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= Invader31CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INVADER3_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addShipSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; ShipImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;SHIP_IMAGE_ARRAY_NAME));;
    

                        if(ShipImageArray.empty())
                        
                                    {
                                    


                            throw Exception("ShipImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("ShipImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; ShipAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 3, new AllBinaryJ2SEImageRotationAnimationFactory(ShipImageArray[0], ShipImageArray[0]-&gt;getWidth(), ShipImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; ShipProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;SHIP_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(ShipAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;SHIP_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(ShipProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* ShipLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), ShipImageArray[0]-&gt;getWidth(), ShipImageArray[0]-&gt;getHeight());;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;SHIP_RECTANGLE_NAME, ShipLayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addBackgroundSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; BackgroundImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;BACKGROUND_IMAGE_ARRAY_NAME));;
    

                        if(BackgroundImageArray.empty())
                        
                                    {
                                    


                            throw Exception("BackgroundImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("BackgroundImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BackgroundAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    [&amp;]() {
    static thread_local GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public LazyImageRotationAnimationFactory {
    public:
    using LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory;
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* outer = anonymousOuter0;

    public: void setInitialScale(ScaleProperties* scaleProperties){

    ScaleProperties* scaleProperties1 = new ScaleProperties();;
</xsl:text>
</xsl:template>

<xsl:template name="part36278">
<xsl:text>    
scaleProperties1-&gt;shouldScale= scaleProperties-&gt;shouldScale;
    
scaleProperties1-&gt;scaleX= scaleProperties-&gt;scaleX *116 /100;
    
scaleProperties1-&gt;scaleY= scaleProperties-&gt;scaleY *116 /100;
    
scaleProperties1-&gt;scaleWidth= scaleProperties-&gt;scaleWidth *116 /100;
    
scaleProperties1-&gt;scaleHeight= scaleProperties-&gt;scaleHeight *116 /100;
    
BaseResourceAnimationInterfaceFactoryInterfaceFactory::setInitialScale(scaleProperties1);
    
}

    };
    return new Anonymous0(1, 4, new AllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0]-&gt;getWidth(), BackgroundImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true));
}()
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BACKGROUND_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* BackgroundLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), 1000, 600);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float autoScale = 1.0;;
    

    float newX = (BackgroundLayerInfo-&gt;getWidth() *1.44 -BackgroundLayerInfo-&gt;getWidth()) /2;;
    

    float newY = (BackgroundLayerInfo-&gt;getHeight() *1.44 -BackgroundLayerInfo-&gt;getHeight()) /2;;
    

    Rectangle* BackgroundRotationCollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((newX *3 *autoScale)), static_cast&lt;int32_t&gt;((newY *3 *autoScale))), static_cast&lt;int32_t&gt;((BackgroundLayerInfo-&gt;getWidth() *3 *autoScale)), static_cast&lt;int32_t&gt;((BackgroundLayerInfo-&gt;getHeight() *3 *autoScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= BackgroundRotationCollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addBulletSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; BulletImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;BULLET_IMAGE_ARRAY_NAME));;
    

                        if(BulletImageArray.empty())
                        
                                    {
                                    


                            throw Exception("BulletImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("BulletImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BulletAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 5, new AllBinaryJ2SEImageRotationAnimationFactory(BulletImageArray[0], BulletImageArray[0]-&gt;getWidth(), BulletImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BulletProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BULLET_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BulletAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BULLET_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BulletProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* BulletLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), BulletImageArray[0]-&gt;getHeight(), BulletImageArray[0]-&gt;getHeight());;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;BULLET_RECTANGLE_NAME, BulletLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* Bullet1CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((8 -0) *hackScale)), static_cast&lt;int32_t&gt;(((8 -0) *hackScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= Bullet1CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BULLET_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addLeftSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; LeftImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;LEFT_IMAGE_ARRAY_NAME));;
    

                        if(LeftImageArray.empty())
                        
                                    {
                                    


                            throw Exception("LeftImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("LeftImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; LeftAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 6, new AllBinaryJ2SEImageRotationAnimationFactory(LeftImageArray[0], LeftImageArray[0]-&gt;getWidth(), LeftImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; LeftProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;LEFT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(LeftAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;LEFT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(LeftProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* LeftLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), 128, 128);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;LEFT_RECTANGLE_NAME, LeftLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float autoScale = 1.0;;
    

    float newX = (LeftLayerInfo-&gt;getWidth() *1.44 -LeftLayerInfo-&gt;getWidth()) /2;;
    

    float newY = (LeftLayerInfo-&gt;getHeight() *1.44 -LeftLayerInfo-&gt;getHeight()) /2;;
    

    Rectangle* LeftRotationCollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((newX *3 *autoScale)), static_cast&lt;int32_t&gt;((newY *3 *autoScale))), static_cast&lt;int32_t&gt;((LeftLayerInfo-&gt;getWidth() *3 *autoScale)), static_cast&lt;int32_t&gt;((LeftLayerInfo-&gt;getHeight() *3 *autoScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= LeftRotationCollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;LEFT_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addRightSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; RightImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;RIGHT_IMAGE_ARRAY_NAME));;
    

                        if(RightImageArray.empty())
                        
                                    {
                                    


                            throw Exception("RightImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("RightImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; RightAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 7, new AllBinaryJ2SEImageRotationAnimationFactory(RightImageArray[0], RightImageArray[0]-&gt;getWidth(), RightImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; RightProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;RIGHT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(RightAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;RIGHT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(RightProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* RightLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), 128, 128);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;RIGHT_RECTANGLE_NAME, RightLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* Right1CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((512 -0) *hackScale)), static_cast&lt;int32_t&gt;(((512 -0) *hackScale)));;
</xsl:text>
</xsl:template>

<xsl:template name="part48507">
<xsl:text>    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= Right1CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;RIGHT_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addFireSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; FireImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;FIRE_IMAGE_ARRAY_NAME));;
    

                        if(FireImageArray.empty())
                        
                                    {
                                    


                            throw Exception("FireImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("FireImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; FireAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 8, new AllBinaryJ2SEImageRotationAnimationFactory(FireImageArray[0], FireImageArray[0]-&gt;getWidth(), FireImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; FireProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;FIRE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(FireAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;FIRE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(FireProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* FireLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), 128, 128);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;FIRE_RECTANGLE_NAME, FireLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float autoScale = 1.0;;
    

    float newX = (FireLayerInfo-&gt;getWidth() *1.44 -FireLayerInfo-&gt;getWidth()) /2;;
    

    float newY = (FireLayerInfo-&gt;getHeight() *1.44 -FireLayerInfo-&gt;getHeight()) /2;;
    

    Rectangle* FireRotationCollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((newX *3 *autoScale)), static_cast&lt;int32_t&gt;((newY *3 *autoScale))), static_cast&lt;int32_t&gt;((FireLayerInfo-&gt;getWidth() *3 *autoScale)), static_cast&lt;int32_t&gt;((FireLayerInfo-&gt;getHeight() *3 *autoScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= FireRotationCollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;FIRE_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addScoreTEXTTextObjectAnimations(ImageCache* imageCache) -&gt; void{

    int32_t ScoreTEXTTextAnimationSize = (20 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; ScoreTEXTAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("SCORE:", ScoreTEXTTextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;SCORETEXT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(ScoreTEXTAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;SCORETEXT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* ScoreTEXTLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), ScoreTEXTTextAnimationSize *(12 -1), ScoreTEXTTextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;SCORETEXT_RECTANGLE_NAME, ScoreTEXTLayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addScoreNUMTextObjectAnimations(ImageCache* imageCache) -&gt; void{

    int32_t ScoreNUMTextAnimationSize = (20 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; ScoreNUMAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("00000", ScoreNUMTextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;SCORENUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(ScoreNUMAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;SCORENUM_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* ScoreNUMLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), ScoreNUMTextAnimationSize *(12 -1), ScoreNUMTextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;SCORENUM_RECTANGLE_NAME, ScoreNUMLayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addUFOSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; UFOImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;UFO_IMAGE_ARRAY_NAME));;
    

                        if(UFOImageArray.empty())
                        
                                    {
                                    


                            throw Exception("UFOImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("UFOImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; UFOAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 11, new AllBinaryJ2SEImageRotationAnimationFactory(UFOImageArray[0], UFOImageArray[0]-&gt;getWidth(), UFOImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; UFOProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;UFO_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(UFOAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;UFO_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(UFOProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* UFOLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), UFOImageArray[0]-&gt;getHeight(), UFOImageArray[0]-&gt;getHeight());;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;UFO_RECTANGLE_NAME, UFOLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* UFO1CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((64 -0) *hackScale)), static_cast&lt;int32_t&gt;(((64 -0) *hackScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= UFO1CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;UFO_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addBombSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; BombImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;BOMB_IMAGE_ARRAY_NAME));;
    

                        if(BombImageArray.empty())
                        
                                    {
                                    


                            throw Exception("BombImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("BombImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BombAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 12, new AllBinaryJ2SEImageRotationAnimationFactory(BombImageArray[0], BombImageArray[0]-&gt;getWidth(), BombImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BombProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BOMB_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BombAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BOMB_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BombProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* BombLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), BombImageArray[0]-&gt;getHeight(), BombImageArray[0]-&gt;getHeight());;
</xsl:text>
</xsl:template>

<xsl:template name="part60668">
<xsl:text>    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;BOMB_RECTANGLE_NAME, BombLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* Bomb1CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((16 -0) *hackScale)), static_cast&lt;int32_t&gt;(((16 -0) *hackScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= Bomb1CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BOMB_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addCountTextObjectAnimations(ImageCache* imageCache) -&gt; void{

    int32_t CountTextAnimationSize = (20 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; CountAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("24", CountTextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; CountProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;COUNT_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(CountAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;COUNT_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(CountProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* CountLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), CountTextAnimationSize *(12 -1), CountTextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;COUNT_RECTANGLE_NAME, CountLayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addBombTextNUMTextObjectAnimations(ImageCache* imageCache) -&gt; void{

    int32_t BombTextNUMTextAnimationSize = (20 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BombTextNUMAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("Text", BombTextNUMTextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BOMBTEXTNUM_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BombTextNUMAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* BombTextNUMLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), BombTextNUMTextAnimationSize *(12 -1), BombTextNUMTextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;BOMBTEXTNUM_RECTANGLE_NAME, BombTextNUMLayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addBaseSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; BaseImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;BASE_IMAGE_ARRAY_NAME));;
    

                        if(BaseImageArray.empty())
                        
                                    {
                                    


                            throw Exception("BaseImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("BaseImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BaseAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new LazyImageRotationAnimationFactory(1, 15, new AllBinaryJ2SEImageRotationAnimationFactory(BaseImageArray[0], BaseImageArray[0]-&gt;getWidth(), BaseImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true))
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BaseProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BASE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BaseAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BASE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BaseProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* BaseLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), BaseImageArray[0]-&gt;getHeight(), BaseImageArray[0]-&gt;getHeight());;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;BASE_RECTANGLE_NAME, BaseLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* Base1CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((5 -0) *hackScale)), static_cast&lt;int32_t&gt;(((8 -0) *hackScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= Base1CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BASE_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(int32_t level) -&gt; bool{

                        if(level == ResourceLoadingLevelFactory::getInstance()-&gt;LOAD_GAME-&gt;getLevel())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level);;

                        }
                            
}


    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -&gt; bool{

    Features* features = Features::getInstance();;
    

                        if(features-&gt;isFeature(GraphicsFeatureFactory::getInstance()-&gt;IMAGE_GRAPHICS) &amp;&amp; features-&gt;isFeature(GraphicsFeatureFactory::getInstance()-&gt;IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features-&gt;isDefault(OpenGLFeatureFactory::getInstance()-&gt;OPENGL))
                        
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
            
    auto GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addRectangles() -&gt; void{
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD0GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP</xsl:text>
</xsl:template>

<xsl:template name="part70300">
<xsl:text>/*instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class Image;

class AnimationBehaviorFactory;
class AnimationInterfaceFactoryInterface;
class AnimationInterfaceFactoryInterfaceComposite;
class BaseAnimationInterfaceFactoryInterfaceComposite;
class IndexedAnimationBehaviorFactory;


class BasicAnimationInterfaceFactoryInterface;


#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
class LazyImageRotationAnimationFactory;
class AllBinaryJ2SEImageRotationAnimationFactory;

class CustomTextAnimationFactory;

class GD1LayoutUtil;
class GD1SpecialAnimationResources;
class ResourceLoadingLevelFactory;
class OpenGLFeatureFactory;
class Features;
class GraphicsFeatureFactory;

class PointFactory;
class Rectangle;
class GameTickDisplayInfoSingleton;
class ImageCache;
class ImageCacheFactory;





class StringUtil;
class ScaleProperties;
class StdUtil;



class GDConfig;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h") &amp;&amp; __has_include("GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#else
class GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory: public BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    private: StringUtil* stringUtil;

    private: PointFactory* pointFactory;

    private: GD1SpecialAnimationResources* specialAnimationResources;

    private: const float scale;

    private: const float halfScale;

    private: const float scaleTouchButtons;

    private: const int32_t animationScale = 1;

public: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();

                //@Throws(Exception.constructor)
            
    public: void init(int32_t level);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void init(ImageCache* imageCache, int32_t level);

    public: const int32_t NaN = 0;

    private: const int16_t angleIncrement = 1;

    private: std::vector&lt;int32_t&gt; sequenceArray;

                //@Throws(Exception.constructor)
            
    private: void addBackgroundSpriteAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addTitleTextObjectAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addInstruction1TextObjectAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addInstruction2TextObjectAnimations(ImageCache* imageCache);

                //@Throws(Exception.constructor)
            
    private: void addInstruction1bTextObjectAnimations(ImageCache* imageCache);

    public: bool isLoadingLevel(int32_t level);

    public: bool isFeature();

                //@Throws(Exception.constructor)
            
    private: void addRectangles();


};

            


        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Image.h&gt;)
#include &lt;javax/microedition/lcdui/Image.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;)
#include &lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/resource/ResourceLoadingLevelFactory.h&gt;)
#include &lt;org/allbinary/game/resource/ResourceLoadingLevelFactory.h&gt;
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
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCache.h&gt;)
#include &lt;org/allbinary/image/ImageCache.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCacheFactory.h&gt;)
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;
#endif





#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/ScaleProperties.h&gt;)
#include &lt;org/allbinary/media/ScaleProperties.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/StdUtil.h&gt;)
#include &lt;org/allbinary/logic/StdUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include("org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif

        #endif
//@@ABSOURCE@@
/*instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/compound/ScrollBarAnimationInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/mapping/InputToGameKeyMapping.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part82474">
<xsl:text>#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;string&gt;
#include &lt;type_traits&gt;
#include &lt;vector&gt;
template&lt;class T, class A&gt; static bool cppDesktopNull(const std::vector&lt;T,A&gt;&amp; value) { return value.empty(); }
template&lt;class T&gt; static bool cppDesktopNull(const T&amp; value) {
    if constexpr (std::is_same_v&lt;T, std::string&gt;) return value.empty();
    else if constexpr (std::is_pointer_v&lt;T&gt;) return value == nullptr;
    else return false;
}


            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;javax/microedition/lcdui/Font.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/IndexedAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/animation/NullRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/LazyImageRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;

      
#include &lt;org/allbinary/game/resource/ResourceLoadingLevelFactory.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/math/PrimitiveIntUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogFactory.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/media/ScaleProperties.h&gt;

      
#include &lt;org/allbinary/logic/StdUtil.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#elif __has_include("GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif


GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil::getInstance()-&gt;createHashtable(), StdUtil::getInstance()-&gt;createHashtable(), StdUtil::getInstance()-&gt;createHashtable()), stringUtil(StringUtil::getInstance()), pointFactory(PointFactory::getInstance()), specialAnimationResources(GD1SpecialAnimationResources::getInstance()), scale(GD1LayoutUtil::getInstance()-&gt;scale), halfScale((static_cast&lt;float&gt;(this-&gt;scale)) /2), scaleTouchButtons(GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0)), sequenceArray({ -1}){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -&gt; void{
this-&gt;init(ImageCacheFactory::getInstance(), level);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(ImageCache* imageCache, int32_t level) -&gt; void{

                        if(this-&gt;isInitialized())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

        try {
            
    GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();;
    
this-&gt;addBackgroundSpriteAnimations(imageCache);
    
this-&gt;addTitleTextObjectAnimations(imageCache);
    
this-&gt;addInstruction1TextObjectAnimations(imageCache);
    
this-&gt;addInstruction2TextObjectAnimations(imageCache);
    
this-&gt;addInstruction1bTextObjectAnimations(imageCache);
    
(new GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this-&gt;getHashtable(), this-&gt;getRectangleHashtable(), this-&gt;getRectangleArrayOfArraysHashtable()))-&gt;init( -1);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addBackgroundSpriteAnimations(ImageCache* imageCache) -&gt; void{

    std::vector&lt;Image*&gt; BackgroundImageArray = JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(imageCache-&gt;getHashtableP()-&gt;get(this-&gt;specialAnimationResources-&gt;BACKGROUND_IMAGE_ARRAY_NAME));;
    

                        if(BackgroundImageArray.empty())
                        
                                    {
                                    


                            throw Exception("BackgroundImageArray was null (This happens 1 time during the initial loading)");
                    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("BackgroundImageArray found", this, this-&gt;commonStrings-&gt;INIT);
    

                        }
                            

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BackgroundAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    [&amp;]() {
    static thread_local GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public LazyImageRotationAnimationFactory {
    public:
    using LazyImageRotationAnimationFactory::LazyImageRotationAnimationFactory;
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* outer = anonymousOuter0;

    public: void setInitialScale(ScaleProperties* scaleProperties){

    ScaleProperties* scaleProperties1 = new ScaleProperties();;
    
scaleProperties1-&gt;shouldScale= scaleProperties-&gt;shouldScale;
    
scaleProperties1-&gt;scaleX= scaleProperties-&gt;scaleX *116 /100;
    
scaleProperties1-&gt;scaleY= scaleProperties-&gt;scaleY *116 /100;
    
scaleProperties1-&gt;scaleWidth= scaleProperties-&gt;scaleWidth *116 /100;
    
scaleProperties1-&gt;scaleHeight= scaleProperties-&gt;scaleHeight *116 /100;
    
BaseResourceAnimationInterfaceFactoryInterfaceFactory::setInitialScale(scaleProperties1);
    
}

    };
    return new Anonymous0(2, int32_t(0), new AllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0]-&gt;getWidth(), BackgroundImageArray[0]-&gt;getHeight(), angleIncrement, new IndexedAnimationBehaviorFactory(1, 1000), true));
}()
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;BACKGROUND_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* BackgroundLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), 1077, 557);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo);
    

    std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays = std::vector&lt;std::vector&lt;Rectangle*&gt;&gt;(1, std::vector&lt;Rectangle*&gt;(360));;
    

    float hackScale = this-&gt;scale;;
    

    Rectangle* Background1CollisionMask = new Rectangle(this-&gt;pointFactory-&gt;createXY(static_cast&lt;int32_t&gt;((0 *hackScale)), static_cast&lt;int32_t&gt;((0 *hackScale))), static_cast&lt;int32_t&gt;(((2250 -0) *hackScale)), static_cast&lt;int32_t&gt;(((1500 -0) *hackScale)));;
    



        
                        for (
    int32_t index2 = 0;index2 &lt; 1; index2++)
        {



        
                        for (
    int32_t index = 0;index &lt; 360; index++)
        {
rectangleArrayOfArrays[index2][index]= Background1CollisionMask;
    
}

}

this-&gt;addRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addTitleTextObjectAnimations(ImageCache* imageCache) -&gt; void{
</xsl:text>
</xsl:template>

<xsl:template name="part94550">
<xsl:text>
    int32_t TitleTextAnimationSize = (34 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; TitleAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("Mini Space Invaders", TitleTextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; TitleProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;TITLE_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(TitleAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;TITLE_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(TitleProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* TitleLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), TitleTextAnimationSize *(12 -1), TitleTextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;TITLE_RECTANGLE_NAME, TitleLayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addInstruction1TextObjectAnimations(ImageCache* imageCache) -&gt; void{

    int32_t Instruction1TextAnimationSize = (20 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Instruction1AnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", Instruction1TextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INSTRUCTION1_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Instruction1AnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* Instruction1LayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), Instruction1TextAnimationSize *(12 -1), Instruction1TextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;INSTRUCTION1_RECTANGLE_NAME, Instruction1LayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addInstruction2TextObjectAnimations(ImageCache* imageCache) -&gt; void{

    int32_t Instruction2TextAnimationSize = (28 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Instruction2AnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("Touch or press any key to start.", Instruction2TextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INSTRUCTION2_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Instruction2AnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* Instruction2LayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), Instruction2TextAnimationSize *(12 -1), Instruction2TextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;INSTRUCTION2_RECTANGLE_NAME, Instruction2LayerInfo);
    
}


                //@Throws(Exception.constructor)
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addInstruction1bTextObjectAnimations(ImageCache* imageCache) -&gt; void{

    int32_t Instruction1bTextAnimationSize = (20 *3 /2);;
    

    std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Instruction1bAnimationInterfaceFactoryInterfaceArray = 
                                                {
                                                    new CustomTextAnimationFactory("Mobile - Use touch controls", Instruction1bTextAnimationSize, AnimationBehaviorFactory::getInstance())
                                                };;
    

    std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = {};;
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INSTRUCTION1B_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(Instruction1bAnimationInterfaceFactoryInterfaceArray));
    
this-&gt;add(this-&gt;specialAnimationResources-&gt;INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray));
    

    Rectangle* Instruction1bLayerInfo = new Rectangle(this-&gt;pointFactory-&gt;createXY(int32_t(0), int32_t(0)), Instruction1bTextAnimationSize *(12 -1), Instruction1bTextAnimationSize);;
    
this-&gt;addRectangle(this-&gt;specialAnimationResources-&gt;INSTRUCTION1B_RECTANGLE_NAME, Instruction1bLayerInfo);
    
}


    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(int32_t level) -&gt; bool{

                        if(level == ResourceLoadingLevelFactory::getInstance()-&gt;LOAD_GAME-&gt;getLevel())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level);;

                        }
                            
}


    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -&gt; bool{

    Features* features = Features::getInstance();;
    

                        if(features-&gt;isFeature(GraphicsFeatureFactory::getInstance()-&gt;IMAGE_GRAPHICS) &amp;&amp; features-&gt;isFeature(GraphicsFeatureFactory::getInstance()-&gt;IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features-&gt;isDefault(OpenGLFeatureFactory::getInstance()-&gt;OPENGL))
                        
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
            
    auto GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addRectangles() -&gt; void{
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GD1GAMEGAMERESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
