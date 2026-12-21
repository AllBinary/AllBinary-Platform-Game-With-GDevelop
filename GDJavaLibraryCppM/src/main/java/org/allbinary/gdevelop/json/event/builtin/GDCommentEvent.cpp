
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/gdevelop/json/event/GDEvent.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDCommentEvent::GDCommentEvent(std::string type, JSONObject* jsonObject) : GDEvent(type, jsonObject){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    JSONObject* colorJSONObject = jsonObject->getJSONObject(gdProjectStrings->COLOR);;
    
this->r= colorJSONObject->getInt(gdProjectStrings->R);
    
this->g= colorJSONObject->getInt(gdProjectStrings->G);
    
this->b= colorJSONObject->getInt(gdProjectStrings->B);
    
this->textR= colorJSONObject->getInt(gdProjectStrings->TEXT_R);
    
this->textG= colorJSONObject->getInt(gdProjectStrings->TEXT_G);
    
this->textB= colorJSONObject->getInt(gdProjectStrings->TEXT_B);
    
this->comment1= jsonObject->getString(gdProjectStrings->COMMENT);
    

                        if(jsonObject->has(gdProjectStrings->COMMENT2))
                        
                                    {
                                    this->comment2= jsonObject->getString(gdProjectStrings->COMMENT2);
    

                                    }
                                
                        else {
                            this->comment2= StringUtil::getInstance()->NULL_STRING;
    

                        }
                            
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDCOMMENTEVENT_CPP
