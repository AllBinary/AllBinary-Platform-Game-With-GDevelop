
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
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/AndroidUtil.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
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
#if __has_include("org/allbinary/game/layout/GDVideoTimeline.h")
#include "org/allbinary/game/layout/GDVideoTimeline.h"
#elif __has_include("GDVideoTimeline.h")
#include "GDVideoTimeline.h"
#endif
#if __has_include("org/allbinary/game/layout/GDTurret.h")
#include "org/allbinary/game/layout/GDTurret.h"
#elif __has_include("GDTurret.h")
#include "GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layout/OffsetBehavior.h")
#include "org/allbinary/game/layout/OffsetBehavior.h"
#elif __has_include("OffsetBehavior.h")
#include "OffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObjectStrings.h")
#include "org/allbinary/game/layout/GDObjectStrings.h"
#elif __has_include("GDObjectStrings.h")
#include "GDObjectStrings.h"
#endif
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#elif __has_include("GDConfig.h")
#include "GDConfig.h"
#endif


GDObject::GDObject(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        decltype(GDObject::NO_SHARED_FRAME) GDObject::NO_SHARED_FRAME __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<GDWorldImage*>(0));
decltype(GDObject::NO_TURRETS) GDObject::NO_TURRETS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<GDTurret*>(0));

    auto GDObject::configureTurret(std::string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) -> void{

    JavaArray<GDTurret*> configured = (JavaTemps(), JavaArray<GDTurret*>(JavaTemps().keep(this->turrets.javaLength() +1)));;
    
(JavaTemps(), System.arraycopy(javaRaw(this->turrets), int32_t(0), configured, int32_t(0), JavaTemps().keep(this->turrets.javaLength())));
    
(JavaTemps(), configured[this->turrets.javaLength()]= javaFresh(JavaNew<GDTurret>(name, minimum, maximum, speedMax, acceleration, deceleration, rotate).get()));
    
this->turrets= configured;
    
}


    auto GDObject::turret(std::string name) -> GDTurret*{

                        for (JavaFin<GDTurret*> turret : javaRange([&] { return javaIterable(javaRaw(this->turrets)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(turret->name), name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(turret);

                                    }
                                
}

throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unknown turret ") +JavaString::valueOf(name))));
}


    auto GDObject::configureClip(int32_t frames, int32_t strip, double rate, bool loop, double volume) -> void{
(JavaTemps(), this->video= javaFresh(JavaNew<GDVideoTimeline>(frames, strip, rate, loop, volume).get()));
    
}


GDObject::GDObject(int32_t width, int32_t height, std::string name, std::string type) : GDObject(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(width, height, name, type));
        }
        
auto GDObject::javaConstruct(int32_t width, int32_t height, std::string name, std::string type) -> void
            {
        (JavaTemps(), this->javaFields());
this->name= name;
    
this->type= type;
    
(JavaTemps(), this->updateSize(width, height));
    

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

    JavaFin<OpenGLFeatureFactory*> openGLFeatureFactory = (JavaTemps(), javaFresh(OpenGLFeatureFactory::getInstance()));;
    

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_2D_AND_3D)) || features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_3D))))
                        
                                    {
                                    (JavaTemps(), this->offsetBehavior= javaFresh(BaseOffsetBehavior::getInstance()));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->offsetBehavior= javaFresh(OffsetBehavior::getInstance()));
    

                        }
                            
}


    auto GDObject::set(std::string unknown, double x, double y, int32_t zOrder) -> void{
(JavaTemps(), this->set(unknown, javaNumberCast<int32_t>(x), javaNumberCast<int32_t>(y), zOrder));
    
}


    auto GDObject::set(std::string unknown, int32_t x, int32_t y, int32_t zOrder) -> void{
this->xP= x;
    
this->yP= y;
    
this->remainderX= 0;
    
this->remainderY= 0;
    
this->zOrder= zOrder;
    
this->placementDepthBase= 0;
    
}


    auto GDObject::updateScale(float scaleX, float scaleY) -> void{
this->initScaleX= scaleX;
    
this->initScaleY= scaleY;
    
(JavaTemps(), this->updateSize(javaNumberCast<int32_t>((this->width *scaleX)), javaNumberCast<int32_t>((this->height *scaleY))));
    
}


    auto GDObject::updateSize(int32_t width, int32_t height) -> void{
this->width= width;
    
this->height= height;
    
this->halfWidth= width /2;
    
this->halfHeight= height /2;
    
}


    auto GDObject::hasEffect(std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDObject::usesMultipleDirections() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDObject::Direction() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->directionOrAngle());;
}


    auto GDObject::Animation() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->animation;
}


    auto GDObject::directionOrAngle() -> int32_t{

    int32_t angle = (JavaTemps(), this->Angle());;
    

                        if((JavaTemps(), this->usesMultipleDirections()))
                        
                                    {
                                    
    int32_t normalized = (JavaTemps(), javaRemainder(((angle % 360) +360), 360));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaRemainder(((normalized +22) /45), 8));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return angle;
}


    auto GDObject::ForceAngle() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->forceAngle;
}


    auto GDObject::animationFrameCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDObject::setAnimationByIndex(int32_t index) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->setAnimation(JavaTemps().keep(this->getAnimationFromIndex(index))));;
}


    auto GDObject::getAnimationFromIndex(int32_t index) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING);
}


    auto GDObject::getAnimation(std::string animationName) -> std::string{
throw (JavaTemps(), RuntimeException());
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


    auto GDObject::addX(double change) -> void{
this->remainderX += change;
    

    int32_t delta = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(javaRaw(this->remainderX)))));;
    
