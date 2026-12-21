
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/sprite/GDSprite.h"
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h"
#elif __has_include("GDPoint.h")
#include "GDPoint.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d.h"
#elif __has_include("GDPolygon2d.h")
#include "GDPolygon2d.h"
#endif


GDSprite::GDSprite(JSONObject* jsonObject) : pointList(new BasicArrayListD()), polygon2dList(new BasicArrayListD()){

    GDProjectStrings* projectStrings = GDProjectStrings::getInstance();;
    
this->hasCustomCollisionMask= jsonObject->getBoolean(projectStrings->HAS_CUSTOM_COLLISION_MASK);
    
this->imageAsString= jsonObject->getString(projectStrings->IMAGE);
    

    JSONArray* jsonArray = jsonObject->getJSONArray(projectStrings->POINTS);;
    

    int32_t size = jsonArray->length();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->pointList, new GDPoint(jsonArray->getJSONObject(index))));;
    
}

this->originPoint= new GDPoint(jsonObject->getJSONObject(projectStrings->ORIGIN_POINTS));
    
this->centerPoint= new GDPoint(jsonObject->getJSONObject(projectStrings->CENTER_POINTS));
    

    JSONArray* polygon2dJSONArray = jsonObject->getJSONArray(projectStrings->CUSTOM_COLLISION_MASK);;
    

    int32_t size2 = polygon2dJSONArray->length();;
    



        
                        for (
    int32_t index = 0;index < size2; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->polygon2dList, new GDPolygon2d(polygon2dJSONArray->getJSONArray(index))));;
    
}

}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITE_CPP
