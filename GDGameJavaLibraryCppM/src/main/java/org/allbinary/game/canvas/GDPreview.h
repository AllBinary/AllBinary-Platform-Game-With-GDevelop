
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
class GDPreview
            : public virtual Object
             {

    private: static JavaVar<GDPreview*>& service_owner();
    private: static JavaVar<GDPreview*> service;

    public: static void install(GDPreview* service);

    public: static GDPreview* getInstance();


            
    public: GDPreview();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPreview(JavaBlank javaBlank);
        
    public: virtual void load(std::string path);

    public: virtual void show();

    public: virtual void show(std::string path, std::string text);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H_COMPLETE
        
        #endif
    
