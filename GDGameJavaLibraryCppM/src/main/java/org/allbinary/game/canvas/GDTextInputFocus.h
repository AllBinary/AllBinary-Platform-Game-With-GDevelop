
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
class GDTextInputFocus
            : public virtual Object
             {

    public: static inline const /*final*/int32_t KEY_NONE = 0;

    public: static inline const /*final*/int32_t KEY_BACKSPACE = 1;

    public: static inline const /*final*/int32_t KEY_DELETE = 2;

    public: static inline const /*final*/int32_t KEY_LEFT = 3;

    public: static inline const /*final*/int32_t KEY_RIGHT = 4;

    public: static inline const /*final*/int32_t KEY_HOME = 5;

    public: static inline const /*final*/int32_t KEY_END = 6;

    public: static inline const /*final*/int32_t KEY_ENTER = 7;

    public: static inline const /*final*/int32_t KEY_ESCAPE = 8;

    private: static JavaVar<GDTextInputFocus*>& service_owner();
    private: static JavaVar<GDTextInputFocus*> service;

    public: static void install(GDTextInputFocus* service);

    public: static GDTextInputFocus* getInstance();


            
    public: GDTextInputFocus();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDTextInputFocus(JavaBlank javaBlank);
        
    public: virtual void focus(GDGameLayer* layer);

    public: virtual void click(GDGameLayer* layer, bool inside);

    public: virtual int32_t submissions(GDGameLayer* layer);

    public: virtual void press(GDGameLayer* layer, int32_t x);

    public: virtual bool key(int32_t key, char character, bool isShift, bool isControl);

    public: virtual std::string copy(bool isCut);

    public: virtual bool paste(std::string text);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDTEXTINPUTFOCUS_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif

        #endif
    
