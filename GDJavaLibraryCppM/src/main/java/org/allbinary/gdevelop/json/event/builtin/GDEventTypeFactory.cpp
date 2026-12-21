
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDEventTypeFactory::GDEventTypeFactory() {
        }
        auto GDEventTypeFactory::instance_owner() -> GDEventTypeFactory* { static std::unique_ptr<GDEventTypeFactory> value(new GDEventTypeFactory()); return value.get(); }
GDEventTypeFactory* GDEventTypeFactory::instance = nullptr;

    auto GDEventTypeFactory::getInstance() -> GDEventTypeFactory* { return instance_owner(); }


    auto GDEventTypeFactory::get(std::string type) -> std::string{

                        if(type.compare(this->COMMENT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->COMMENT;

                                    }
                                
                             else 
                        if(type.compare(this->FOR_EACH) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FOR_EACH;

                                    }
                                
                             else 
                        if(type.compare(this->FOR_EACH_CHILD) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FOR_EACH_CHILD;

                                    }
                                
                             else 
                        if(type.compare(this->GROUP) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->GROUP;

                                    }
                                
                             else 
                        if(type.compare(this->LINK) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->LINK;

                                    }
                                
                             else 
                        if(type.compare(this->REPEAT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->REPEAT;

                                    }
                                
                             else 
                        if(type.compare(this->STANDARD) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->STANDARD;

                                    }
                                
                             else 
                        if(type.compare(this->WHILE) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->WHILE;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return StringUtil::getInstance()->NULL_STRING;
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_CPP