this->remainderX -= delta;
    
this->xP += delta;
    
}


    auto GDObject::setX(double x) -> void{
(JavaTemps(), this->setX(javaNumberCast<int32_t>(x)));
    
}


    auto GDObject::setX(int32_t x) -> void{
this->xP= x;
    
}


    auto GDObject::addY(double change) -> void{
this->remainderY += change;
    

    int32_t delta = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(javaRaw(this->remainderY)))));;
    
this->remainderY -= delta;
    
this->yP += delta;
    
}


    auto GDObject::setY(double y) -> void{
(JavaTemps(), this->setY(javaNumberCast<int32_t>(y)));
    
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


    auto GDObject::AngleToObject(GDObject* other) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(other)->CenterX())); return this->AngleToPosition(std::move(javaOrdered1), JavaTemps().keep(javaHere(other)->CenterY())); }());;
}


    auto GDObject::AngleToPosition(int32_t x, int32_t y) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(Math::toDegrees(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(y -this->CenterY())); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep(x -this->CenterX())); }())))))));
}


    auto GDObject::BoundingBoxLeft() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->X());;
}


    auto GDObject::BoundingBoxBottom() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->Y2());;
}


    auto GDObject::BoundingBoxTop() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->Y());;
}


    auto GDObject::XFromAngleAndDistance(double degrees, double distance) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CenterX())); return javaOrdered1 +distance *Math::cos(JavaTemps().keep(Math::toRadians(degrees))); }());
}


    auto GDObject::YFromAngleAndDistance(double degrees, double distance) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CenterY())); return javaOrdered1 +distance *Math::sin(JavaTemps().keep(Math::toRadians(degrees))); }());
}


    auto GDObject::BoundingBoxCenterX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CenterX());;
}


    auto GDObject::BoundingBoxCenterY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CenterY());;
}


    auto GDObject::BoundingBoxRight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->X2());;
}


    auto GDObject::ScaleX() -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->scaleX;
}


    auto GDObject::ScaleY() -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->scaleY;
}

