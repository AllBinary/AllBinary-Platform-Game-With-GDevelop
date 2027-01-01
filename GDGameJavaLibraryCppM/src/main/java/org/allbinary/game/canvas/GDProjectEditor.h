
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class Graphics;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
class GDProjectEditor
            : public virtual Object
             {

    private: static JavaVar<GDProjectEditor*>& service_owner();
    private: static JavaVar<GDProjectEditor*> service;

    public: static void install(GDProjectEditor* service);

    public: static GDProjectEditor* getInstance();


            
    public: GDProjectEditor();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDProjectEditor(JavaBlank javaBlank);
        
    public: virtual std::string run(std::string command, std::string argument);

    public: virtual std::string text(std::string part, int32_t row, std::string key);

    public: virtual int32_t number(std::string part, int32_t row, std::string key);

    public: virtual bool mayClose();

    public: virtual void paintPart(Graphics* graphics, std::string part, int32_t x, int32_t y, int32_t width, int32_t height);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif

        #endif
    
