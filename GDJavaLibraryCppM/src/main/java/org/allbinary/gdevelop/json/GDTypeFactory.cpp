
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDTypeFactory.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDTypeFactory::GDTypeFactory() {
        }
        auto GDTypeFactory::instance_owner() -> GDTypeFactory* { static std::unique_ptr<GDTypeFactory> value(new GDTypeFactory()); return value.get(); }
GDTypeFactory* GDTypeFactory::instance = nullptr;

    auto GDTypeFactory::getInstance() -> GDTypeFactory* { return instance_owner(); }


    auto GDTypeFactory::get(std::string type) -> std::string{

                        if(this->STRING.compare(type) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->STRING;

                                    }
                                
                             else 
                        if(this->NUMBER.compare(type) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->NUMBER;

                                    }
                                
                             else 
                        if(this->BOOLEAN.compare(type) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->BOOLEAN;

                                    }
                                
                             else 
                        if(this->STRUCTURE.compare(type) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->STRUCTURE;

                                    }
                                
                             else 
                        if(this->ARRAY.compare(type) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->ARRAY;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return StringUtil::getInstance()->NULL_STRING;
}


    auto GDTypeFactory::isPrimitive(std::string type) -> bool{

                        if(this->STRING == type)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(this->NUMBER == type)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                             else 
                        if(this->BOOLEAN == type)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDTYPEFACTORY_CPP
