
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
class GDGameLayer;
class GDObject;
class AbeClientInformationInterface;
class JSONArray;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Profiles;
#if !__has_include("org/allbinary/game/canvas/GDExtensionObjectList.h") && __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#else
class GDExtensionObjectList;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionVariables.h") && __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#else
class GDInstructionVariables;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobals.h") && __has_include("GDGlobals.h")
#include "GDGlobals.h"
#else
class GDGlobals;
#endif
//class Definition;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Local save slots for primitive scene variables and sprite placements. 
class GDSceneSave
            : public virtual Object
             {
private: class Profiles;
public: class Definition;

    private: static inline const /*final*/std::string DEFAULT = "default";

//inner= member=true isStatic=static
private: class Profiles
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Profiles(JavaBlank javaBlank);
        
    public: /*final*/bool standard = {};

    public: /*final*/JavaFin<JavaArray<std::string>> names = {};

public: Profiles(bool standard, std::string names);
public: void javaConstruct(bool standard, std::string names);

    public: bool allows(std::string profile);

};

            
//inner= member=true isStatic=static
public: class Definition
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Definition();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Definition(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<HashMap<std::string, Profiles*>*> profiles = {};

    public: /*final*/JavaFin<HashMap<std::string, GDExtensionObjectList*>*> types = {};

    public: /*final*/JavaFin<ArrayList<std::string>*> globals = {};

    public: /*final*/JavaFin<ArrayList<std::string>*> locals = {};

    public: void variable(std::string name, bool global);

    public: void anyType(std::string name, GDExtensionObjectList* factory, bool standard, std::string profiles);

    public: void javaFields();

};

            
                //@Throws(Exception.constructor)
            
    private: static JSONArray* capture(GDExtensionObjectList* factory);

                //@Throws(Exception.constructor)
            
    private: static void restore(GDInstructionState* state, GDExtensionObjectList* factory, JSONArray* records);


            
    public: GDSceneSave();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSceneSave(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<HashMap<std::string, Profiles*>*> settings = {};

    private: int64_t saveFrame = {};

    private: int64_t loadFrame = {};

    private: int64_t lastSave = {};

    private: int64_t lastLoad = {};

    private: bool saved = {};

    private: bool loaded = {};

    public: void clear();

    public: void configure(std::string name, bool standard, std::string profiles);

    public: bool completed(bool save, bool success, int64_t frame);

    public: double elapsed(bool save, int64_t now);

    private: bool allowed(std::string variable, std::string profile);

                //@Throws(Exception.constructor)
            
    private: void variables(GDInstructionVariables* vars, Object* scope, ArrayList<std::string>* names, std::string profile, JSONObject* data, bool save);
    private: void variables(GDInstructionVariables* vars, const std::string& scope, ArrayList<std::string>* names, std::string profile, JSONObject* data, bool save) { (JavaTemps(), variables(vars, JavaTemps().keep(JavaString::box(scope)), names, profile, data, save)); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void variables(GDInstructionVariables* vars, BoxValue scope, ArrayList<std::string>* names, std::string profile, JSONObject* data, bool save) { (JavaTemps(), variables(vars, JavaTemps().keep(JavaBoxes::toObject(scope)), names, profile, data, save)); }
    private: template<typename BoxElement> void variables(GDInstructionVariables* vars, JavaArray<BoxElement> scope, ArrayList<std::string>* names, std::string profile, JSONObject* data, bool save) { (JavaTemps(), variables(vars, JavaTemps().keep(JavaBoxes::toObject(scope)), names, profile, data, save)); }

    public: bool run(GDInstructionState* state, GDSceneGlobals* scene, GDGlobals* globals, Definition* definition, std::string slot, std::string profile, bool save, AbeClientInformationInterface* client);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include(<org/json/me/JSONArray.h>)
#include <org/json/me/JSONArray.h>
#endif
#if __has_include(<org/json/me/JSONObject.h>)
#include <org/json/me/JSONObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif

        #endif
    
