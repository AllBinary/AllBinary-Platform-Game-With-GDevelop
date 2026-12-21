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
<xsl:call-template name="part12096"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_H
        #define ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class GDUtil;
class Animation;
class AnimationInterfaceFactoryInterface;

class BasicAnimationInterfaceFactoryInterface;

class TextInterface;


class GDGameGlobals;

class Features;

class Group;
class GroupCommonFactory;
class GDSliderAnimationBehavior;

class GDBehaviorUtil;

















class GDObject;
class RemoteInfo;

class VelocityProperties;


class Rectangle;

class OpenGLFeatureFactory;







class BasicGeographicMap;
class BasicGeographicMapUtil;
class GeographicMapCellPosition;
class GeographicMapCellType;



class BasicArrayList;

class ViewPosition;


class GD0LayoutUtil;
class GD1LayoutUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/GDGameLayer.h"
#if !__has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h") &amp;&amp; __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#else
class GDAnimationBehaviorBase;
#endif
#if !__has_include("org/allbinary/game/layer/Object.h") &amp;&amp; __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif
#if __has_include(&lt;org/allbinary/game/behavior/topview/TopViewCharacterInterface.h&gt;)
#include &lt;org/allbinary/game/behavior/topview/TopViewCharacterInterface.h&gt;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDCustomGameLayer: public GDGameLayer, public virtual TopViewCharacterInterface {

    private: BasicGeographicMapUtil* basicGeographicMapUtil;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GroupCommonFactory* groupCommonFactory;

    private: float scale= 0.0;

public: GDCustomGameLayer(int32_t layoutIndex, Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, RemoteInfo* remoteInfo, std::vector&lt;Group*&gt; groupInterface, std::string gdName, std::vector&lt;AnimationInterfaceFactoryInterface*&gt; animationInterfaceFactoryInterfaceArray, std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool resetAnimationBehavior);

    public: void onMeasure();

    public: void upp();

    public: void leftp();

    public: void rightp();

                //@Throws(Exception.constructor)
            
    public: void reset();

    public: void terrainMove(std::vector&lt;BasicGeographicMap*&gt; geographicMapInterfaceArray, std::vector&lt;GeographicMapCellType*&gt; geographicMapCellTypeArray, int32_t dx, int32_t dy);

                //@Throws(Exception.constructor)
            
    public: void terrainEvent(int32_t dx, int32_t dy, std::vector&lt;BasicGeographicMap*&gt; geographicMapInterfaceArray, std::vector&lt;GeographicMapCellType*&gt; geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition);

    public: void setValue(int32_t value);

    public: int32_t Value();

    public: void handleLayout0();

    public: void handleLayout1();

    public: using GDGameLayer::move;
    public: void move() override { return GDGameLayer::move(); } //inherited interface method

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/Animation.h&gt;)
#include &lt;org/allbinary/animation/Animation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/text/TextInterface.h&gt;)
#include &lt;org/allbinary/animation/text/TextInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/configuration/feature/Features.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/identification/Group.h&gt;)
#include &lt;org/allbinary/game/identification/Group.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/identification/GroupCommonFactory.h&gt;)
#include &lt;org/allbinary/game/identification/GroupCommonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/form/GDSliderAnimationBehavior.h&gt;)
#include &lt;org/allbinary/game/layer/form/GDSliderAnimationBehavior.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif

















#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/multiplayer/layer/RemoteInfo.h&gt;)
#include &lt;org/allbinary/game/multiplayer/layer/RemoteInfo.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/physics/velocity/VelocityProperties.h&gt;)
#include &lt;org/allbinary/game/physics/velocity/VelocityProperties.h&gt;
#endif


#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;
#endif







#if __has_include(&lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;)
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h&gt;)
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h&gt;)
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/graphics/geography/map/GeographicMapCellType.h&gt;)
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellType.h&gt;
#endif



#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif

#if __has_include(&lt;org/allbinary/view/ViewPosition.h&gt;)
#include &lt;org/allbinary/view/ViewPosition.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;)
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDCustomGameLayer.h"
        
#include &lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Canvas.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;javax/microedition/lcdui/game/TiledLayer.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/Animation.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/IndexedAnimationInterface.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/text/TextInterface.h&gt;

      
#include &lt;org/allbinary/direction/Direction.h&gt;

      
#include &lt;org/allbinary/direction/DirectionFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/GameTypeFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/InputFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupCommonFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/form/GDSliderAnimationBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessorUtil.h&gt;

      
#include &lt;org/allbinary/game/input/GameKeyEventSourceInterface.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/input/PlayerGameInput.h&gt;

      
#include &lt;org/allbinary/game/input/event/GameKeyEvent.h&gt;

      
#include &lt;org/allbinary/game/input/event/GameKeyEventHandler.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12096">
<xsl:text>
      
