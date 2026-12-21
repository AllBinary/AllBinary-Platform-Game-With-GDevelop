
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDProject.h"
        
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
        
#include <org/allbinary/graphics/PointFactory.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/graphics/RectangleFactory.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONException.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDIde.h")
#include "org/allbinary/gdevelop/json/GDIde.h"
#elif __has_include("GDIde.h")
#include "GDIde.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDResourcesManager.h")
#include "org/allbinary/gdevelop/json/GDResourcesManager.h"
#elif __has_include("GDResourcesManager.h")
#include "GDResourcesManager.h"
#endif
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
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#elif __has_include("GDVariable.h")
#include "GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDLayout.h")
#include "org/allbinary/gdevelop/json/GDLayout.h"
#elif __has_include("GDLayout.h")
#include "GDLayout.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDExternalLayout.h")
#include "org/allbinary/gdevelop/json/GDExternalLayout.h"
#elif __has_include("GDExternalLayout.h")
#include "GDExternalLayout.h"
#endif


GDProject::GDProject() : logUtil(LogUtil::getInstance()), gdIde(new GDIde()), packageName(StringUtil::getInstance()->EMPTY_STRING), name(StringUtil::getInstance()->EMPTY_STRING), version(StringUtil::getInstance()->EMPTY_STRING), gameResolutionSize(RectangleFactory::cppStatic_SINGLETON()), scaleMode(StringUtil::getInstance()->EMPTY_STRING), sizeOnStartupMode(StringUtil::getInstance()->EMPTY_STRING), projectUuid(StringUtil::getInstance()->EMPTY_STRING), resourcesManager(GDResourcesManager::NULL_GDRESOURCEMANAGER), objectList(new BasicArrayListD()), variableList(new BasicArrayListD()), layoutList(new BasicArrayListD()), externalLayoutList(new BasicArrayListD()) {
        }
        
                //@Throws(JSONException.constructor)
            
    auto GDProject::load(JSONObject* gameAsConfiguration) -> void{

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->gdIde->load(gameAsConfiguration);
    

    JSONObject* properties = gameAsConfiguration->getJSONObject(gdProjectStrings->PROPERTIES);;
    
this->packageName= properties->getString(gdProjectStrings->PACKAGE_NAME);
    
this->name= properties->getString(gdProjectStrings->NAME);
    
this->version= properties->getString(gdProjectStrings->VERSION);
    

    int32_t width = properties->getInt(gdProjectStrings->WINDOW_WIDTH);;
    

    int32_t height = properties->getInt(gdProjectStrings->WINDOW_HEIGHT);;
    
this->gameResolutionSize= new Rectangle(PointFactory::getInstance()->ZERO_ZERO, width, height);
    
this->maxFPS= properties->getInt(gdProjectStrings->MAX_FPS);
    
this->minFPS= properties->getInt(gdProjectStrings->MIN_FPS);
    
this->verticalSyncActivatedByDefault= properties->getBoolean(gdProjectStrings->VERTICAL_SYNC);
    
this->scaleMode= properties->getString(gdProjectStrings->SCALE_MODE);
    
this->adaptGameResolutionAtRuntime= properties->getBoolean(gdProjectStrings->ADAPT_GAME_RESOLUTION_AT_RUNTIME);
    
this->sizeOnStartupMode= properties->getString(gdProjectStrings->SIZE_ON_STARTUP_MODE);
    
this->projectUuid= properties->getString(gdProjectStrings->PROJECT_UUID);
    

    JSONObject* resourceJSONObject = gameAsConfiguration->getJSONObject(gdProjectStrings->RESOURCES);;
    
this->resourcesManager= new GDResourcesManager(resourceJSONObject);
    

    GDObjectFactory* objectFactory = GDObjectFactory::getInstance();;
    

    JSONArray* objectJSONArray = gameAsConfiguration->getJSONArray(gdProjectStrings->OBJECTS);;
    

    int32_t size = objectJSONArray->length();;
    

    JSONObject* objectJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
objectJSONObject= objectJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->objectList, objectFactory->create(objectJSONObject)));;
    
}

this->logUtil->putF(this->OBJECTS +this->objectList->size(), this, this->LOAD);
    

    JSONArray* variableJSONArray = gameAsConfiguration->getJSONArray(gdProjectStrings->VARIABLES);;
    
size= variableJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->variableList, new GDVariable(variableJSONArray->getJSONObject(index))));;
    
}

this->logUtil->putF(this->VARIABLES +this->variableList->size(), this, this->LOAD);
    

    JSONArray* layoutsJSONArray = gameAsConfiguration->getJSONArray(gdProjectStrings->LAYOUTS);;
    
size= layoutsJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
objectJSONObject= layoutsJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->layoutList, new GDLayout(objectJSONObject)));;
    
}

this->logUtil->putF(this->LAYOUTS +this->layoutList->size(), this, this->LOAD);
    

    JSONArray* externalLayoutsJSONArray = gameAsConfiguration->getJSONArray(gdProjectStrings->EXTERNAL_LAYOUTS);;
    
size= externalLayoutsJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
objectJSONObject= externalLayoutsJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->externalLayoutList, new GDExternalLayout(objectJSONObject)));;
    
}

this->logUtil->putF(this->EXTERNAL_LAYOUT +this->externalLayoutList->size(), this, this->LOAD);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_CPP
