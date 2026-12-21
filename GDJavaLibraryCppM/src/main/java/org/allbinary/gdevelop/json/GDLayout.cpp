
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDLayout.h"
        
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
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/gdevelop/json/event/GDEvent.h>

      
#include <org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/graphics/color/BasicColorUtil.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObjectFactory.h")
#include "org/allbinary/gdevelop/json/GDObjectFactory.h"
#elif __has_include("GDObjectFactory.h")
#include "GDObjectFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDInitialInstance.h")
#include "org/allbinary/gdevelop/json/GDInitialInstance.h"
#elif __has_include("GDInitialInstance.h")
#include "GDInitialInstance.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#elif __has_include("GDVariable.h")
#include "GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDLayer.h")
#include "org/allbinary/gdevelop/json/GDLayer.h"
#elif __has_include("GDLayer.h")
#include "GDLayer.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDBehavior.h")
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif


GDLayout::GDLayout(JSONObject* jsonObject) : logUtil(LogUtil::getInstance()), objectList(new BasicArrayListD()), initialInstanceList(new BasicArrayListD()), layerList(new BasicArrayListD()), variableList(new BasicArrayListD()), behaviorContentList(new BasicArrayListD()), eventList(new BasicArrayListD()){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->name= jsonObject->getString(gdProjectStrings->NAME);
    
this->basicColor= BasicColorFactory::getInstance()->createInstanceARGB(BasicColorUtil::getInstance()->ALPHA, jsonObject->getInt(gdProjectStrings->R), jsonObject->getInt(gdProjectStrings->G_V), jsonObject->getInt(gdProjectStrings->B), this->name);
    

                        if(jsonObject->has(gdProjectStrings->TITLE))
                        
                                    {
                                    this->title= jsonObject->getString(gdProjectStrings->TITLE);
    

                                    }
                                
                        else {
                            this->title= StringUtil::getInstance()->EMPTY_STRING;
    

                        }
                            
this->standardSortMethod= jsonObject->getBoolean(gdProjectStrings->STANDARD_SORT_METHOD);
    
this->stopSoundsOnStartup= jsonObject->getBoolean(gdProjectStrings->STOP_SOUNDS_ON_STARTUP);
    
this->disableInputWhenNotFocused= jsonObject->getBoolean(gdProjectStrings->DISABLE_INPUT_WHEN_NOT_FOCUSED);
    

    GDObjectFactory* objectFactory = GDObjectFactory::getInstance();;
    

    JSONArray* objectJSONArray = jsonObject->getJSONArray(gdProjectStrings->OBJECTS);;
    

    int32_t size = objectJSONArray->length();;
    

    JSONObject* nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= objectJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->objectList, objectFactory->create(nextJSONObject)));;
    
}


    JSONArray* initialInstancesJSONArray = jsonObject->getJSONArray(gdProjectStrings->INSTANCES);;
    
size= initialInstancesJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= initialInstancesJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->initialInstanceList, new GDInitialInstance(nextJSONObject)));;
    
}


    JSONArray* variableJSONArray = jsonObject->getJSONArray(gdProjectStrings->VARIABLES);;
    
size= variableJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->variableList, new GDVariable(variableJSONArray->getJSONObject(index))));;
    
}


    JSONArray* layersJSONArray = jsonObject->getJSONArray(gdProjectStrings->LAYERS);;
    
size= layersJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= layersJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->layerList, new GDLayer(nextJSONObject)));;
    
}


    JSONArray* behaviorsJSONArray = jsonObject->getJSONArray(gdProjectStrings->BEHAVIORS_SHARED_DATA);;
    
size= behaviorsJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= behaviorsJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->behaviorContentList, new GDBehavior(nextJSONObject)));;
    
}


    GDEventFactory* eventFactory = GDEventFactory::getInstance();;
    

    JSONArray* eventJSONArray = jsonObject->getJSONArray(gdProjectStrings->EVENTS);;
    
size= eventJSONArray->length();
    

    GDEvent* event;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
event= eventFactory->create(eventJSONArray->getJSONObject(index));
    

                        if((dynamic_cast<const void*>(event) != dynamic_cast<const void*>(GDEvent::NULL_GDEVENT)))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->eventList, event));;
    

                                    }
                                
                        else {
                            
    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->put(commonStrings->EXCEPTION, this, commonStrings->CONSTRUCTOR, new Exception());
    

                        }
                            
}

}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_CPP
