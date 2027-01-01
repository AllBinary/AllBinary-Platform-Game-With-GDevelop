
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Float.h"
        
            #include "java/lang/Double.h"
        
#include <java/lang/reflect/Array.h>
#include <java/lang/reflect/Field.h>
#include <java/lang/reflect/Modifier.h>
#include <java/util/ArrayList.h>
#include <java/util/Arrays.h>
#include <java/util/HashMap.h>
#include <java/util/Map.h>
#include <java/util/WeakHashMap.h>
class GDGameLayer;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDVariableNames.h") && __has_include("GDVariableNames.h")
#include "GDVariableNames.h"
#else
class GDVariableNames;
#endif
#if !__has_include("org/allbinary/game/canvas/GDVariableNameUtil.h") && __has_include("GDVariableNameUtil.h")
#include "GDVariableNameUtil.h"
#else
class GDVariableNameUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Short.h") && __has_include("Short.h")
#include "Short.h"
#else
class Short;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDInstructionVariables
            : public virtual Object
             {

    private: static Object* convert(Class* type, Object* value);
    private: static Object* convert(Class* type, const std::string& value) { return JavaTemps().keep(convert(type, JavaTemps().keep(JavaString::box(value)))); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> static Object* convert(Class* type, BoxValue value) { return JavaTemps().keep(convert(type, JavaTemps().keep(JavaBoxes::toObject(value)))); }
    private: template<typename BoxElement> static Object* convert(Class* type, JavaArray<BoxElement> value) { return JavaTemps().keep(convert(type, JavaTemps().keep(JavaBoxes::toObject(value)))); }


            
    public: GDInstructionVariables();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDInstructionVariables(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<WeakHashMap<Object*, HashMap<std::string, Object*>*>*> dynamic = {};

    private: /*final*/JavaFin<HashMap<Class*, HashMap<std::string, Field*>*>*> fields = {};

    private: /*final*/JavaFin<Object*> removed = {};

    public: void reset();

    private: Field* field(Object* owner, std::string key);
    private: Field* field(const std::string& owner, std::string key) { return JavaTemps().keep(field(JavaTemps().keep(JavaString::box(owner)), key)); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> Field* field(BoxValue owner, std::string key) { return JavaTemps().keep(field(JavaTemps().keep(JavaBoxes::toObject(owner)), key)); }
    private: template<typename BoxElement> Field* field(JavaArray<BoxElement> owner, std::string key) { return JavaTemps().keep(field(JavaTemps().keep(JavaBoxes::toObject(owner)), key)); }

                //@Throws(Exception.constructor)
            
    public: Object* get(Object* owner, std::string path);
    public: Object* get(const std::string& owner, std::string path) { return JavaTemps().keep(get(JavaTemps().keep(JavaString::box(owner)), path)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> Object* get(BoxValue owner, std::string path) { return JavaTemps().keep(get(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }
    public: template<typename BoxElement> Object* get(JavaArray<BoxElement> owner, std::string path) { return JavaTemps().keep(get(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }

                //@Throws(Exception.constructor)
            
    public: bool has(Object* owner, std::string path);
    public: bool has(const std::string& owner, std::string path) { return JavaTemps().keep(has(JavaTemps().keep(JavaString::box(owner)), path)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> bool has(BoxValue owner, std::string path) { return JavaTemps().keep(has(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }
    public: template<typename BoxElement> bool has(JavaArray<BoxElement> owner, std::string path) { return JavaTemps().keep(has(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }

                //@Throws(Exception.constructor)
            
    public: void set(Object* owner, std::string path, Object* value);
    public: void set(const std::string& owner, std::string path, Object* value) { (JavaTemps(), set(JavaTemps().keep(JavaString::box(owner)), path, value)); }
    public: template<typename BoxFirst, typename BoxSecond, typename std::enable_if<!(std::is_convertible<BoxFirst, Object*>::value && std::is_convertible<BoxSecond, Object*>::value), int>::type = 0> void set(const BoxFirst& owner, std::string path, const BoxSecond& value) { (JavaTemps(), set(JavaTemps().keep(JavaBoxes::toObject(owner)), path, JavaTemps().keep(JavaBoxes::toObject(value)))); }

    public: void putDynamic(Object* owner, std::string path, Object* value);
    public: void putDynamic(const std::string& owner, std::string path, Object* value) { (JavaTemps(), putDynamic(JavaTemps().keep(JavaString::box(owner)), path, value)); }
    public: template<typename BoxFirst, typename BoxSecond, typename std::enable_if<!(std::is_convertible<BoxFirst, Object*>::value && std::is_convertible<BoxSecond, Object*>::value), int>::type = 0> void putDynamic(const BoxFirst& owner, std::string path, const BoxSecond& value) { (JavaTemps(), putDynamic(JavaTemps().keep(JavaBoxes::toObject(owner)), path, JavaTemps().keep(JavaBoxes::toObject(value)))); }

                //@Throws(Exception.constructor)
            
    public: void appendAll(Object* owner, std::string source, std::string name);
    public: void appendAll(const std::string& owner, std::string source, std::string name) { (JavaTemps(), appendAll(JavaTemps().keep(JavaString::box(owner)), source, name)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void appendAll(BoxValue owner, std::string source, std::string name) { (JavaTemps(), appendAll(JavaTemps().keep(JavaBoxes::toObject(owner)), source, name)); }
    public: template<typename BoxElement> void appendAll(JavaArray<BoxElement> owner, std::string source, std::string name) { (JavaTemps(), appendAll(JavaTemps().keep(JavaBoxes::toObject(owner)), source, name)); }

                //@Throws(Exception.constructor)
            
    public: void reorder(Object* owner, std::string name, bool shuffle);
    public: void reorder(const std::string& owner, std::string name, bool shuffle) { (JavaTemps(), reorder(JavaTemps().keep(JavaString::box(owner)), name, shuffle)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void reorder(BoxValue owner, std::string name, bool shuffle) { (JavaTemps(), reorder(JavaTemps().keep(JavaBoxes::toObject(owner)), name, shuffle)); }
    public: template<typename BoxElement> void reorder(JavaArray<BoxElement> owner, std::string name, bool shuffle) { (JavaTemps(), reorder(JavaTemps().keep(JavaBoxes::toObject(owner)), name, shuffle)); }

                //@Throws(Exception.constructor)
            
    public: void pushString(Object* owner, std::string path, std::string value);
    public: void pushString(const std::string& owner, std::string path, std::string value) { (JavaTemps(), pushString(JavaTemps().keep(JavaString::box(owner)), path, value)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void pushString(BoxValue owner, std::string path, std::string value) { (JavaTemps(), pushString(JavaTemps().keep(JavaBoxes::toObject(owner)), path, value)); }
    public: template<typename BoxElement> void pushString(JavaArray<BoxElement> owner, std::string path, std::string value) { (JavaTemps(), pushString(JavaTemps().keep(JavaBoxes::toObject(owner)), path, value)); }

                //@Throws(Exception.constructor)
            
    public: void removeChild(Object* owner, std::string path, std::string child);
    public: void removeChild(const std::string& owner, std::string path, std::string child) { (JavaTemps(), removeChild(JavaTemps().keep(JavaString::box(owner)), path, child)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void removeChild(BoxValue owner, std::string path, std::string child) { (JavaTemps(), removeChild(JavaTemps().keep(JavaBoxes::toObject(owner)), path, child)); }
    public: template<typename BoxElement> void removeChild(JavaArray<BoxElement> owner, std::string path, std::string child) { (JavaTemps(), removeChild(JavaTemps().keep(JavaBoxes::toObject(owner)), path, child)); }

                //@Throws(Exception.constructor)
            
    public: JavaArray<std::string> childKeys(Object* owner, std::string path);
    public: JavaArray<std::string> childKeys(const std::string& owner, std::string path) { return JavaTemps().keep(childKeys(JavaTemps().keep(JavaString::box(owner)), path)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> JavaArray<std::string> childKeys(BoxValue owner, std::string path) { return JavaTemps().keep(childKeys(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }
    public: template<typename BoxElement> JavaArray<std::string> childKeys(JavaArray<BoxElement> owner, std::string path) { return JavaTemps().keep(childKeys(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }

                //@Throws(Exception.constructor)
            
    public: JavaArray<std::string> structureKeys(Object* structure, JavaArray<std::string> declared);
    public: //array parameters by reference: temporaries
    public: JavaArray<std::string> structureKeys(const std::string& structure, JavaArray<std::string> declared) { return JavaTemps().keep(structureKeys(JavaTemps().keep(JavaString::box(structure)), declared)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> JavaArray<std::string> structureKeys(BoxValue structure, JavaArray<std::string> declared) { return JavaTemps().keep(structureKeys(JavaTemps().keep(JavaBoxes::toObject(structure)), declared)); }
    public: template<typename BoxElement> JavaArray<std::string> structureKeys(JavaArray<BoxElement> structure, JavaArray<std::string> declared) { return JavaTemps().keep(structureKeys(JavaTemps().keep(JavaBoxes::toObject(structure)), declared)); }

                //@Throws(Exception.constructor)
            
    public: int32_t count(Object* owner, std::string name);
    public: int32_t count(const std::string& owner, std::string name) { return JavaTemps().keep(count(JavaTemps().keep(JavaString::box(owner)), name)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> int32_t count(BoxValue owner, std::string name) { return JavaTemps().keep(count(JavaTemps().keep(JavaBoxes::toObject(owner)), name)); }
    public: template<typename BoxElement> int32_t count(JavaArray<BoxElement> owner, std::string name) { return JavaTemps().keep(count(JavaTemps().keep(JavaBoxes::toObject(owner)), name)); }

                //@Throws(Exception.constructor)
            
    public: void removeAt(Object* owner, std::string path, int32_t index);
    public: void removeAt(const std::string& owner, std::string path, int32_t index) { (JavaTemps(), removeAt(JavaTemps().keep(JavaString::box(owner)), path, index)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void removeAt(BoxValue owner, std::string path, int32_t index) { (JavaTemps(), removeAt(JavaTemps().keep(JavaBoxes::toObject(owner)), path, index)); }
    public: template<typename BoxElement> void removeAt(JavaArray<BoxElement> owner, std::string path, int32_t index) { (JavaTemps(), removeAt(JavaTemps().keep(JavaBoxes::toObject(owner)), path, index)); }

                //@Throws(Exception.constructor)
            
    public: void resize(Object* owner, std::string name, int32_t index, double number, bool push);
    public: void resize(const std::string& owner, std::string name, int32_t index, double number, bool push) { (JavaTemps(), resize(JavaTemps().keep(JavaString::box(owner)), name, index, number, push)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void resize(BoxValue owner, std::string name, int32_t index, double number, bool push) { (JavaTemps(), resize(JavaTemps().keep(JavaBoxes::toObject(owner)), name, index, number, push)); }
    public: template<typename BoxElement> void resize(JavaArray<BoxElement> owner, std::string name, int32_t index, double number, bool push) { (JavaTemps(), resize(JavaTemps().keep(JavaBoxes::toObject(owner)), name, index, number, push)); }

                //@Throws(Exception.constructor)
            
    public: void collect(Object* owner, std::string anyType, ArrayList<GDGameLayer*>* layers);
    public: void collect(const std::string& owner, std::string anyType, ArrayList<GDGameLayer*>* layers) { (JavaTemps(), collect(JavaTemps().keep(JavaString::box(owner)), anyType, layers)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void collect(BoxValue owner, std::string anyType, ArrayList<GDGameLayer*>* layers) { (JavaTemps(), collect(JavaTemps().keep(JavaBoxes::toObject(owner)), anyType, layers)); }
    public: template<typename BoxElement> void collect(JavaArray<BoxElement> owner, std::string anyType, ArrayList<GDGameLayer*>* layers) { (JavaTemps(), collect(JavaTemps().keep(JavaBoxes::toObject(owner)), anyType, layers)); }

    public: void collectList(BasicArrayList* list, ArrayList<GDGameLayer*>* layers);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_H_COMPLETE
        #if __has_include(<java/lang/reflect/Array.h>)
#include <java/lang/reflect/Array.h>
#endif
#if __has_include(<java/lang/reflect/Field.h>)
#include <java/lang/reflect/Field.h>
#endif
#if __has_include(<java/lang/reflect/Modifier.h>)
#include <java/lang/reflect/Modifier.h>
#endif
#if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/Map.h>)
#include <java/util/Map.h>
#endif
#if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDVariableNames.h")
#include "org/allbinary/game/canvas/GDVariableNames.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDVariableNameUtil.h")
#include "org/allbinary/game/canvas/GDVariableNameUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Short.h")
#include "org/allbinary/game/canvas/Short.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
