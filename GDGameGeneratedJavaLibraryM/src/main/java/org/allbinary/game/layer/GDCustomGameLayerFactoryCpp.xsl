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
<xsl:call-template name="part12088"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        

class AnimationInterfaceFactoryInterface;
class BasicAnimationInterfaceFactoryInterface;

class Group;
class GDCustomCollidableBehavior;
class GDCustomMaskCollidableBehavior;
class GDConditionWithGroupActions;
class GDObject;
class RemoteInfo;
class PointFactory;
class Rectangle;

class StringMaker;
class StringUtil;
class BasicArrayList;


















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/GDGameLayerFactory.h"
#if !__has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h") &amp;&amp; __has_include("GDAnimationBehaviorBaseFactory.h")
#include "GDAnimationBehaviorBaseFactory.h"
#else
class GDAnimationBehaviorBaseFactory;
#endif
#if !__has_include("org/allbinary/game/layer/GDCustomGameLayer.h") &amp;&amp; __has_include("GDCustomGameLayer.h")
#include "GDCustomGameLayer.h"
#else
class GDCustomGameLayer;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") &amp;&amp; __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDCustomGameLayerFactory: public GDGameLayerFactory {

    private: AnimationInterfaceFactoryInterface* primitiveDrawingAnimationFactory = {};

    private: int32_t width= 0;

    private: int32_t height= 0;

public: GDCustomGameLayerFactory(AnimationInterfaceFactoryInterface* primitiveDrawingAnimationFactory, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, std::vector&lt;Group*&gt; groupInterface, BasicArrayList* behaviorList, std::vector&lt;AnimationInterfaceFactoryInterface*&gt; animationInterfaceFactoryInterfaceArray, std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory);

                //@Throws(Exception.constructor)
            
    public: GDGameLayer* create(int32_t layoutIndex, std::string name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior);

    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_H_COMPLETE
        
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/identification/Group.h&gt;)
#include &lt;org/allbinary/game/identification/Group.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/special/GDCustomCollidableBehavior.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDCustomCollidableBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/multiplayer/layer/RemoteInfo.h&gt;)
#include &lt;org/allbinary/game/multiplayer/layer/RemoteInfo.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif


#if __has_include("org/allbinary/game/layer/GDGameLayerFactory.h")
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCustomGameLayer.h")
#include "org/allbinary/game/layer/GDCustomGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDCustomGameLayerFactory.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/game/layer/weapon/WeaponLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/init/J2MEGDGameStaticInitializer.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/physics/movement/DelayedConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/PreciseConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/animation/image/BottomToTopImageAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/ImageAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/ImageRotationAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/LeftToRightImageAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/RightToLeftImageAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/sprite/ColorCompositeSpriteIndexedAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/sprite/SpriteIndexedAnimationFactory.h&gt;
#include &lt;org/allbinary/animation/image/TopToBottomImageAnimationFactory.h&gt;
#include &lt;org/allbinary/game/init/CommonGameInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.h&gt;
#include &lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;
#include &lt;org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/physics/movement/BasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/ConstantVelocityNotifyViewChangeMovement.h&gt;
#include &lt;org/allbinary/physics/movement/NoZBasicConstantVelocityMovement.h&gt;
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
        
#include &lt;org/allbinary/animation/Animation.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDCustomCollidableBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/multiplayer/layer/RemoteInfo.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayerFactory.h")
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
</xsl:text>
</xsl:template>

<xsl:template name="part12088">
<xsl:text>#elif __has_include("GDGameLayerFactory.h")
#include "GDGameLayerFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#elif __has_include("GDAnimationBehaviorBaseFactory.h")
#include "GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCustomGameLayer.h")
#include "org/allbinary/game/layer/GDCustomGameLayer.h"
#elif __has_include("GDCustomGameLayer.h")
#include "GDCustomGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDCustomGameLayerFactory::GDCustomGameLayerFactory(AnimationInterfaceFactoryInterface* primitiveDrawingAnimationFactory, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, std::vector&lt;Group*&gt; groupInterface, BasicArrayList* behaviorList, std::vector&lt;AnimationInterfaceFactoryInterface*&gt; animationInterfaceFactoryInterfaceArray, std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory) : GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;primitiveDrawingAnimationFactory= primitiveDrawingAnimationFactory;
    