decltype(GDObject::NO_PARTS) GDObject::NO_PARTS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<JavaArray<double>>(0));
decltype(GDObject::NO_ANIMATION_PARTS) GDObject::NO_ANIMATION_PARTS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<JavaArray<JavaArray<double>>>(0));

    auto GDObject::collisionParts() -> JavaArray<JavaArray<double>>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->animation >= 0 && this->animation < this->animationParts.javaLength()
                        ?
                                javaRaw(this->animationParts[this->animation])
                                :

                            javaRaw(this->centeredParts));;
}


    auto GDObject::intersectsCenteredParts(GDObject* box) -> bool{

                        if(this->scaleX == 0 || this->scaleY == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double cx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered3_1 = javaOrdered(JavaTemps().keep(javaHere(box)->X())); return javaOrdered3_1 +javaHere(box)->width *0.5; }())); return javaOrdered2_1 -javaHere(box)->boxOriginX *Math::abs(JavaTemps().keep(javaHere(box)->scaleX)); }())); return javaOrdered1_1 -this->X(); }()))); return javaOrdered1 /javaDivisor(javaRaw(this->scaleX)); }());;
    

    double cy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered3_1 = javaOrdered(JavaTemps().keep(javaHere(box)->Y())); return javaOrdered3_1 +javaHere(box)->height *0.5; }())); return javaOrdered2_1 -javaHere(box)->boxOriginY *Math::abs(JavaTemps().keep(javaHere(box)->scaleY)); }())); return javaOrdered1_1 -this->Y(); }()))); return javaOrdered1 /javaDivisor(javaRaw(this->scaleY)); }());;
    

    double halfWidth = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(box)->width *0.5 /javaDivisor(javaRaw(this->scaleX)))));;
    

    double halfHeight = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(box)->height *0.5 /javaDivisor(javaRaw(this->scaleY)))));;
    

                        for (JavaArray<double> vertices : javaRange([&] { return javaIterable(JavaTemps().keep(this->collisionParts())); }))
                            {

    bool separated = false;;
    



        
                        for (
    int32_t edge =  -4;(JavaTemps(), edge < vertices.javaLength()); edge += 2)
        {

    int32_t next = (JavaTemps(), edge +2 == vertices.javaLength()
                        ?
                                0
                                :

                            edge +2);;
    

    double nx = (JavaTemps(), edge < 0
                        ?
                                (edge ==  -4
                        ?
                                1
                                :

                            0)
                                :

                            vertices[next +1] -vertices[edge +1]);;
    

    double ny = (JavaTemps(), edge < 0
                        ?
                                (edge ==  -2
                        ?
                                1
                                :

                            0)
                                :

                            vertices[edge] -vertices[next]);;
    

                        if(nx == 0 && ny == 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double radius = (JavaTemps(), halfWidth *Math::abs(nx) +halfHeight *Math::abs(ny));;
    

    double min = Double.POSITIVE_INFINITY;;
    

    double max = Double.NEGATIVE_INFINITY;;
    



        
                        for (
    int32_t point = 0;(JavaTemps(), point < vertices.javaLength()); point += 2)
        {

    double distance = (JavaTemps(), (vertices[point] -cx) *nx +(vertices[point +1] -cy) *ny);;
    
(JavaTemps(), min= Math::min(min, distance));
    
(JavaTemps(), max= Math::max(max, distance));
    
}


                        if(min > radius || max <  -radius)
                        
                                    {
                                    separated= true;
    
break;

                    

                                    }
                                
}


                        if(!separated)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDObject::rotateAboutOrigin(double originX, double originY) -> void{
this->centerAtOrigin= true;
    

    double radians = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->Angle())));;
    

    double cosine = (JavaTemps(), Math::cos(radians));;
    

    double sine = (JavaTemps(), Math::sin(radians));;
    

    double x = this->width *0.5 -originX;;
    

    double y = this->height *0.5 -originY;;
    
this->boxOriginX= this->width *0.5 -(x *cosine -y *sine);
    
