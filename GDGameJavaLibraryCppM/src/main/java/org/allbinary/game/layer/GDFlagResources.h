
        /*
                *  
                *  To change this template, choose Tools | Templates  and open the template in the editor.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H
        #define ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/layer/waypoint/FlagGameResources.h>
class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDFlagResources: public FlagGameResources {

    private: static JavaVar<Object*> instance;

    public: static FlagGameResources* getInstance();

    public: using JavaTwoStep = void;
    public: explicit GDFlagResources(JavaBlank javaBlank);
        
private: GDFlagResources();
public: void javaConstruct();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/waypoint/FlagGameResources.h>)
#include <org/allbinary/game/layer/waypoint/FlagGameResources.h>
#endif
#if __has_include(<org/allbinary/logic/NullUtil.h>)
#include <org/allbinary/logic/NullUtil.h>
#endif

        #endif
    
