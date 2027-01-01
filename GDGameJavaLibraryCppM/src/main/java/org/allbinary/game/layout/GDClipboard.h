
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
class GDClipboard
            : public virtual Object
             {

    private: static JavaVar<GDClipboard*>& instance_owner();
    private: static JavaVar<GDClipboard*> instance;

    public: static GDClipboard* getInstance();

    public: static void install(GDClipboard* clipboard);


            
    public: GDClipboard();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDClipboard(JavaBlank javaBlank);
        
    public: virtual void watchPaste();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H_COMPLETE
        
        #endif
    
