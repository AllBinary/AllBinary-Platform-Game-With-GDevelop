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
<xsl:call-template name="part12111"/>
<xsl:call-template name="part24201"/>
<xsl:call-template name="part36596"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part38147"/>
<xsl:call-template name="part50637"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_H

        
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
class GD0LayoutUtil;
class GD0SpecialAnimationResources;
class GDResources;
class PointFactory;
class Rectangle;
class ImageCache;
class ImageCacheFactory;

class CommonSeps;


class StringMaker;
class PlatformAssetManager;
class ImageCopyUtil;
class ImageScaleUtil;
class BasicArrayList;
class BasicArrayListD;
template&lt;typename T1, typename T2&gt; class ABHashtable;



class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/EnemyImageArrayList.h") &amp;&amp; __has_include("EnemyImageArrayList.h")
#include "EnemyImageArrayList.h"
#else
class EnemyImageArrayList;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationImageResources: public SpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GD0SpecialAnimationImageResources* getInstanceOrCreate();

    public: static GD0SpecialAnimationImageResources* getInstance();

    private: ImageCopyUtil* imageCopyUtil;

    private: ImageScaleUtil* imageScaleUtil;

    private: ImageCache* imageCache;

    private: GDResources* gdResources;

    private: PlatformAssetManager* platformAssetManager;

    private: GD0SpecialAnimationResources* animationInterfaceFactoryInterfaceFactory;

    public: BasicArrayList* EnemyImageArrayList;

    public: int32_t getEnemyWidth(int32_t createIndex);

    public: int32_t getEnemyHeight(int32_t createIndex);

    public: Rectangle* Invader1Rectangle = {};

    private: std::vector&lt;Image*&gt; Invader1ImageArray;

    public: int32_t Invader1Width(int32_t index);

    public: int32_t Invader1Height(int32_t index);

    public: std::vector&lt;std::string&gt; Invader1ResourceArray;

    public: Rectangle* Invader2Rectangle = {};

    private: std::vector&lt;Image*&gt; Invader2ImageArray;

    public: int32_t Invader2Width(int32_t index);

    public: int32_t Invader2Height(int32_t index);

    public: std::vector&lt;std::string&gt; Invader2ResourceArray;

    public: Rectangle* Invader3Rectangle = {};

    private: std::vector&lt;Image*&gt; Invader3ImageArray;

    public: int32_t Invader3Width(int32_t index);

    public: int32_t Invader3Height(int32_t index);

    public: std::vector&lt;std::string&gt; Invader3ResourceArray;

    public: Rectangle* ShipRectangle = {};

    private: std::vector&lt;Image*&gt; ShipImageArray;

    public: int32_t ShipWidth(int32_t index);

    public: int32_t ShipHeight(int32_t index);

    public: std::vector&lt;std::string&gt; ShipResourceArray;

    public: Rectangle* BackgroundRectangle = {};

    private: std::vector&lt;Image*&gt; BackgroundImageArray;

    public: int32_t BackgroundWidth(int32_t index);

    public: int32_t BackgroundHeight(int32_t index);

    public: std::vector&lt;std::string&gt; BackgroundResourceArray;

    public: Rectangle* BulletRectangle = {};

    private: std::vector&lt;Image*&gt; BulletImageArray;

    public: int32_t BulletWidth(int32_t index);

    public: int32_t BulletHeight(int32_t index);

    public: std::vector&lt;std::string&gt; BulletResourceArray;

    public: Rectangle* LeftRectangle = {};

    private: std::vector&lt;Image*&gt; LeftImageArray;

    public: int32_t LeftWidth(int32_t index);

    public: int32_t LeftHeight(int32_t index);

    public: std::vector&lt;std::string&gt; LeftResourceArray;

    public: Rectangle* RightRectangle = {};

    private: std::vector&lt;Image*&gt; RightImageArray;

    public: int32_t RightWidth(int32_t index);

    public: int32_t RightHeight(int32_t index);

    public: std::vector&lt;std::string&gt; RightResourceArray;

    public: Rectangle* FireRectangle = {};

    private: std::vector&lt;Image*&gt; FireImageArray;

    public: int32_t FireWidth(int32_t index);

    public: int32_t FireHeight(int32_t index);

    public: std::vector&lt;std::string&gt; FireResourceArray;

    public: Rectangle* ScoreTEXTRectangle = {};

    public: Rectangle* ScoreNUMRectangle = {};

    public: Rectangle* UFORectangle = {};

    private: std::vector&lt;Image*&gt; UFOImageArray;

    public: int32_t UFOWidth(int32_t index);

    public: int32_t UFOHeight(int32_t index);

    public: std::vector&lt;std::string&gt; UFOResourceArray;

    public: Rectangle* BombRectangle = {};

    private: std::vector&lt;Image*&gt; BombImageArray;

    public: int32_t BombWidth(int32_t index);

    public: int32_t BombHeight(int32_t index);

    public: std::vector&lt;std::string&gt; BombResourceArray;

    public: Rectangle* CountRectangle = {};

    public: Rectangle* BombTextNUMRectangle = {};

    public: Rectangle* BaseRectangle = {};

    private: std::vector&lt;Image*&gt; BaseImageArray;

    public: int32_t BaseWidth(int32_t index);

    public: int32_t BaseHeight(int32_t index);

    public: std::vector&lt;std::string&gt; BaseResourceArray;