this->boxOriginY= this->height *0.5 -(x *sine +y *cosine);
    
}


    auto GDObject::CenterX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->centerAtOrigin
                        ?
                                this->X()
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->X())); return javaOrdered1_1 +this->width /2; }())); return javaOrdered1 -javaNumberCast<int32_t>((this->width *this->maskAnchorX)); }());;
}


    auto GDObject::CenterY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->centerAtOrigin
                        ?
                                this->Y()
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->Y())); return javaOrdered1_1 +this->height /2; }())); return javaOrdered1 -javaNumberCast<int32_t>((this->height *this->maskAnchorY)); }());;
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


    int32_t x = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((javaHere(this->noDecimalTrigTable)->cos(adjustedAngle) *(javaHere(point)->getX() -this->halfWidth -(this->halfWidth /2))))) /javaDivisor(JavaTemps().keep(javaHere(this->noDecimalTrigTable)->SCALE)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(this->xP +(x *this->offsetX)); return javaOrdered1 +javaHere(this->offsetBehavior)->PointX(javaRaw(this->halfWidth)); }()))));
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


                        if((JavaTemps(), javaHere(point)->getX() > this->halfWidth))
                        
                                    {
                                    
    int32_t y = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((javaHere(this->noDecimalTrigTable)->sin(adjustedAngle) *(javaHere(point)->getY() -(this->halfHeight /2))))) /javaDivisor(JavaTemps().keep(javaHere(this->noDecimalTrigTable)->SCALE)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(this->yP +(y *this->offsetY)); return javaOrdered1 +javaHere(this->offsetBehavior)->PointY(javaRaw(this->halfHeight)); }()))));

                                    }
                                
                        else {
                            
    int32_t y = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((javaHere(this->noDecimalTrigTable)->sin(adjustedAngle) * -(javaHere(point)->getY() -(this->halfHeight /2))))) /javaDivisor(JavaTemps().keep(javaHere(this->noDecimalTrigTable)->SCALE)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(this->yP +(y *this->offsetY)); return javaOrdered1 +javaHere(this->offsetBehavior)->PointY(javaRaw(this->halfHeight)); }()))));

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


    int16_t change = javaNumberCast<int16_t>((adjustedAngle -this->angleP));;
    
this->angleP= adjustedAngle;
    
