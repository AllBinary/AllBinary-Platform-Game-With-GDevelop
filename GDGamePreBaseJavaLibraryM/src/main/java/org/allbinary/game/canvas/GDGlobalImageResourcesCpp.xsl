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
<xsl:call-template name="part12114"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/*instancesAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class Image;
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GDGlobalSpecialAnimationResources;
class GDResources;
class PointFactory;

class ImageCache;
class ImageCacheFactory;

class CommonSeps;


class StringMaker;
class PlatformAssetManager;
class ImageCopyUtil;
class ImageScaleUtil;
template&lt;typename T1, typename T2&gt; class ABHashtable;


class GDConfig;
class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
class GDGlobalSpecialAnimationImageResources: public SpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GDGlobalSpecialAnimationImageResources* getInstanceOrCreate();

    public: static GDGlobalSpecialAnimationImageResources* getInstance();

    private: ImageCopyUtil* imageCopyUtil;

    private: ImageScaleUtil* imageScaleUtil;

    private: ImageCache* imageCache;

    private: GDResources* gdResources;

    private: GDGlobalSpecialAnimationResources* animationInterfaceFactoryInterfaceFactory;

    private: PlatformAssetManager* platformAssetManager;

public: GDGlobalSpecialAnimationImageResources();

    public: void validateSprites(std::string name, std::vector&lt;std::string&gt; resourceArray, std::vector&lt;Image*&gt; imageArray);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Image.h&gt;)
#include &lt;javax/microedition/lcdui/Image.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/gd/resource/GDResources.h&gt;)
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;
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

#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/system/PlatformAssetManager.h&gt;)
#include &lt;org/allbinary/logic/system/PlatformAssetManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/image/ImageCopyUtil.h&gt;)
#include &lt;org/allbinary/media/image/ImageCopyUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/image/ImageScaleUtil.h&gt;)
#include &lt;org/allbinary/media/image/ImageScaleUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ABHashtable.h&gt;)
#include &lt;org/allbinary/util/ABHashtable.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif

        #endif
//@@ABSOURCE@@
/*instancesAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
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
        
#include &lt;javax/microedition/lcdui/Image.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/system/PlatformAssetManager.h&gt;

      
#include &lt;org/allbinary/media/image/ImageCopyUtil.h&gt;

      
#include &lt;org/allbinary/media/image/ImageScaleUtil.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
decltype(GDGlobalSpecialAnimationImageResources::instance) GDGlobalSpecialAnimationImageResources::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GDGlobalSpecialAnimationImageResources::getInstanceOrCreate() -&gt; GDGlobalSpecialAnimationImageResources*{

                        if(GDGlobalSpecialAnimationImageResources::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GDGlobalSpecialAnimationImageResources::instance= new GDGlobalSpecialAnimationImageResources();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GDGlobalSpecialAnimationImageResources*&gt;(GDGlobalSpecialAnimationImageResources::instance);
}


    auto GDGlobalSpecialAnimationImageResources::getInstance() -&gt; GDGlobalSpecialAnimationImageResources*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GDGlobalSpecialAnimationImageResources*&gt;(GDGlobalSpecialAnimationImageResources::instance);
}


GDGlobalSpecialAnimationImageResources::GDGlobalSpecialAnimationImageResources() : SpecialAnimation(AnimationBehavior::getInstance()), imageCopyUtil(ImageCopyUtil::getInstance()), imageScaleUtil(ImageScaleUtil::getInstance()), imageCache(ImageCacheFactory::getInstance()), gdResources(GDResources::getInstance()), animationInterfaceFactoryInterfaceFactory(GDGlobalSpecialAnimationResources::getInstance()), platformAssetManager(PlatformAssetManager::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;CONSTRUCTOR, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    PointFactory* pointFactory = PointFactory::getInstance();;
    

    ABHashtable&lt;Object*, Object*&gt;* hashTable = this-&gt;imageCache-&gt;getHashtableP();;
    

    float scale = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    int32_t size= 0;;
    
}


    auto GDGlobalSpecialAnimationImageResources::validateSprites(std::string name, std::vector&lt;std::string&gt; resourceArray, std::vector&lt;Image*&gt; imageArray) -&gt; void{

    CommonSeps* commonSeps = CommonSeps::getInstance();;
    

    int32_t size = static_cast&lt;int32_t&gt;(imageArray.size());;
    

    Image* image;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
</xsl:text>
</xsl:template>

<xsl:template name="part12114">
<xsl:text>        {
image= imageArray[index];
    

                        if(image-&gt;getWidth() &gt; image-&gt;getHeight() &amp;&amp; image-&gt;getWidth() % image-&gt;getHeight() != 0)
                        
                                    {
                                    this-&gt;logUtil-&gt;put(JavaString::valueOf((new StringMaker())-&gt;appendint(index)-&gt;append(name)-&gt;appendint(image-&gt;getWidth())-&gt;append(commonSeps-&gt;COLON)-&gt;appendint(image-&gt;getHeight())), this, this-&gt;commonStrings-&gt;PROCESS, new Exception());
    

                                    }
                                
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALSPECIALANIMATIONIMAGERESOURCES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
