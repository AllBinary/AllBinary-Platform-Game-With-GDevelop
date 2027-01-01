
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Host capability to ask before the window of the program closes. A host without it closes at once. 
class GDWindow
            : public virtual Object
             {

    private: static JavaVar<GDWindow*>& instance_owner();
    private: static JavaVar<GDWindow*> instance;

    public: static GDWindow* getInstance();

    public: static void install(GDWindow* window);


            
    public: GDWindow();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDWindow(JavaBlank javaBlank);
        
    public: virtual void watchClose();

    public: virtual void close();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H_COMPLETE
        
        #endif
    