public: GD0SpecialAnimationImageResources();

    public: void validateSprites(std::string name, std::vector&lt;std::string&gt; resourceArray, std::vector&lt;Image*&gt; imageArray);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Image.h&gt;)
#include &lt;javax/microedition/lcdui/Image.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/gd/resource/GDResources.h&gt;)
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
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
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ABHashtable.h&gt;)
#include &lt;org/allbinary/util/ABHashtable.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/EnemyImageArrayList.h")
#include "org/allbinary/game/canvas/EnemyImageArrayList.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
        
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
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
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
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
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
</xsl:text>
</xsl:template>

<xsl:template name="part12111">
<xsl:text>
      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimationResources.h&gt;

      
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

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/EnemyImageArrayList.h")
#include "org/allbinary/game/canvas/EnemyImageArrayList.h"
#elif __has_include("EnemyImageArrayList.h")
#include "EnemyImageArrayList.h"
#endif
//Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationImageResources::instance) GD0SpecialAnimationImageResources::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GD0SpecialAnimationImageResources::getInstanceOrCreate() -&gt; GD0SpecialAnimationImageResources*{

                        if(GD0SpecialAnimationImageResources::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD0SpecialAnimationImageResources::instance= new GD0SpecialAnimationImageResources();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimationImageResources*&gt;(GD0SpecialAnimationImageResources::instance);
}


    auto GD0SpecialAnimationImageResources::getInstance() -&gt; GD0SpecialAnimationImageResources*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimationImageResources*&gt;(GD0SpecialAnimationImageResources::instance);
}


    auto GD0SpecialAnimationImageResources::getEnemyWidth(int32_t createIndex) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast&lt;int32_t&gt;(((JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(this-&gt;EnemyImageArrayList-&gt;get(createIndex)))[0].getWidth()));
}


    auto GD0SpecialAnimationImageResources::getEnemyHeight(int32_t createIndex) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast&lt;int32_t&gt;(((JavaBoxes::unbox&lt;std::vector&lt;Image*&gt;&gt;(this-&gt;EnemyImageArrayList-&gt;get(createIndex)))[0].getHeight()));
}


    auto GD0SpecialAnimationImageResources::Invader1Width(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;Invader1ImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::Invader1Height(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;Invader1ImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::Invader2Width(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;Invader2ImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::Invader2Height(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;Invader2ImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::Invader3Width(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;Invader3ImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::Invader3Height(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;Invader3ImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::ShipWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ShipImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::ShipHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;ShipImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::BackgroundWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BackgroundImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::BackgroundHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BackgroundImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::BulletWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BulletImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::BulletHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BulletImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::LeftWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;LeftImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::LeftHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;LeftImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::RightWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;RightImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::RightHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;RightImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::FireWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;FireImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::FireHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;FireImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::UFOWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;UFOImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::UFOHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;UFOImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::BombWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BombImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::BombHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BombImageArray[index]-&gt;getHeight();;
}


    auto GD0SpecialAnimationImageResources::BaseWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BaseImageArray[index]-&gt;getWidth();;
}


    auto GD0SpecialAnimationImageResources::BaseHeight(int32_t index) -&gt; int32_t{
</xsl:text>
</xsl:template>

<xsl:template name="part24201">
<xsl:text>


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BaseImageArray[index]-&gt;getHeight();;
}


GD0SpecialAnimationImageResources::GD0SpecialAnimationImageResources() : SpecialAnimation(AnimationBehavior::getInstance()), imageCopyUtil(ImageCopyUtil::getInstance()), imageScaleUtil(ImageScaleUtil::getInstance()), imageCache(ImageCacheFactory::getInstance()), gdResources(GDResources::getInstance()), platformAssetManager(PlatformAssetManager::getInstance()), animationInterfaceFactoryInterfaceFactory(GD0SpecialAnimationResources::getInstance()), EnemyImageArrayList(new BasicArrayListD()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;CONSTRUCTOR, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    PointFactory* pointFactory = PointFactory::getInstance();;
    

    ABHashtable&lt;Object*, Object*&gt;* hashTable = this-&gt;imageCache-&gt;getHashtableP();;
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    int32_t size= 0;;
    
this-&gt;Invader1ResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;A18_25_SPACE_SHIPS_05
                                                };
    

    Image* Invader1Image0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;Invader1ResourceArray[0]);;
    
this-&gt;Invader1ImageArray= 
                                                {
                                                    Invader1Image0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;INVADER1_IMAGE_ARRAY_NAME, this-&gt;Invader1ImageArray);
    
this-&gt;Invader1Rectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;Invader1ImageArray[0]-&gt;getWidth(), this-&gt;Invader1ImageArray[0]-&gt;getHeight());
    
this-&gt;Invader2ResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;A18_25_SPACE_SHIPS_29
                                                };
    

    Image* Invader2Image0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;Invader2ResourceArray[0]);;
    
