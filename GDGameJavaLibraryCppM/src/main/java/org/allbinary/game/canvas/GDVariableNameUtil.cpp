
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDVariableNameUtil.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Boolean.h"
        
#include <org/allbinary/logic/NullUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDVariableNameUtil::GDVariableNameUtil(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDVariableNameUtil::instance_owner() -> JavaVar<GDVariableNameUtil*>& { static JavaOnce<JavaVar<GDVariableNameUtil*>> value; return value.get([](JavaVar<GDVariableNameUtil*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDVariableNameUtil>().get())); }); }
/*final*/JavaFin<GDVariableNameUtil*> GDVariableNameUtil::instance = std::move(GDVariableNameUtil::instance_owner());

    auto GDVariableNameUtil::getInstance() -> GDVariableNameUtil* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


GDVariableNameUtil::GDVariableNameUtil() : GDVariableNameUtil(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDVariableNameUtil::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


    auto GDVariableNameUtil::convert(int32_t old, Object* value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<int32_t>(javaRaw((value)))
                                :

                            old);;
}


    auto GDVariableNameUtil::convert(int64_t old, Object* value) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<int64_t>(javaRaw((value)))
                                :

                            old);;
}


    auto GDVariableNameUtil::convert(float old, Object* value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<float>(javaRaw((value)))
                                :

                            old);;
}


    auto GDVariableNameUtil::convert(double old, Object* value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<double>(javaRaw((value)))
                                :

                            old);;
}


    auto GDVariableNameUtil::convert(bool old, Object* value) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((dynamic_cast<const JavaBox<bool>*>(javaRaw(value)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<bool>(JavaTemps().keep((JavaBoxes::unboxed<bool>(javaRaw(value)))))
                                :

                            old);;
}


    template<typename T>
auto GDVariableNameUtil::arrayValue(T current, Object* value) -> T{

                        if((JavaTemps(), value != 
                                    nullptr
                                 && javaHere(current)->getClass() == javaHere(value)->getClass()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return current;
}


    auto GDVariableNameUtil::convert(std::string old, Object* value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(value)));;
}


    auto GDVariableNameUtil::javaFields() -> void{
(JavaTemps(), this->NOT_FOUND= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(NullUtil::getInstance()))->NULL_OBJECT))));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_CPP
