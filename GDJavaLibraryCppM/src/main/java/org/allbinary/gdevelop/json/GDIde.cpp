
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


GDIde::GDIde() : GDIde(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDIde::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDIde::GDIde(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(JSONException.constructor)
            
    auto GDIde::load(JSONObject* gameAsConfiguration) -> void{

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    

    JavaFin<JSONObject*> versionJSONObject = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONObject(JavaTemps().keep(gdProjectStrings->GD_VERSION))));;
    
(JavaTemps(), this->major= javaFresh(versionJSONObject->getInt(JavaTemps().keep(gdProjectStrings->MAJOR))));
    
(JavaTemps(), this->minor= javaFresh(versionJSONObject->getInt(JavaTemps().keep(gdProjectStrings->MINOR))));
    
(JavaTemps(), this->build= javaFresh(versionJSONObject->getInt(JavaTemps().keep(gdProjectStrings->BUILD))));
    
(JavaTemps(), this->revision= javaFresh(versionJSONObject->getInt(JavaTemps().keep(gdProjectStrings->REVISION))));
    

    JavaFin<JSONObject*> propertiesJSONObject = (JavaTemps(), javaFresh(javaHere(gameAsConfiguration)->getJSONObject(JavaTemps().keep(gdProjectStrings->PROPERTIES))));;
    
(JavaTemps(), this->author= javaFresh(propertiesJSONObject->getString(JavaTemps().keep(gdProjectStrings->AUTHOR))));
    
(JavaTemps(), this->packageName= javaFresh(propertiesJSONObject->getString(JavaTemps().keep(gdProjectStrings->PACKAGE_NAME))));
    
(JavaTemps(), this->orientation= javaFresh(propertiesJSONObject->getString(JavaTemps().keep(gdProjectStrings->ORIENTATION))));
    
(JavaTemps(), this->folderProject= javaFresh(propertiesJSONObject->getBoolean(JavaTemps().keep(gdProjectStrings->FOLDER_PROJECT))));
    
(JavaTemps(), this->latestCompilationDirectory= javaFresh(propertiesJSONObject->getString(JavaTemps().keep(gdProjectStrings->LATEST_COMPILATION_DIRECTORY))));
    
(JavaTemps(), this->platformSpecificAssets= javaFresh(propertiesJSONObject->getJSONObject(JavaTemps().keep(gdProjectStrings->PLATFORM_SPECIFIC_ASSETS))));
    
(JavaTemps(), this->loadingScreen= javaFresh(propertiesJSONObject->getJSONObject(JavaTemps().keep(gdProjectStrings->LOADING_SCREEN))));
    
(JavaTemps(), this->extensionProperties= javaFresh(propertiesJSONObject->has(JavaTemps().keep(gdProjectStrings->EXTENSION_PROPERTIES))
                        ?
                                propertiesJSONObject->getJSONArray(JavaTemps().keep(gdProjectStrings->EXTENSION_PROPERTIES))
                                :

                            javaRaw(JSONArray::NULL_JSONARRAY)));
    
(JavaTemps(), this->currentPlatformName= javaFresh(propertiesJSONObject->getString(JavaTemps().keep(gdProjectStrings->CURRENT_PLATFORM))));
    
(JavaTemps(), this->platforms= javaFresh(propertiesJSONObject->getJSONArray(JavaTemps().keep(gdProjectStrings->PLATFORMS))));
    
(JavaTemps(), this->objectsGroups= javaFresh(javaHere(gameAsConfiguration)->getJSONArray(JavaTemps().keep(gdProjectStrings->OBJECT_GROUPS))));
    
(JavaTemps(), this->externalEvents= javaFresh(javaHere(gameAsConfiguration)->getJSONArray(JavaTemps().keep(gdProjectStrings->EXTERNAL_EVENTS))));
    
(JavaTemps(), this->eventsFunctionsExtensions= javaFresh(javaHere(gameAsConfiguration)->getJSONArray(JavaTemps().keep(gdProjectStrings->EVENTS_FUNCTIONS_EXTENSIONS))));
    
}


    auto GDIde::javaFields() -> void{
(JavaTemps(), this->author= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
(JavaTemps(), this->packageName= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
(JavaTemps(), this->orientation= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
(JavaTemps(), this->latestCompilationDirectory= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
this->platformSpecificAssets= JSONObject::NULL_JSONOBJECT;
    
this->loadingScreen= JSONObject::NULL_JSONOBJECT;
    
this->extensionProperties= JSONArray::NULL_JSONARRAY;
    
(JavaTemps(), this->currentPlatformName= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    
this->platforms= JSONArray::NULL_JSONARRAY;
    
this->objectsGroups= JSONArray::NULL_JSONARRAY;
    
this->externalEvents= JSONArray::NULL_JSONARRAY;
    
this->eventsFunctionsExtensions= JSONArray::NULL_JSONARRAY;
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_CPP