this-&gt;Invader2ImageArray= 
                                                {
                                                    Invader2Image0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;INVADER2_IMAGE_ARRAY_NAME, this-&gt;Invader2ImageArray);
    
this-&gt;Invader2Rectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;Invader2ImageArray[0]-&gt;getWidth(), this-&gt;Invader2ImageArray[0]-&gt;getHeight());
    
this-&gt;Invader3ResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;A18_25_SPACE_SHIPS_44
                                                };
    

    Image* Invader3Image0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;Invader3ResourceArray[0]);;
    
this-&gt;Invader3ImageArray= 
                                                {
                                                    Invader3Image0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;INVADER3_IMAGE_ARRAY_NAME, this-&gt;Invader3ImageArray);
    
this-&gt;Invader3Rectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;Invader3ImageArray[0]-&gt;getWidth(), this-&gt;Invader3ImageArray[0]-&gt;getHeight());
    
this-&gt;ShipResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;PLAYER_18_25_SPACE_SHIPS_46
                                                };
    

    Image* ShipImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;ShipResourceArray[0]);;
    
this-&gt;ShipImageArray= 
                                                {
                                                    ShipImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;SHIP_IMAGE_ARRAY_NAME, this-&gt;ShipImageArray);
    
this-&gt;ShipRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;ShipImageArray[0]-&gt;getWidth(), this-&gt;ShipImageArray[0]-&gt;getHeight());
    
this-&gt;BackgroundResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;BG_2
                                                };
    

    Image* BackgroundImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;BackgroundResourceArray[0]);;
    
this-&gt;BackgroundImageArray= 
                                                {
                                                    BackgroundImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;BACKGROUND_IMAGE_ARRAY_NAME, this-&gt;BackgroundImageArray);
    
this-&gt;BackgroundRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;BackgroundImageArray[0]-&gt;getWidth(), this-&gt;BackgroundImageArray[0]-&gt;getHeight());
    
this-&gt;BulletResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;LASER
                                                };
    

    Image* BulletImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;BulletResourceArray[0]);;
    
this-&gt;BulletImageArray= 
                                                {
                                                    BulletImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;BULLET_IMAGE_ARRAY_NAME, this-&gt;BulletImageArray);
    
this-&gt;BulletRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;BulletImageArray[0]-&gt;getWidth(), this-&gt;BulletImageArray[0]-&gt;getHeight());
    
this-&gt;LeftResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;LEFT
                                                };
    

    Image* LeftImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;LeftResourceArray[0]);;
    
this-&gt;LeftImageArray= 
                                                {
                                                    LeftImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;LEFT_IMAGE_ARRAY_NAME, this-&gt;LeftImageArray);
    
this-&gt;LeftRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;LeftImageArray[0]-&gt;getWidth(), this-&gt;LeftImageArray[0]-&gt;getHeight());
    
this-&gt;RightResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;RIGHT
                                                };
    

    Image* RightImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;RightResourceArray[0]);;
    
this-&gt;RightImageArray= 
                                                {
                                                    RightImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;RIGHT_IMAGE_ARRAY_NAME, this-&gt;RightImageArray);
    
