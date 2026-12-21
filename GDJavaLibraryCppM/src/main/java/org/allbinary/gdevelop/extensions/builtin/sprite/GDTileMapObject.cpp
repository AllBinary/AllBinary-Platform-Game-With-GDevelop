
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/gdevelop/json/GDObject.h>

      
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h"
#elif __has_include("GDContent.h")
#include "GDContent.h"
#endif


GDTileMapObject::GDTileMapObject(std::string type, JSONObject* jsonObject) : GDObject(type, jsonObject){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* projectStrings = GDProjectStrings::getInstance();;
    

    JSONObject* contentJSONObject = jsonObject->getJSONObject(projectStrings->CONTENT);;
    
this->content= new GDContent(contentJSONObject);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDTILEMAPOBJECT_CPP
