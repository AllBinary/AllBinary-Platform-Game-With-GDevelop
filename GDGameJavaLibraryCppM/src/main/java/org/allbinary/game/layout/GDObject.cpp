
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot   
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDObject.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h>
#include <org/allbinary/game/view/TileLayerPositionIntoViewPosition.h>
#include <org/allbinary/view/StaticViewPosition.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/view/ViewPosition.h>
#include <org/allbinary/game/ag/layer/hud/basic/health/HealthHudWidget.h>
#include <org/allbinary/game/ag/layer/hud/basic/life/LivesHudWidget.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layout/OffsetBehavior.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/graphics/CustomGPoint.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/layer/relationship/RelativeLayerRelationship.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/AndroidUtil.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/behavior/GDBehavior.h>

      
#include <org/allbinary/game/layer/behavior/GDBehaviorUtil.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/graphics/GraphicsStrings.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/math/NoDecimalTrigTable.h>

      
#include <org/allbinary/math/PositionStrings.h>

      
#include <org/allbinary/string/CommonLabels.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/GDInitialVariables.h")
#include "org/allbinary/game/layout/GDInitialVariables.h"
#elif __has_include("GDInitialVariables.h")
#include "GDInitialVariables.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseOffsetBehavior.h")
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#elif __has_include("BaseOffsetBehavior.h")
#include "BaseOffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/OffsetBehavior.h")
#include "org/allbinary/game/layout/OffsetBehavior.h"
#elif __has_include("OffsetBehavior.h")
#include "OffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#elif __has_include("GDConfig.h")
#include "GDConfig.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObjectStrings.h")
#include "org/allbinary/game/layout/GDObjectStrings.h"
#elif __has_include("GDObjectStrings.h")
#include "GDObjectStrings.h"
#endif


