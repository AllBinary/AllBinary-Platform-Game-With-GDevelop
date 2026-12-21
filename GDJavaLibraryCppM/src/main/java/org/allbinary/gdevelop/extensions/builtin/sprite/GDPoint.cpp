
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDPoint::GDPoint(JSONObject* jsonObject) : logUtil(LogUtil::getInstance()){

    GDProjectStrings* projectStrings = GDProjectStrings::getInstance();;
    
this->name= jsonObject->getString(projectStrings->NAME);
    

    bool automatic = false;;
    

                        if(jsonObject->has(projectStrings->AUTOMATIC))
                        
                                    {
                                    automatic= jsonObject->getBoolean(projectStrings->AUTOMATIC);
    

                                    }
                                
this->automatic= automatic;
    
this->x= jsonObject->getInt(projectStrings->X);
    
this->y= jsonObject->getInt(projectStrings->Y);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_CPP