this-&gt;RightRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;RightImageArray[0]-&gt;getWidth(), this-&gt;RightImageArray[0]-&gt;getHeight());
    
this-&gt;FireResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;FIRE
                                                };
    

    Image* FireImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;FireResourceArray[0]);;
    
this-&gt;FireImageArray= 
                                                {
                                                    FireImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;FIRE_IMAGE_ARRAY_NAME, this-&gt;FireImageArray);
    
this-&gt;FireRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;FireImageArray[0]-&gt;getWidth(), this-&gt;FireImageArray[0]-&gt;getHeight());
    
this-&gt;ScoreTEXTRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
this-&gt;ScoreNUMRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
this-&gt;UFOResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;SPACESTATION_002
                                                };
    

    Image* UFOImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;UFOResourceArray[0]);;
    
this-&gt;UFOImageArray= 
                                                {
                                                    UFOImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;UFO_IMAGE_ARRAY_NAME, this-&gt;UFOImageArray);
    
this-&gt;UFORectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;UFOImageArray[0]-&gt;getWidth(), this-&gt;UFOImageArray[0]-&gt;getHeight());
    
this-&gt;BombResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;BOMB
                                                };
    

    Image* BombImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;BombResourceArray[0]);;
    
this-&gt;BombImageArray= 
                                                {
                                                    BombImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;BOMB_IMAGE_ARRAY_NAME, this-&gt;BombImageArray);
    
this-&gt;BombRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;BombImageArray[0]-&gt;getWidth(), this-&gt;BombImageArray[0]-&gt;getHeight());
    
this-&gt;CountRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
this-&gt;BombTextNUMRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
this-&gt;BaseResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;BASE
                                                };
    

    Image* BaseImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;BaseResourceArray[0]);;
    
this-&gt;BaseImageArray= 
                                                {
                                                    BaseImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;BASE_IMAGE_ARRAY_NAME, this-&gt;BaseImageArray);
    
this-&gt;BaseRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;BaseImageArray[0]-&gt;getWidth(), this-&gt;BaseImageArray[0]-&gt;getHeight());
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyImageArrayList, this-&gt;Invader1ImageArray));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyImageArrayList, this-&gt;Invader2ImageArray));;
</xsl:text>
</xsl:template>

<xsl:template name="part36596">
<xsl:text>    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyImageArrayList, this-&gt;Invader3ImageArray));;
    
}


    auto GD0SpecialAnimationImageResources::validateSprites(std::string name, std::vector&lt;std::string&gt; resourceArray, std::vector&lt;Image*&gt; imageArray) -&gt; void{

    CommonSeps* commonSeps = CommonSeps::getInstance();;
    

    int32_t size = static_cast&lt;int32_t&gt;(imageArray.size());;
    

    Image* image;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
image= imageArray[index];
    

                        if(image-&gt;getWidth() &gt; image-&gt;getHeight() &amp;&amp; image-&gt;getWidth() % image-&gt;getHeight() != 0)
                        
                                    {
                                    this-&gt;logUtil-&gt;put(JavaString::valueOf((new StringMaker())-&gt;appendint(index)-&gt;append(name)-&gt;appendint(image-&gt;getWidth())-&gt;append(commonSeps-&gt;COLON)-&gt;appendint(image-&gt;getHeight())), this, this-&gt;commonStrings-&gt;PROCESS, new Exception());
    

                                    }
                                
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONIMAGERESOURCES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part38147">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_H

        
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
class GD1LayoutUtil;
class GD1SpecialAnimationResources;
class GDResources;
class PointFactory;
class Rectangle;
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

        //Layout name=Title
class GD1SpecialAnimationImageResources: public SpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GD1SpecialAnimationImageResources* getInstanceOrCreate();

    public: static GD1SpecialAnimationImageResources* getInstance();

    private: ImageCopyUtil* imageCopyUtil;

    private: ImageScaleUtil* imageScaleUtil;

    private: ImageCache* imageCache;

    private: GDResources* gdResources;

    private: PlatformAssetManager* platformAssetManager;

    private: GD1SpecialAnimationResources* animationInterfaceFactoryInterfaceFactory;

    public: Rectangle* BackgroundRectangle = {};

    private: std::vector&lt;Image*&gt; BackgroundImageArray;

    public: int32_t BackgroundWidth(int32_t index);

    public: int32_t BackgroundHeight(int32_t index);

    public: std::vector&lt;std::string&gt; BackgroundResourceArray;

    public: Rectangle* TitleRectangle = {};

    public: Rectangle* Instruction1Rectangle = {};

    public: Rectangle* Instruction2Rectangle = {};

    public: Rectangle* Instruction1bRectangle = {};

public: GD1SpecialAnimationImageResources();

    public: void validateSprites(std::string name, std::vector&lt;std::string&gt; resourceArray, std::vector&lt;Image*&gt; imageArray);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Image.h&gt;)
