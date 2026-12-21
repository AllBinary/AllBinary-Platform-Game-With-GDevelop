
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDIde.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONException.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif


GDIde::GDIde() : author(StringUtil::getInstance()->EMPTY_STRING), packageName(StringUtil::getInstance()->EMPTY_STRING), orientation(StringUtil::getInstance()->EMPTY_STRING), latestCompilationDirectory(StringUtil::getInstance()->EMPTY_STRING), platformSpecificAssets(JSONObject::NULL_JSONOBJECT), loadingScreen(JSONObject::NULL_JSONOBJECT), extensionProperties(JSONArray::NULL_JSONARRAY), currentPlatformName(StringUtil::getInstance()->EMPTY_STRING), platforms(JSONArray::NULL_JSONARRAY), objectsGroups(JSONArray::NULL_JSONARRAY), externalEvents(JSONArray::NULL_JSONARRAY), eventsFunctionsExtensions(JSONArray::NULL_JSONARRAY) {
        }
        
                //@Throws(JSONException.constructor)
            
    auto GDIde::load(JSONObject* gameAsConfiguration) -> void{

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    JSONObject* versionJSONObject = gameAsConfiguration->getJSONObject(gdProjectStrings->GD_VERSION);;
    
this->major= versionJSONObject->getInt(gdProjectStrings->MAJOR);
    
this->minor= versionJSONObject->getInt(gdProjectStrings->MINOR);
    
this->build= versionJSONObject->getInt(gdProjectStrings->BUILD);
    
this->revision= versionJSONObject->getInt(gdProjectStrings->REVISION);
    

    JSONObject* propertiesJSONObject = gameAsConfiguration->getJSONObject(gdProjectStrings->PROPERTIES);;
    
this->author= propertiesJSONObject->getString(gdProjectStrings->AUTHOR);
    
this->packageName= propertiesJSONObject->getString(gdProjectStrings->PACKAGE_NAME);
    
this->orientation= propertiesJSONObject->getString(gdProjectStrings->ORIENTATION);
    
this->folderProject= propertiesJSONObject->getBoolean(gdProjectStrings->FOLDER_PROJECT);
    
this->latestCompilationDirectory= propertiesJSONObject->getString(gdProjectStrings->LATEST_COMPILATION_DIRECTORY);
    
this->platformSpecificAssets= propertiesJSONObject->getJSONObject(gdProjectStrings->PLATFORM_SPECIFIC_ASSETS);
    
this->loadingScreen= propertiesJSONObject->getJSONObject(gdProjectStrings->LOADING_SCREEN);
    
this->extensionProperties= propertiesJSONObject->getJSONArray(gdProjectStrings->EXTENSION_PROPERTIES);
    
this->currentPlatformName= propertiesJSONObject->getString(gdProjectStrings->CURRENT_PLATFORM);
    
this->platforms= propertiesJSONObject->getJSONArray(gdProjectStrings->PLATFORMS);
    
this->objectsGroups= gameAsConfiguration->getJSONArray(gdProjectStrings->OBJECT_GROUPS);
    
this->externalEvents= gameAsConfiguration->getJSONArray(gdProjectStrings->EXTERNAL_EVENTS);
    
this->eventsFunctionsExtensions= gameAsConfiguration->getJSONArray(gdProjectStrings->EVENTS_FUNCTIONS_EXTENSIONS);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_CPP
