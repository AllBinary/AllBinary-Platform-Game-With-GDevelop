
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
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDEventTypeFactory::GDEventTypeFactory() : GDEventTypeFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDEventTypeFactory::javaConstruct() -> void {
        }
        
GDEventTypeFactory::GDEventTypeFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDEventTypeFactory::instance_owner() -> JavaVar<GDEventTypeFactory*>& { static JavaOnce<JavaVar<GDEventTypeFactory*>> value; return value.get([](JavaVar<GDEventTypeFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDEventTypeFactory>().get())); }); }
/*final*/JavaFin<GDEventTypeFactory*> GDEventTypeFactory::instance = std::move(GDEventTypeFactory::instance_owner());

    auto GDEventTypeFactory::getInstance() -> GDEventTypeFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDEventTypeFactory::get(std::string type) -> std::string{

                        if((JavaTemps(), type.compare(javaRaw(this->COMMENT)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->COMMENT;

                                    }
                                
                             else 
                        if((JavaTemps(), type.compare(javaRaw(this->FOR_EACH)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FOR_EACH;

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->FOR_EACH_CHILD), type) || JavaObjects::equals("BuiltinCommonInstructions::ForEachChildVariable", type)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FOR_EACH_CHILD;

                                    }
                                
                             else 
                        if((JavaTemps(), type.compare(javaRaw(this->GROUP)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->GROUP;

                                    }
                                
                             else 
                        if((JavaTemps(), type.compare(javaRaw(this->LINK)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->LINK;

                                    }
                                
                             else 
                        if((JavaTemps(), type.compare(javaRaw(this->REPEAT)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->REPEAT;

                                    }
                                
                             else 
                        if((JavaTemps(), type.compare(javaRaw(this->STANDARD)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->STANDARD;

                                    }
                                
                             else 
                        if((JavaTemps(), type.compare(javaRaw(this->WHILE)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->WHILE;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->NULL_STRING);
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTTYPEFACTORY_CPP
