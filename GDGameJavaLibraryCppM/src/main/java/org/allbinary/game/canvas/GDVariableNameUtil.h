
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Boolean.h"
        
class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDVariableNameUtil
            : public virtual Object
             {

    private: static JavaVar<GDVariableNameUtil*>& instance_owner();
    private: static /*final*/JavaFin<GDVariableNameUtil*> instance;

    public: static GDVariableNameUtil* getInstance();

    public: using JavaTwoStep = void;
    public: explicit GDVariableNameUtil(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<Object*> NOT_FOUND = {};

private: GDVariableNameUtil();
public: void javaConstruct();

    public: virtual int32_t convert(int32_t old, Object* value);
    public: int32_t convert(int32_t old, const std::string& value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaString::box(value)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> int32_t convert(int32_t old, BoxValue value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> int32_t convert(int32_t old, JavaArray<BoxElement> value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }

    public: virtual int64_t convert(int64_t old, Object* value);
    public: int64_t convert(int64_t old, const std::string& value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaString::box(value)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> int64_t convert(int64_t old, BoxValue value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> int64_t convert(int64_t old, JavaArray<BoxElement> value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }

    public: virtual float convert(float old, Object* value);
    public: float convert(float old, const std::string& value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaString::box(value)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> float convert(float old, BoxValue value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> float convert(float old, JavaArray<BoxElement> value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }

    public: virtual double convert(double old, Object* value);
    public: double convert(double old, const std::string& value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaString::box(value)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> double convert(double old, BoxValue value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> double convert(double old, JavaArray<BoxElement> value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }

    public: virtual bool convert(bool old, Object* value);
    public: bool convert(bool old, const std::string& value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaString::box(value)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> bool convert(bool old, BoxValue value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> bool convert(bool old, JavaArray<BoxElement> value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }

    public: template<typename T>
T arrayValue(T current, Object* value);

    public: virtual std::string convert(std::string old, Object* value);
    public: std::string convert(const char* old, Object* value) { return JavaTemps().keep(convert(JavaTemps().keep(std::string(old)), value)); }
    public: std::string convert(std::string old, const std::string& value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaString::box(value)))); }
    public: std::string convert(const char* old, const std::string& value) { return JavaTemps().keep(convert(JavaTemps().keep(std::string(old)), value)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> std::string convert(std::string old, BoxValue value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> std::string convert(std::string old, JavaArray<BoxElement> value) { return JavaTemps().keep(convert(old, JavaTemps().keep(JavaBoxes::toObject(value)))); }

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDVARIABLENAMEUTIL_H_COMPLETE
        #if __has_include(<org/allbinary/logic/NullUtil.h>)
#include <org/allbinary/logic/NullUtil.h>
#endif

        #endif
    
