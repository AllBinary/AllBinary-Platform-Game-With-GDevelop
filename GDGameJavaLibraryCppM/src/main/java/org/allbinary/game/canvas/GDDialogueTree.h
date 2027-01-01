
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/io/IOException.h>
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
#include <java/util/HashSet.h>
class JSONArray;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/StringBuilder.h") && __has_include("StringBuilder.h")
#include "StringBuilder.h"
#else
class StringBuilder;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
class GDDialogueTree
            : public virtual Object
             {

    private: static JavaVar<HashMap<std::string, std::string>*>& RESOURCES_owner();
    private: static /*final*/JavaFin<HashMap<std::string, std::string>*> RESOURCES;

    private: static inline const /*final*/std::string HEX = "0123456789abcdef";

                //@Throws(IOException.constructor)
            
    public: static void register_(std::string name, JavaArray<std::string> chunks);
    public: //array parameters by reference: temporaries


            
    public: GDDialogueTree();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDDialogueTree(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<HashMap<std::string, std::string>*> branches = {};

    private: /*final*/JavaFin<HashSet<std::string>*> visited = {};

    private: /*final*/JavaFin<HashMap<std::string, bool>*> flags = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> lines = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> choices = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> destinations = {};

    private: /*final*/JavaFin<ArrayList<bool>*> enabled = {};

    private: /*final*/JavaFin<ArrayList<int32_t>*> offsets = {};

    private: /*final*/JavaFin<ArrayList<std::string>*> directives = {};

    private: /*final*/JavaFin<HashMap<std::string, std::string>*> commands = {};

    private: int32_t nextDirective = {};

    private: std::string kind = {};

    private: std::string line = {};

    private: std::string command_ = {};

    private: std::string parameters = {};

    private: int32_t cursor = {};

    private: int32_t visible = {};

    private: int32_t selected = {};

    private: int64_t changed = {};

    private: int64_t called = {};

    private: int64_t waitUntil = {};

                //@Throws(Exception.constructor)
            
    public: void load(std::string file);

                //@Throws(Exception.constructor)
            
    public: void read(std::string data);

    private: bool condition(std::string text);

    private: bool active();

    public: void start(std::string title, int64_t frame);

    private: void command(std::string token, int64_t frame);

    public: void next(int64_t frame);

    public: int32_t optionCount();

    public: std::string option(int32_t index);

    public: std::string expression(std::string function, std::string argument);

    private: void select(int32_t index, int64_t frame);

    private: void runDirectives(int64_t frame);

                //@Throws(Exception.constructor)
            
    private: std::string saveState();

                //@Throws(Exception.constructor)
            
    private: void loadState(std::string value);

                //@Throws(Exception.constructor)
            
    public: bool execute(GDInstruction* instruction, std::string type, int64_t frame);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H_COMPLETE
        #if __has_include(<java/io/IOException.h>)
#include <java/io/IOException.h>
#endif
#if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/HashSet.h>)
#include <java/util/HashSet.h>
#endif
#if __has_include(<org/json/me/JSONArray.h>)
#include <org/json/me/JSONArray.h>
#endif
#if __has_include(<org/json/me/JSONObject.h>)
#include <org/json/me/JSONObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/StringBuilder.h")
#include "org/allbinary/game/canvas/StringBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif

        #endif
    
