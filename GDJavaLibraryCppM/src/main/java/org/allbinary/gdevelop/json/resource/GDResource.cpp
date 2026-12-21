
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/resource/GDResource.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDResource::GDResource(std::string kind, JSONObject* jsonObject){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->kind= kind;
    
this->name= jsonObject->getString(gdProjectStrings->NAME);
    
this->metadata= jsonObject->getString(gdProjectStrings->METADATA);
    
this->userAdded= jsonObject->getBoolean(gdProjectStrings->USER_ADDED);
    

                        if(jsonObject->has(gdProjectStrings->ORIGIN))
                        
                                    {
                                    
    JSONObject* originJSONObject = jsonObject->getJSONObject(gdProjectStrings->ORIGIN);;
    
this->originName= originJSONObject->getString(gdProjectStrings->NAME);
    
this->originIdentifier= originJSONObject->getString(gdProjectStrings->IDENTIFIER);
    

                                    }
                                
                        else {
                            this->originName= StringUtil::getInstance()->NULL_STRING;
    
this->originIdentifier= StringUtil::getInstance()->NULL_STRING;
    

                        }
                            
this->fileAsString= jsonObject->getString(gdProjectStrings->FILE);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCE_CPP
