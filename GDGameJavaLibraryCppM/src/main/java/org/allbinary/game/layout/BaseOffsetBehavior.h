
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class BaseOffsetBehavior
            : public virtual Object
             {

    private: static JavaVar<BaseOffsetBehavior*>& instance_owner();
    private: static /*final*/JavaFin<BaseOffsetBehavior*> instance;

    public: static BaseOffsetBehavior* getInstance();


            
    public: BaseOffsetBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit BaseOffsetBehavior(JavaBlank javaBlank);
        
    public: virtual int32_t PointX(int32_t value);

    public: virtual int32_t PointY(int32_t value);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_H_COMPLETE
        
        #endif
    
