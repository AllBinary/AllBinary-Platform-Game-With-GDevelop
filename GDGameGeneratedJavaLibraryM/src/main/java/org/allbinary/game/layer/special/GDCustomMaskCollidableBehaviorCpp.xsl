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
<xsl:call-template name="part12093"/>
<xsl:call-template name="part28312"/>
<xsl:call-template name="part45180"/>
<xsl:call-template name="part58419"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
class Graphics;
class GDGameGlobals;
#include &lt;org/allbinary/game/collision/CollidableBaseBehavior.h&gt;
class CollidableInterfaceCompositeInterface;
class Group;


class CollidableCompositeLayer;
class GDCustomGameLayer;
class GDNode;

class GPoint;
class Rectangle;
class BasicColor;
class BasicColorFactory;
class BasicColorSetUtil;
class ForcedLogUtil;


class StringMaker;
class StringUtil;
class RectangleCollisionUtil;




class ViewPositionBase;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h") &amp;&amp; __has_include("GDConditionWithGroupActions.h")
#include "GDConditionWithGroupActions.h"
#else
class GDConditionWithGroupActions;
#endif
#if !__has_include("org/allbinary/game/layer/special/GDCustomCollidableBehavior.h") &amp;&amp; __has_include("GDCustomCollidableBehavior.h")
#include "GDCustomCollidableBehavior.h"
#else
class GDCustomCollidableBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h") &amp;&amp; __has_include("CollidableDestroyableDamageableLayer.h")
#include "CollidableDestroyableDamageableLayer.h"
#else
class CollidableDestroyableDamageableLayer;
#endif
#if !__has_include("org/allbinary/game/layer/special/TempGameLayerUtil.h") &amp;&amp; __has_include("TempGameLayerUtil.h")
#include "TempGameLayerUtil.h"
#else
class TempGameLayerUtil;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDCustomMaskCollidableBehavior: public CollidableBaseBehavior {

    private: StringUtil* stringUtil;

    private: RectangleCollisionUtil* rectangleCollisionUtil;

    public: GDConditionWithGroupActions* conditionWIthGroupActions = {};

public: GDCustomMaskCollidableBehavior(GDConditionWithGroupActions* collidableBehavior, bool collidable);

    public: void update();

    public: bool isCollision(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer);

    public: bool isCollision2(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer);

                //@Throws(Exception.constructor)
            
    public: void collide(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer);

    public: bool isCollisionInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface);

                //@Throws(Exception.constructor)
            
    public: void collideInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface);

    private: BasicColor* COLLISION_MASK_COLOR;

    /*protected*/ public: BasicColorSetUtil* basicColorUtil;

    public: void paint(CollidableCompositeLayer* ownerLayer, Graphics* graphics);

    public: std::string toString(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer, StringMaker* stringBuilder);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/collision/CollidableBaseBehavior.h&gt;)
#include &lt;org/allbinary/game/collision/CollidableBaseBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/collision/CollidableInterfaceCompositeInterface.h&gt;)
#include &lt;org/allbinary/game/collision/CollidableInterfaceCompositeInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/identification/Group.h&gt;)
#include &lt;org/allbinary/game/identification/Group.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;)
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/GPoint.h&gt;)
#include &lt;org/allbinary/graphics/GPoint.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/ForcedLogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/ForcedLogUtil.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/math/RectangleCollisionUtil.h&gt;)
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/view/ViewPositionBase.h&gt;)
#include &lt;org/allbinary/view/ViewPositionBase.h&gt;
#endif

#if __has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h")
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#endif
#if __has_include("org/allbinary/game/layer/special/GDCustomCollidableBehavior.h")
#include "org/allbinary/game/layer/special/GDCustomCollidableBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h")
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/special/TempGameLayerUtil.h")
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#endif

        #endif