(JavaTemps(), javaHere(gameLayer)->setRotation(change));
    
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


    auto GDObject::VariableChildCount(JavaArray<int32_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(array.javaLength());
}


    auto GDObject::VariableChildCount(JavaArray<std::string> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(array.javaLength());
}


    auto GDObject::ObjectName() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->name;
}


    auto GDObject::reset() -> void{
}


    auto GDObject::getBehavior(int32_t index) -> GDBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaCast<GDBehavior*>(JavaTemps().keep(this->behaviorArray[index])));
}


    auto GDObject::toShortString() -> std::string{

    JavaFin<CommonSeps*> commonSeps = (JavaTemps(), javaFresh(CommonSeps::getInstance()));;
    

    JavaFin<GDObjectStrings*> gdObjectStrings = (JavaTemps(), javaFresh(GDObjectStrings::getInstance()));;
    

    JavaFin<PositionStrings*> positionStrings = (JavaTemps(), javaFresh(PositionStrings::getInstance()));;
    

    JavaFin<CommonLabels*> commonLabels = (JavaTemps(), javaFresh(CommonLabels::getInstance()));;
    

    JavaFin<StringMaker*> stringBuilder = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(stringBuilder->append(JavaTemps().keep(gdObjectStrings->GDOBJECT))))->append(JavaTemps().keep(javaHere(JavaTemps().keep(CommonSeps::getInstance()))->COLON))))->append(javaRaw(this->name))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(positionStrings->X_LABEL))))->appendint(javaRaw(this->xP))))->append(JavaTemps().keep(positionStrings->Y_LABEL))))->appendint(javaRaw(this->yP))))->append(JavaTemps().keep(commonLabels->WIDTH_LABEL))))->appendint(javaRaw(this->width))))->append(JavaTemps().keep(commonLabels->HEIGHT_LABEL))))->appendint(javaRaw(this->height)))));;
}


    auto GDObject::toString() -> std::string{

    JavaFin<CommonSeps*> commonSeps = (JavaTemps(), javaFresh(CommonSeps::getInstance()));;
    

    JavaFin<GraphicsStrings*> graphicsStrings = (JavaTemps(), javaFresh(GraphicsStrings::getInstance()));;
    

    JavaFin<PositionStrings*> positionStrings = (JavaTemps(), javaFresh(PositionStrings::getInstance()));;
    

    JavaFin<CommonLabels*> commonLabels = (JavaTemps(), javaFresh(CommonLabels::getInstance()));;
    

    JavaFin<GDObjectStrings*> gdObjectStrings = (JavaTemps(), javaFresh(GDObjectStrings::getInstance()));;
    

    JavaFin<StringMaker*> stringBuilder = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(stringBuilder->append(JavaTemps().keep(gdObjectStrings->GDOBJECT))))->append(JavaTemps().keep(javaHere(JavaTemps().keep(CommonSeps::getInstance()))->COLON))))->append(javaRaw(this->name))))->appendint(JavaTemps().keep(this->hashCode()))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(positionStrings->X_LABEL))))->appendint(javaRaw(this->xP))))->append(JavaTemps().keep(positionStrings->Y_LABEL))))->appendint(javaRaw(this->yP))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(positionStrings->Z_LABEL))))->appendint(javaRaw(this->zOrder))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(commonLabels->WIDTH_LABEL))))->appendint(javaRaw(this->width))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(commonLabels->HEIGHT_LABEL))))->appendint(javaRaw(this->height))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(commonLabels->WIDTH_LABEL))))->appendint(javaRaw(this->halfWidth))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(commonLabels->HEIGHT_LABEL))))->appendint(javaRaw(this->halfHeight))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(graphicsStrings->ANIMATION))))->appendint(javaRaw(this->animation))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(graphicsStrings->ANGLE))))->append(JavaTemps().keep(commonSeps->COLON))))->appendint(javaRaw(this->angleP))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(graphicsStrings->MOVEMENT_ANGLE))))->append(JavaTemps().keep(commonSeps->COLON))))->appendint(javaRaw(this->movement_angle))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(graphicsStrings->ROTATION))))->append(JavaTemps().keep(commonSeps->COLON))))->appendfloat(javaRaw(this->rotationP))))->append(JavaTemps().keep(commonSeps->SPACE))))->append(JavaTemps().keep(graphicsStrings->OPACITY))))->append(JavaTemps().keep(commonSeps->COLON))))->appendfloat(javaRaw(this->opacity)))));;
}


    auto GDObject::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->noDecimalTrigTable= javaFresh(NoDecimalTrigTable::getInstance()));
    
(JavaTemps(), this->initialVariables= javaFresh(GDInitialVariables::getInstance()));
    
(JavaTemps(), this->behaviorArray= javaFresh(JavaArray<GDBehavior*>(JavaTemps().keep(javaHere(JavaTemps().keep(GDBehaviorUtil::getInstance()))->MAX))));
    
(JavaTemps(), this->isBehaviorEnabledArray= javaFresh(JavaArray<bool>(10)));
    
(JavaTemps(), this->hasBehaviorArray= javaFresh(JavaArray<bool>(10)));
    
this->gdLayerName= "";
    
this->sharedFrame= GDObject::NO_SHARED_FRAME;
    
this->scaleX= 1.0f;
    
this->scaleY= 1.0f;
    
this->initScaleX= 1.0f;
    
this->initScaleY= 1.0f;
    
this->customScale= 1.0f;
    
this->video= GDVideoTimeline::EMPTY;
    
this->turrets= GDObject::NO_TURRETS;
    
this->timeScale= 1.0f;
    
this->opacity= 255;
    
(JavaTemps(), this->basicColor= javaFresh(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->NULL_COLOR));
    
this->forceAngle= 0;
    
this->centeredParts= GDObject::NO_PARTS;
    
this->animationParts= GDObject::NO_ANIMATION_PARTS;
    
(JavaTemps(), this->offsetX= javaFresh(javaHere(JavaTemps().keep(GDConfig::getInstance()))->getInverseScale()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_CPP