#include &lt;javax/microedition/lcdui/Image.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/gd/resource/GDResources.h&gt;)
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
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
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
        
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
#include &lt;org/allbinary/image/ImageCache.h&gt;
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

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimationResources.h&gt;

      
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

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Layout name=Title
decltype(GD1SpecialAnimationImageResources::instance) GD1SpecialAnimationImageResources::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GD1SpecialAnimationImageResources::getInstanceOrCreate() -&gt; GD1SpecialAnimationImageResources*{

                        if(GD1SpecialAnimationImageResources::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD1SpecialAnimationImageResources::instance= new GD1SpecialAnimationImageResources();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimationImageResources*&gt;(GD1SpecialAnimationImageResources::instance);
}


    auto GD1SpecialAnimationImageResources::getInstance() -&gt; GD1SpecialAnimationImageResources*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimationImageResources*&gt;(GD1SpecialAnimationImageResources::instance);
}


    auto GD1SpecialAnimationImageResources::BackgroundWidth(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BackgroundImageArray[index]-&gt;getWidth();;
}


    auto GD1SpecialAnimationImageResources::BackgroundHeight(int32_t index) -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;BackgroundImageArray[index]-&gt;getHeight();;
}


GD1SpecialAnimationImageResources::GD1SpecialAnimationImageResources() : SpecialAnimation(AnimationBehavior::getInstance()), imageCopyUtil(ImageCopyUtil::getInstance()), imageScaleUtil(ImageScaleUtil::getInstance()), imageCache(ImageCacheFactory::getInstance()), gdResources(GDResources::getInstance()), platformAssetManager(PlatformAssetManager::getInstance()), animationInterfaceFactoryInterfaceFactory(GD1SpecialAnimationResources::getInstance()){
</xsl:text>
</xsl:template>

<xsl:template name="part50637">
<xsl:text>
                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;CONSTRUCTOR, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    PointFactory* pointFactory = PointFactory::getInstance();;
    

    ABHashtable&lt;Object*, Object*&gt;* hashTable = this-&gt;imageCache-&gt;getHashtableP();;
    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    int32_t size= 0;;
    
this-&gt;BackgroundResourceArray= 
                                                {
                                                    this-&gt;gdResources-&gt;BG_2
                                                };
    

    Image* BackgroundImage0 = this-&gt;imageCache-&gt;getWithKey(this-&gt;BackgroundResourceArray[0]);;
    
this-&gt;BackgroundImageArray= 
                                                {
                                                    BackgroundImage0
                                                };
    
hashTable-&gt;put(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;BACKGROUND_IMAGE_ARRAY_NAME, this-&gt;BackgroundImageArray);
    
this-&gt;BackgroundRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, this-&gt;BackgroundImageArray[0]-&gt;getWidth(), this-&gt;BackgroundImageArray[0]-&gt;getHeight());
    
this-&gt;TitleRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
this-&gt;Instruction1Rectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
this-&gt;Instruction2Rectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
this-&gt;Instruction1bRectangle= new Rectangle(pointFactory-&gt;ZERO_ZERO, int32_t(0), int32_t(0));
    
}


    auto GD1SpecialAnimationImageResources::validateSprites(std::string name, std::vector&lt;std::string&gt; resourceArray, std::vector&lt;Image*&gt; imageArray) -&gt; void{

    CommonSeps* commonSeps = CommonSeps::getInstance();;
    

    int32_t size = static_cast&lt;int32_t&gt;(imageArray.size());;
    

    Image* image;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
image= imageArray[index];
    

                        if(image-&gt;getWidth() &gt; image-&gt;getHeight() &amp;&amp; image-&gt;getWidth() % image-&gt;getHeight() != 0)
                        
                                    {
                                    this-&gt;logUtil-&gt;put(JavaString::valueOf((new StringMaker())-&gt;appendint(index)-&gt;append(name)-&gt;appendint(image-&gt;getWidth())-&gt;append(commonSeps-&gt;COLON)-&gt;appendint(image-&gt;getHeight())), this, this-&gt;commonStrings-&gt;PROCESS, new Exception());
    

                                    }
                                
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONIMAGERESOURCES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
