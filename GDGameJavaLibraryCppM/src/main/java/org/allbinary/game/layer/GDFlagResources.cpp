
        /*
                *  
                *  To change this template, choose Tools | Templates  and open the template in the editor.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDFlagResources.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/layer/waypoint/FlagGameResources.h>

      
#include <org/allbinary/logic/NullUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDFlagResources::GDFlagResources(JavaBlank javaBlank) : FlagGameResources(javaBlank) {
            (void) javaBlank;
        }

        decltype(GDFlagResources::instance) GDFlagResources::instance __attribute__((init_priority(1000))) = (JavaTemps(), javaHere(JavaTemps().keep(NullUtil::getInstance()))->NULL_OBJECT);

    auto GDFlagResources::getInstance() -> FlagGameResources* { static JavaVar<GDFlagResources*> value = (JavaTemps(), javaFresh(JavaNew<GDFlagResources>().get())); return value; }


GDFlagResources::GDFlagResources() : GDFlagResources(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDFlagResources::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<FlagGameResources>{this});

    std::string ROOT = "/gd_flag";;
    

    std::string SMALL = "_64_by_64.png";;
    

    std::string MEDIUM = SMALL;;
    

    std::string SIZE_FOUR = SMALL;;
    

    std::string SIZE_FIVE = SMALL;;
    

    std::string SIZE_SIX = SMALL;;
    

    JavaArray<std::string> SIZE = 
                                                        {
                                                            SMALL,MEDIUM,SIZE_FOUR,SIZE_FIVE,SIZE_SIX
                                                        };;
    
(JavaTemps(), FlagGameResources::init(ROOT, SIZE));
    
this->NAME= "Player Waypoint";
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_CPP