//@@ABSOURCE@@
/* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/game/layer/pickup/PickupLayer.h&gt;
#include &lt;org/allbinary/game/layer/weapon/WeaponLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/compound/AutoCompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/CompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageSegmentAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/animation/VectorBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h&gt;
#include &lt;org/allbinary/game/view/TileLayerPositionIntoViewPosition.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/view/StaticViewPosition.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/CompoundIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/ScrollBarAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SliderAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageArrayAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/image/TweenedImageAnimation.h&gt;
#include &lt;org/allbinary/animation/RotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/VectorAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h&gt;
#include &lt;org/allbinary/game/input/PlayerInput.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/view/ViewPosition.h&gt;
#include &lt;org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/graphics/CustomGPoint.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/layer/relationship/RelativeLayerRelationship.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;
#include &lt;org/microemu/util/RecordStoreImpl.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12093">
<xsl:text>            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameGlobals.h&gt;

      
#include &lt;org/allbinary/game/collision/CollidableBaseBehavior.h&gt;

      
#include &lt;org/allbinary/game/collision/CollidableInterfaceCompositeInterface.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupInterface.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorSetUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/ForcedLogUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellType.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h&gt;

      
#include &lt;org/allbinary/view/ViewPositionBase.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h")
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#elif __has_include("GDConditionWithGroupActions.h")
#include "GDConditionWithGroupActions.h"
#endif
#if __has_include("org/allbinary/game/layer/special/GDCustomCollidableBehavior.h")
#include "org/allbinary/game/layer/special/GDCustomCollidableBehavior.h"
#elif __has_include("GDCustomCollidableBehavior.h")
#include "GDCustomCollidableBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h")
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#elif __has_include("CollidableDestroyableDamageableLayer.h")
#include "CollidableDestroyableDamageableLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/special/TempGameLayerUtil.h")
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#elif __has_include("TempGameLayerUtil.h")
#include "TempGameLayerUtil.h"
#endif


GDCustomMaskCollidableBehavior::GDCustomMaskCollidableBehavior(GDConditionWithGroupActions* collidableBehavior, bool collidable) : CollidableBaseBehavior(collidable), stringUtil(StringUtil::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), COLLISION_MASK_COLOR(BasicColorFactory::getInstance()-&gt;YELLOW), basicColorUtil(BasicColorSetUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;conditionWIthGroupActions= collidableBehavior;
    
}


    auto GDCustomMaskCollidableBehavior::update() -&gt; void{



                            throw RuntimeException(this-&gt;commonStrings-&gt;NOT_IMPLEMENTED);
                    
}


    auto GDCustomMaskCollidableBehavior::isCollision(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) -&gt; bool{

                        if(ownerLayer == collisionLayer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();;
    

    GDCustomGameLayer* customGameLayer = (dynamic_cast&lt;GDCustomGameLayer*&gt;(collisionLayer));;
    

    GDCustomGameLayer* collisionMaskCustomGameLayer2 = dynamic_cast&lt;GDCustomGameLayer*&gt;(ownerLayer);;
    

    int32_t frame = collisionMaskCustomGameLayer2-&gt;getIndexedAnimationInterface()-&gt;getFrame();;
    

    Rectangle* ownerMaskRectangle = collisionMaskCustomGameLayer2-&gt;rectangleArrayOfArrays[collisionMaskCustomGameLayer2-&gt;gdObject-&gt;animation][frame];;
    

    GPoint* ownerMaskPoint = ownerMaskRectangle-&gt;getPoint();;
    

    ViewPositionBase* ownerViewPosition = ownerLayer-&gt;getViewPosition();;
    

    int32_t ownerViewX = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); return receiver-&gt;getX(values...); }(ownerViewPosition));;
    

    int32_t ownerViewY = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); return receiver-&gt;getY(values...); }(ownerViewPosition));;
    

    ViewPositionBase* viewPosition = customGameLayer-&gt;getViewPosition();;
    

    int32_t viewX = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); return receiver-&gt;getX(values...); }(viewPosition));;
    

    int32_t viewY = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); return receiver-&gt;getY(values...); }(viewPosition));;
    

                        if(customGameLayer-&gt;hasCollisionMask())
                        
                                    {
                                    
    int32_t frame2 = customGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();;
    

    Rectangle* maskRectangle = customGameLayer-&gt;rectangleArrayOfArrays[customGameLayer-&gt;gdObject-&gt;animation][frame2];;
    

    GPoint* maskPoint = maskRectangle-&gt;getPoint();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;rectangleCollisionUtil-&gt;isCollision(ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)), ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getWidth(), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getHeight(), viewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(maskPoint)), viewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(maskPoint)), viewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(maskPoint)) +maskRectangle-&gt;getWidth(), viewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(maskPoint)) +maskRectangle-&gt;getHeight());;
</xsl:text>
</xsl:template>

<xsl:template name="part28312">
<xsl:text>
                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;rectangleCollisionUtil-&gt;isCollision(ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)), ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getWidth(), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getHeight(), viewX, viewY, viewX +customGameLayer-&gt;getWidth(), viewY +customGameLayer-&gt;getHeight());;

                        }
                            
}


    auto GDCustomMaskCollidableBehavior::isCollision2(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) -&gt; bool{

                        if(ownerLayer == collisionLayer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDCustomGameLayer* customGameLayer = (dynamic_cast&lt;GDCustomGameLayer*&gt;(collisionLayer));;
    

                        if((dynamic_cast&lt;GDCustomCollidableBehavior*&gt;(customGameLayer-&gt;getCollidableInferface()))-&gt;conditionWIthGroupActions-&gt;groupWithActionsList-&gt;size() &gt; 0)
                        
                                    {
                                    
                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getGroupInterface(values...)) { if (auto* widget = dynamic_cast&lt;CollidableDestroyableDamageableLayer*&gt;(receiver)) return widget-&gt;CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver-&gt;getGroupInterface(values...); }(ownerLayer))[0] != ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getGroupInterface(values...)) { if (auto* widget = dynamic_cast&lt;CollidableDestroyableDamageableLayer*&gt;(receiver)) return widget-&gt;CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver-&gt;getGroupInterface(values...); }(collisionLayer))[0])
                        
                                    {
                                    
    GDCustomGameLayer* collisionMackCustomGameLayer = dynamic_cast&lt;GDCustomGameLayer*&gt;(ownerLayer);;
    

    int32_t frame = collisionMackCustomGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();;
    

    Rectangle* ownerMaskRectangle = collisionMackCustomGameLayer-&gt;rectangleArrayOfArrays[collisionMackCustomGameLayer-&gt;gdObject-&gt;animation][frame];;
    

    GPoint* ownerMaskPoint = ownerMaskRectangle-&gt;getPoint();;
    

    ViewPositionBase* ownerViewPosition = ownerLayer-&gt;getViewPosition();;
    

    int32_t ownerViewX = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); return receiver-&gt;getX(values...); }(ownerViewPosition));;
    

    int32_t ownerViewY = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); return receiver-&gt;getY(values...); }(ownerViewPosition));;
    

    ViewPositionBase* viewPosition = customGameLayer-&gt;getViewPosition();;
    

    int32_t viewX = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); return receiver-&gt;getX(values...); }(viewPosition));;
    

    int32_t viewY = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); return receiver-&gt;getY(values...); }(viewPosition));;
    

                        if(customGameLayer-&gt;hasCollisionMask())
                        
                                    {
                                    
    int32_t frame2 = customGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();;
    

    Rectangle* maskRectangle = customGameLayer-&gt;rectangleArrayOfArrays[customGameLayer-&gt;gdObject-&gt;animation][frame2];;
    

    GPoint* maskPoint = maskRectangle-&gt;getPoint();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;rectangleCollisionUtil-&gt;isCollision(ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)), ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getWidth(), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getHeight(), viewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(maskPoint)), viewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(maskPoint)), viewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(maskPoint)) +maskRectangle-&gt;getWidth(), viewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(maskPoint)) +maskRectangle-&gt;getHeight());;
</xsl:text>
</xsl:template>

<xsl:template name="part45180">
<xsl:text>
                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;rectangleCollisionUtil-&gt;isCollision(ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)), ownerViewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getWidth(), ownerViewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)) +ownerMaskRectangle-&gt;getHeight(), viewX, viewY, viewX +customGameLayer-&gt;getWidth(), viewY +customGameLayer-&gt;getHeight());;

                        }
                            

                                    }
                                

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDCustomMaskCollidableBehavior::collide(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) -&gt; void{

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isDestroyed(values...)) { if (auto* widget = dynamic_cast&lt;GDGameLayer*&gt;(receiver)) return widget-&gt;GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast&lt;PickupLayer*&gt;(receiver)) return widget-&gt;PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast&lt;WeaponLayer*&gt;(receiver)) return widget-&gt;WeaponLayer::isDestroyed(values...); return receiver-&gt;isDestroyed(values...); }((dynamic_cast&lt;CollidableDestroyableDamageableLayer*&gt;(collisionLayer)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isDestroyed(values...)) { if (auto* widget = dynamic_cast&lt;GDGameLayer*&gt;(receiver)) return widget-&gt;GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast&lt;PickupLayer*&gt;(receiver)) return widget-&gt;PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast&lt;WeaponLayer*&gt;(receiver)) return widget-&gt;WeaponLayer::isDestroyed(values...); return receiver-&gt;isDestroyed(values...); }((dynamic_cast&lt;CollidableDestroyableDamageableLayer*&gt;(ownerLayer)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this-&gt;conditionWIthGroupActions-&gt;groupWithActionsList-&gt;size() &gt; 0)
                        
                                    {
                                    
    std::vector&lt;Group*&gt; groupInterfaceArray = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getGroupInterface(values...)) { if (auto* widget = dynamic_cast&lt;CollidableDestroyableDamageableLayer*&gt;(receiver)) return widget-&gt;CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver-&gt;getGroupInterface(values...); }(collisionLayer));;
    

    int32_t size = static_cast&lt;int32_t&gt;(groupInterfaceArray.size());;
    

    int32_t indexOfGroup= 0;;
    

    GDNode* node;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
indexOfGroup= JavaString::indexOf(this-&gt;conditionWIthGroupActions-&gt;groupWithActionsList, groupInterfaceArray[index]);
    

                        if(indexOfGroup &gt;= 0)
                        
                                    {
                                    node= (dynamic_cast&lt;GDNode*&gt;(this-&gt;conditionWIthGroupActions-&gt;actionForGroupsList-&gt;get(indexOfGroup)));
    

                        if(true)
                        
                                    throw RuntimeException();
                                

    TempGameLayerUtil* tempGameLayerUtil = TempGameLayerUtil::getInstance();;
    
tempGameLayerUtil-&gt;clear();
    
tempGameLayerUtil-&gt;gameLayerArray[0]= ownerLayer;
    
tempGameLayerUtil-&gt;gameLayerArray[1]= collisionLayer;
    
tempGameLayerUtil-&gt;clear2();
    

                                    }
                                
}


                                    }
                                
                        else {
                            
                        }
                            
}


    auto GDCustomMaskCollidableBehavior::isCollisionInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) -&gt; bool{
ForcedLogUtil::log("No Longer Used", this);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDCustomMaskCollidableBehavior::collideInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) -&gt; void{
ForcedLogUtil::log("No Longer Used", this);
    
}


    auto GDCustomMaskCollidableBehavior::paint(CollidableCompositeLayer* ownerLayer, Graphics* graphics) -&gt; void{

        try {
            
    GDCustomGameLayer* customGameLayer = dynamic_cast&lt;GDCustomGameLayer*&gt;(ownerLayer);;
    

    int32_t frame = customGameLayer-&gt;getIndexedAnimationInterface()-&gt;getFrame();;
    

    Rectangle* ownerMaskRectangle = customGameLayer-&gt;rectangleArrayOfArrays[customGameLayer-&gt;gdObject-&gt;animation][frame];;
    

    GPoint* ownerMaskPoint = ownerMaskRectangle-&gt;getPoint();;
    

    ViewPositionBase* viewPosition = ownerLayer-&gt;getViewPosition();;
    

    int32_t viewX = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); return receiver-&gt;getX(values...); }(viewPosition));;
    

    int32_t viewY = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); return receiver-&gt;getY(values...); }(viewPosition));;
    
this-&gt;basicColorUtil-&gt;setBasicColorP(graphics, COLLISION_MASK_COLOR);
    
graphics-&gt;drawRect(viewX +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(ownerMaskPoint)), viewY +([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(ownerMaskPoint)), ownerMaskRectangle-&gt;getWidth(), ownerMaskRectangle-&gt;getHeight());
</xsl:text>
</xsl:template>

<xsl:template name="part58419">
<xsl:text>    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION +ownerLayer-&gt;getName(), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}


    auto GDCustomMaskCollidableBehavior::toString(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer, StringMaker* stringBuilder) -&gt; std::string{

    int32_t size = ownerLayer-&gt;getGroupInterface().size();;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
stringBuilder-&gt;append(this-&gt;stringUtil-&gt;toString(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getGroupInterface(values...)) { if (auto* widget = dynamic_cast&lt;CollidableDestroyableDamageableLayer*&gt;(receiver)) return widget-&gt;CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver-&gt;getGroupInterface(values...); }(ownerLayer))[index]));
    
}

stringBuilder-&gt;append(" != ");
    
size= collisionLayer-&gt;getGroupInterface().size();
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
stringBuilder-&gt;append(this-&gt;stringUtil-&gt;toString(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getGroupInterface(values...)) { if (auto* widget = dynamic_cast&lt;CollidableDestroyableDamageableLayer*&gt;(receiver)) return widget-&gt;CollidableDestroyableDamageableLayer::getGroupInterface(values...); return receiver-&gt;getGroupInterface(values...); }(collisionLayer))[index]));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(stringBuilder);;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCUSTOMMASKCOLLIDABLEBEHAVIOR_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
