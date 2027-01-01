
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


GDProject::GDProject() : GDProject(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDProject::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDProject::GDProject(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(JSONException.constructor)
            
    auto GDProject::load(JSONObject* gameAsConfiguration) -> void{

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->gdIde)->load(gameAsConfiguration));
    

    JavaFin<JSONObject*> properties = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONObject(JavaTemps().keep(gdProjectStrings->PROPERTIES))));;
    
(JavaTemps(), this->packageName= javaFresh(properties->getString(JavaTemps().keep(gdProjectStrings->PACKAGE_NAME))));
    
(JavaTemps(), this->name= javaFresh(properties->getString(JavaTemps().keep(gdProjectStrings->NAME))));
    
(JavaTemps(), this->version= javaFresh(properties->getString(JavaTemps().keep(gdProjectStrings->VERSION))));
    

    int32_t width = (JavaTemps(), properties->getInt(JavaTemps().keep(gdProjectStrings->WINDOW_WIDTH)));;
    

    int32_t height = (JavaTemps(), properties->getInt(JavaTemps().keep(gdProjectStrings->WINDOW_HEIGHT)));;
    
(JavaTemps(), this->gameResolutionSize= javaFresh(JavaNew<Rectangle>(JavaTemps().keep(javaHere(JavaTemps().keep(PointFactory::getInstance()))->ZERO_ZERO), width, height).get()));
    
(JavaTemps(), this->maxFPS= javaFresh(properties->getInt(JavaTemps().keep(gdProjectStrings->MAX_FPS))));
    
(JavaTemps(), this->minFPS= javaFresh(properties->getInt(JavaTemps().keep(gdProjectStrings->MIN_FPS))));
    
(JavaTemps(), this->verticalSyncActivatedByDefault= javaFresh(properties->getBoolean(JavaTemps().keep(gdProjectStrings->VERTICAL_SYNC))));
    
(JavaTemps(), this->scaleMode= javaFresh(properties->getString(JavaTemps().keep(gdProjectStrings->SCALE_MODE))));
    
(JavaTemps(), this->adaptGameResolutionAtRuntime= javaFresh(properties->has(JavaTemps().keep(gdProjectStrings->ADAPT_GAME_RESOLUTION_AT_RUNTIME)) && properties->getBoolean(JavaTemps().keep(gdProjectStrings->ADAPT_GAME_RESOLUTION_AT_RUNTIME))));
    
(JavaTemps(), this->sizeOnStartupMode= javaFresh(properties->getString(JavaTemps().keep(gdProjectStrings->SIZE_ON_STARTUP_MODE))));
    
(JavaTemps(), this->projectUuid= javaFresh(properties->has(JavaTemps().keep(gdProjectStrings->PROJECT_UUID))
                        ?
                                properties->getString(JavaTemps().keep(gdProjectStrings->PROJECT_UUID))
                                :

                            javaRaw(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING)));
    

    JavaFin<JSONObject*> resourceJSONObject = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONObject(JavaTemps().keep(gdProjectStrings->RESOURCES))));;
    
(JavaTemps(), this->resourcesManager= javaFresh(JavaNew<GDResourcesManager>(javaRaw(resourceJSONObject)).get()));
    

    JavaFin<GDObjectFactory*> objectFactory = (JavaTemps(), javaFresh(GDObjectFactory::getInstance()));;
    

    JavaFin<JSONArray*> objectJSONArray = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONArray(JavaTemps().keep(gdProjectStrings->OBJECTS))));;
    

    int32_t size = (JavaTemps(), objectJSONArray->length());;
    

    JavaVar<JSONObject*> objectJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), objectJSONObject= javaFresh(objectJSONArray->getJSONObject(index)));
    
(JavaTemps(), javaHere(this->objectList)->add(JavaTemps().keep(objectFactory->create(javaRaw(objectJSONObject)))));
    
}

(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(this->OBJECTS +javaHere(this->objectList)->size()), this, javaRaw(this->LOAD)));
    

    JavaFin<JSONArray*> variableJSONArray = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONArray(JavaTemps().keep(gdProjectStrings->VARIABLES))));;
    
(JavaTemps(), size= variableJSONArray->length());
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(this->variableList)->add(JavaTemps().keep(JavaNew<GDVariable>(JavaTemps().keep(variableJSONArray->getJSONObject(index))).get())));
    
}

(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(this->VARIABLES +javaHere(this->variableList)->size()), this, javaRaw(this->LOAD)));
    

    JavaFin<JSONArray*> layoutsJSONArray = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONArray(JavaTemps().keep(gdProjectStrings->LAYOUTS))));;
    
(JavaTemps(), size= layoutsJSONArray->length());
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), objectJSONObject= javaFresh(layoutsJSONArray->getJSONObject(index)));
    
(JavaTemps(), javaHere(this->layoutList)->add(JavaTemps().keep(JavaNew<GDLayout>(javaRaw(objectJSONObject)).get())));
    
}

(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(this->LAYOUTS +javaHere(this->layoutList)->size()), this, javaRaw(this->LOAD)));
    

    JavaFin<JSONArray*> externalLayoutsJSONArray = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONArray(JavaTemps().keep(gdProjectStrings->EXTERNAL_LAYOUTS))));;
    
(JavaTemps(), size= externalLayoutsJSONArray->length());
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), objectJSONObject= javaFresh(externalLayoutsJSONArray->getJSONObject(index)));
    
(JavaTemps(), javaHere(this->externalLayoutList)->add(JavaTemps().keep(JavaNew<GDExternalLayout>(javaRaw(objectJSONObject)).get())));
    
}

(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(this->EXTERNAL_LAYOUT +javaHere(this->externalLayoutList)->size()), this, javaRaw(this->LOAD)));
    
}


    auto GDProject::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->gdIde= javaFresh(JavaNew<GDIde>().get()));
    
(JavaTemps(), this->packageName= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
(JavaTemps(), this->name= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
(JavaTemps(), this->version= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
this->gameResolutionSize= RectangleFactory::SINGLETON;
    
(JavaTemps(), this->scaleMode= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
(JavaTemps(), this->sizeOnStartupMode= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
(JavaTemps(), this->projectUuid= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
this->resourcesManager= GDResourcesManager::NULL_GDRESOURCEMANAGER;
    
(JavaTemps(), this->objectList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->variableList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->layoutList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->externalLayoutList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_CPP
