
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GPoint;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
class GDRelativePointer
            : public virtual Object
             {

    private: static inline const /*final*/double DEFAULT_TOUCH_SPEED = 2;


            
    public: GDRelativePointer();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDRelativePointer(JavaBlank javaBlank);
        
    private: bool active_ = {};

    private: bool contact = {};

    private: bool releaseWithContact = {};

    private: int32_t contactId = {};

    private: int32_t x = {};

    private: int32_t y = {};

    private: bool sampled = {};

    public: double dx = {};

    public: double dy = {};

    public: double touchSpeed = {};

    public: bool active();

    public: void request(int32_t mouseX, int32_t mouseY);

    public: void exit();

    public: void reset();

    public: void pressed(int32_t id, GPoint* point);

    public: void moved(int32_t id, GPoint* point, bool ended);

    public: void hover(int32_t mouseX, int32_t mouseY);

    public: void finishFrame();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H_COMPLETE
        #if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif

        #endif
    