GDObject::GDObject(int32_t width, int32_t height, std::string name, std::string type) : logUtil(LogUtil::getInstance()), noDecimalTrigTable(NoDecimalTrigTable::getInstance()), initialVariables(GDInitialVariables::getInstance()), behaviorArray(std::vector<GDBehavior*>(GDBehaviorUtil::getInstance()->MAX)), isBehaviorEnabledArray(std::vector<bool>(10)), hasBehaviorArray(std::vector<bool>(10)), basicColor(BasicColorFactory::getInstance()->NULL_COLOR), offsetX(GDConfig::getInstance()->getInverseScale()){
this->name= name;
    
this->type= type;
    
this->updateSize(width, height);
    

    Features* features = Features::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

                        if(features->isFeature(openGLFeatureFactory->OPENGL_2D_AND_3D) || features->isFeature(openGLFeatureFactory->OPENGL_3D))
                        
                                    {
                                    this->offsetBehavior= BaseOffsetBehavior::getInstance();
    

                                    }
                                
                        else {
                            this->offsetBehavior= OffsetBehavior::getInstance();
    

                        }
                            
}


    auto GDObject::set(std::string unknown, int32_t x, int32_t y, int32_t zOrder) -> void{
this->xP= x;
    
this->yP= y;
    
this->zOrder= zOrder;
    
}


    auto GDObject::updateScale(float scaleX, float scaleY) -> void{
this->initScaleX= scaleX;
    
this->initScaleY= scaleY;
    
this->updateSize(static_cast<int32_t>((this->width *scaleX)), static_cast<int32_t>((this->height *scaleY)));
    
}


    auto GDObject::updateSize(int32_t width, int32_t height) -> void{
this->width= width;
    
this->height= height;
    
this->halfWidth= width /2;
    
this->halfHeight= height /2;
    
}


    auto GDObject::ForceAngle() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->forceAngle;
}


    auto GDObject::getAnimationFromIndex(int32_t index) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return StringUtil::getInstance()->EMPTY_STRING;
}


    auto GDObject::getAnimation(std::string animationName) -> std::string{



                            throw RuntimeException();
                    
}


    auto GDObject::setAnimation(std::string animationName) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDObject::Width(Graphics* graphicsCanBeNull) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->width;
}


    auto GDObject::Height(Graphics* graphicsCanBeNull) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->height;
}


    auto GDObject::setX(double x) -> void{
this->setX(static_cast<int32_t>(x));
    
}


    auto GDObject::setX(int32_t x) -> void{
this->xP= x;
    
}


    auto GDObject::setY(double y) -> void{
this->setY(static_cast<int32_t>(y));
    
}


    auto GDObject::setY(int32_t y) -> void{
this->yP= y;
    
}


    auto GDObject::X() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->xP;
}


    auto GDObject::Y() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->yP;
}


    auto GDObject::X2() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->xP +this->width;
}


    auto GDObject::Y2() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->yP +this->height;
}


    auto GDObject::PointX(GPoint* point) -> int32_t{

    int32_t adjustedAngle = this->angleP;;
    

        while(adjustedAngle > 359)
        {
adjustedAngle -= 360;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle += 360;
    
}


    int32_t x = static_cast<int32_t>((this->noDecimalTrigTable->cos(adjustedAngle) *(([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)) -this->halfWidth -(this->halfWidth /2)))) /this->noDecimalTrigTable->SCALE;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>((this->xP +(x *this->offsetX) +([](auto* receiver, auto&&... values) -> decltype(receiver->PointX(values...)) { if (auto* widget = dynamic_cast<OffsetBehavior*>(receiver)) return widget->OffsetBehavior::PointX(values...); return receiver->PointX(values...); }(this->offsetBehavior, this->halfWidth))));
}


    auto GDObject::PointY(GPoint* point) -> int32_t{

    int32_t adjustedAngle = this->angleP;;
    

        while(adjustedAngle > 359)
        {
adjustedAngle -= 360;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle += 360;
    
}


                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)) > this->halfWidth)
                        
                                    {
                                    
    int32_t y = static_cast<int32_t>((this->noDecimalTrigTable->sin(adjustedAngle) *(([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point)) -(this->halfHeight /2)))) /this->noDecimalTrigTable->SCALE;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>((this->yP +(y *this->offsetY) +([](auto* receiver, auto&&... values) -> decltype(receiver->PointY(values...)) { if (auto* widget = dynamic_cast<OffsetBehavior*>(receiver)) return widget->OffsetBehavior::PointY(values...); return receiver->PointY(values...); }(this->offsetBehavior, this->halfHeight))));

                                    }
                                
                        else {
                            
    int32_t y = static_cast<int32_t>((this->noDecimalTrigTable->sin(adjustedAngle) * -(([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point)) -(this->halfHeight /2)))) /this->noDecimalTrigTable->SCALE;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>((this->yP +(y *this->offsetY) +([](auto* receiver, auto&&... values) -> decltype(receiver->PointY(values...)) { if (auto* widget = dynamic_cast<OffsetBehavior*>(receiver)) return widget->OffsetBehavior::PointY(values...); return receiver->PointY(values...); }(this->offsetBehavior, this->halfHeight))));

                        }
                            
}


    auto GDObject::setAngle(int16_t angle) -> void{
this->angleP= angle;
    
}


    auto GDObject::setAngle(int16_t angle, GDGameLayer* gameLayer) -> void{
this->updateSinceSetAngle= false;
    

    int16_t adjustedAngle = angle;;
    

        while(adjustedAngle > 359)
        {
adjustedAngle -= 360;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle += 360;
    
}

this->angleP= adjustedAngle;
    
gameLayer->setRotation(adjustedAngle);
    
}


    auto GDObject::Angle(GDGameLayer* gameLayer) -> int16_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->angleP;
}


    auto GDObject::Angle() -> int16_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->angleP;
}


    auto GDObject::Variable(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDObject::Variable(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDObject::VariableChildCount(std::vector<int32_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(array.size());
}


    auto GDObject::VariableChildCount(std::vector<std::string> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(array.size());
}


    auto GDObject::ObjectName() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->name;
}


    auto GDObject::reset() -> void{
}


    auto GDObject::getBehavior(int32_t index) -> GDBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast<GDBehavior*>(this->behaviorArray[index]);
}


    auto GDObject::toShortString() -> std::string{

    CommonSeps* commonSeps = CommonSeps::getInstance();;
    

    GDObjectStrings* gdObjectStrings = GDObjectStrings::getInstance();;
    

    PositionStrings* positionStrings = PositionStrings::getInstance();;
    

    CommonLabels* commonLabels = CommonLabels::getInstance();;
    

    StringMaker* stringBuilder = new StringMaker();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(stringBuilder->append(gdObjectStrings->GDOBJECT)->append(CommonSeps::getInstance()->COLON)->append(this->name)->append(commonSeps->SPACE)->append(positionStrings->X_LABEL)->appendint(this->xP)->append(positionStrings->Y_LABEL)->appendint(this->yP)->append(commonLabels->WIDTH_LABEL)->appendint(this->width)->append(commonLabels->HEIGHT_LABEL)->appendint(this->height));;
}


    auto GDObject::toString() -> std::string{

    CommonSeps* commonSeps = CommonSeps::getInstance();;
    

    GraphicsStrings* graphicsStrings = GraphicsStrings::getInstance();;
    

    PositionStrings* positionStrings = PositionStrings::getInstance();;
    

    CommonLabels* commonLabels = CommonLabels::getInstance();;
    

    GDObjectStrings* gdObjectStrings = GDObjectStrings::getInstance();;
    

    StringMaker* stringBuilder = new StringMaker();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(stringBuilder->append(gdObjectStrings->GDOBJECT)->append(CommonSeps::getInstance()->COLON)->append(this->name)->appendint(this->hashCode())->append(commonSeps->SPACE)->append(positionStrings->X_LABEL)->appendint(this->xP)->append(positionStrings->Y_LABEL)->appendint(this->yP)->append(commonSeps->SPACE)->append(positionStrings->Z_LABEL)->appendint(this->zOrder)->append(commonSeps->SPACE)->append(commonLabels->WIDTH_LABEL)->appendint(this->width)->append(commonSeps->SPACE)->append(commonLabels->HEIGHT_LABEL)->appendint(this->height)->append(commonSeps->SPACE)->append(commonLabels->WIDTH_LABEL)->appendint(this->halfWidth)->append(commonSeps->SPACE)->append(commonLabels->HEIGHT_LABEL)->appendint(this->halfHeight)->append(commonSeps->SPACE)->append(graphicsStrings->ANIMATION)->appendint(this->animation)->append(commonSeps->SPACE)->append(graphicsStrings->ANGLE)->append(commonSeps->COLON)->appendint(this->angleP)->append(commonSeps->SPACE)->append(graphicsStrings->MOVEMENT_ANGLE)->append(commonSeps->COLON)->appendint(this->movement_angle)->append(commonSeps->SPACE)->append(graphicsStrings->ROTATION)->append(commonSeps->COLON)->appendfloat(this->rotationP)->append(commonSeps->SPACE)->append(graphicsStrings->OPACITY)->append(commonSeps->COLON)->appendfloat(this->opacity));;
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_CPP
