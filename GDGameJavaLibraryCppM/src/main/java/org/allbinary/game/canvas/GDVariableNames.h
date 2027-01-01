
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDVariableNames
            : public virtual Object
             {

    public: virtual Object* getVariableByName(std::string name) = 0;

    public: virtual bool setVariableByName(std::string name, Object* value) = 0;
    public: bool setVariableByName(std::string name, const std::string& value) { return JavaTemps().keep(setVariableByName(name, JavaTemps().keep(JavaString::box(value)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> bool setVariableByName(std::string name, BoxValue value) { return JavaTemps().keep(setVariableByName(name, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> bool setVariableByName(std::string name, JavaArray<BoxElement> value) { return JavaTemps().keep(setVariableByName(name, JavaTemps().keep(JavaBoxes::toObject(value)))); }

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMES_H_COMPLETE
        
        #endif
    