this-&gt;width= layerInfo-&gt;getWidth();
    
this-&gt;height= layerInfo-&gt;getHeight();
    
}


                //@Throws(Exception.constructor)
            
    auto GDCustomGameLayerFactory::create(int32_t layoutIndex, std::string name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior) -&gt; GDGameLayer*{

                        if(!JavaString::startsWith(name, gdObject-&gt;name))
                        
                                    {
                                    
    StringUtil* stringUtil = StringUtil::getInstance();;
    
this-&gt;logUtil-&gt;put(JavaString::valueOf((new StringMaker())-&gt;append(name)-&gt;append(" 0GDObject name: ")-&gt;append(gdObject-&gt;name)-&gt;append(" animationInterfaceFactoryInterfaceArray size: ")-&gt;appendint(static_cast&lt;int32_t&gt;(this-&gt;animationInterfaceFactoryInterfaceArray.size()))-&gt;append(" animationInterfaceFactoryInterfaceArray[0]: ")-&gt;append(stringUtil-&gt;toString(this-&gt;animationInterfaceFactoryInterfaceArray[0]))), this, "create", new Exception());
    

                                    }
                                

    int32_t gdObjectWidth = gdObject-&gt;Width(
                            nullptr);;
    

    int32_t gdObjectHeight = gdObject-&gt;Height(
                            nullptr);;
    

                        if(gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (this-&gt;width != gdObjectWidth || this-&gt;height != gdObjectHeight))
                        
                                    {
                                    this-&gt;layerInfo-&gt;setWidth(gdObjectWidth);
    
this-&gt;layerInfo-&gt;setHeight(gdObjectHeight);
    

                                    }
                                
                        else {
                            this-&gt;layerInfo-&gt;setWidth(this-&gt;width);
    
this-&gt;layerInfo-&gt;setHeight(this-&gt;height);
    

                        }
                            

    Rectangle* rectangle = this-&gt;init(gdObject, scaleX, scaleY);;
    

    GDCustomGameLayer* gameLayer = new GDCustomGameLayer(layoutIndex, this-&gt;primitiveDrawingAnimationFactory-&gt;getInstance(int32_t(0)), this-&gt;gameLayerList, this-&gt;gameLayerDestroyedList, this-&gt;behaviorList, RemoteInfo::REMOTE_INFO, this-&gt;groupInterface, name, this-&gt;animationInterfaceFactoryInterfaceArray, this-&gt;proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this-&gt;rectangleArrayOfArrays, gdObject, ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDIndividualAnimationBehaviorFactory*&gt;(receiver)) return widget-&gt;GDIndividualAnimationBehaviorFactory::create(values...); if (auto* widget = dynamic_cast&lt;GDRotationBehaviorFactory*&gt;(receiver)) return widget-&gt;GDRotationBehaviorFactory::create(values...); if (auto* widget = dynamic_cast&lt;GDSingleAnimationBehaviorFactory*&gt;(receiver)) return widget-&gt;GDSingleAnimationBehaviorFactory::create(values...); if (auto* widget = dynamic_cast&lt;GDSoftJoystickAnimationBehaviorBaseFactory*&gt;(receiver)) return widget-&gt;GDSoftJoystickAnimationBehaviorBaseFactory::create(values...); return receiver-&gt;create(values...); }(this-&gt;animationBehaviorFactory)), this-&gt;resetAnimationBehavior);;
    

                        if(gameLayer-&gt;hasCollisionMask())
                        
                                    {
                                    gameLayer-&gt;setCollidableInferface(new GDCustomMaskCollidableBehavior(collidableBehavior, true));
    

                                    }
                                
                        else {
                            gameLayer-&gt;setCollidableInferface(new GDCustomCollidableBehavior(collidableBehavior, true));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return gameLayer;
}


    auto GDCustomGameLayerFactory::init(GDObject* gdObject, float scaleX, float scaleY) -&gt; Rectangle*{
gdObject-&gt;updateScale(scaleX, scaleY);
    

    Rectangle* rectangle = new Rectangle(PointFactory::getInstance()-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth() *scaleX)), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight() *scaleY)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYERFACTORY_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