#include &lt;org/allbinary/game/layer/special/Special1GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/special/Special2GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/special/SpecialFireGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/special/SpecialLeftGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/special/SpecialRightGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/special/SpecialUpGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempMapMovementBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempMovementBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/multiplayer/layer/RemoteInfo.h&gt;

      
#include &lt;org/allbinary/game/physics/acceleration/BasicAccelerationProperties.h&gt;

      
#include &lt;org/allbinary/game/physics/velocity/VelocityProperties.h&gt;

      
#include &lt;org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellType.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/view/ViewPosition.h&gt;

      
#include &lt;org/allbinary/view/ViewPositionBase.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/TopViewCharacterInterface.h")
#include "org/allbinary/game/layer/TopViewCharacterInterface.h"
#elif __has_include("TopViewCharacterInterface.h")
#include "TopViewCharacterInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


GDCustomGameLayer::GDCustomGameLayer(int32_t layoutIndex, Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, RemoteInfo* remoteInfo, std::vector&lt;Group*&gt; groupInterface, std::string gdName, std::vector&lt;AnimationInterfaceFactoryInterface*&gt; animationInterfaceFactoryInterfaceArray, std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; rectangleArrayOfArrays, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool resetAnimationBehavior) : GDGameLayer(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, new VelocityProperties(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition::getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior), basicGeographicMapUtil(BasicGeographicMapUtil::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), groupCommonFactory(GroupCommonFactory::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    Features* features = Features::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

    bool isThreed = false;;
    

                        if(features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_2D_AND_3D) || features-&gt;isFeature(openGLFeatureFactory-&gt;OPENGL_3D))
                        
                                    {
                                    isThreed= true;
    

                                    }
                                

                        if(layoutIndex == 0)
                        
                                    {
                                    this-&gt;handleLayout0();
    
this-&gt;scale= GDConfig::getInstance()-&gt;getScaleThreed(GD0LayoutUtil::getInstance()-&gt;scale);
    

                                    }
                                

                        if(layoutIndex == 1)
                        
                                    {
                                    this-&gt;handleLayout1();
    
this-&gt;scale= GDConfig::getInstance()-&gt;getScaleThreed(GD1LayoutUtil::getInstance()-&gt;scale);
    

                                    }
                                
}


    auto GDCustomGameLayer::onMeasure() -&gt; void{

    TextInterface* textInterface = (dynamic_cast&lt;TextInterface*&gt;(this-&gt;initIndexedAnimationInterfaceArrayP[0]));;
    
this-&gt;gdObject-&gt;width= static_cast&lt;int32_t&gt;((textInterface-&gt;getWidth() /this-&gt;scale));
    
this-&gt;gdObject-&gt;height= textInterface-&gt;getFontHeight();
    
this-&gt;setWidth(this-&gt;gdObject-&gt;width);
    
this-&gt;setHeight(this-&gt;gdObject-&gt;height);
    
}


    auto GDCustomGameLayer::upp() -&gt; void{
}


    auto GDCustomGameLayer::leftp() -&gt; void{
}


    auto GDCustomGameLayer::rightp() -&gt; void{
}


                //@Throws(Exception.constructor)
            
    auto GDCustomGameLayer::reset() -&gt; void{
}


    auto GDCustomGameLayer::terrainMove(std::vector&lt;BasicGeographicMap*&gt; geographicMapInterfaceArray, std::vector&lt;GeographicMapCellType*&gt; geographicMapCellTypeArray, int32_t dx, int32_t dy) -&gt; void{
}


                //@Throws(Exception.constructor)
            
    auto GDCustomGameLayer::terrainEvent(int32_t dx, int32_t dy, std::vector&lt;BasicGeographicMap*&gt; geographicMapInterfaceArray, std::vector&lt;GeographicMapCellType*&gt; geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition) -&gt; void{
}


    auto GDCustomGameLayer::setValue(int32_t value) -&gt; void{
(dynamic_cast&lt;GDSliderAnimationBehavior*&gt;(this-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()))-&gt;setValue(value);
    
}


    auto GDCustomGameLayer::Value() -&gt; int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return (dynamic_cast&lt;GDSliderAnimationBehavior*&gt;(this-&gt;getDimensionalBehavior()-&gt;getAnimationBehavior()))-&gt;Value();;
}


    auto GDCustomGameLayer::handleLayout0() -&gt; void{
}


    auto GDCustomGameLayer::handleLayout1() -&gt; void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDCUSTOMGAMELAYER_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
