
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H
        #define ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Runnable.h"
        
class GDTextInputFocus;
#include <org/allbinary/game/layout/GDClipboard.h>
class EclipseSWT;
class EclipseClipboard;
class EclipseTextTransfer;
class EclipseTransfer;
class EclipseDisplay;
class EclipseEvent;
class EclipseListener;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSwtClipboard: public GDClipboard {

    private: static bool isTaken(EclipseDisplay* display, EclipseEvent* event);

    private: static int32_t key(int32_t code);

    private: static void copy(EclipseDisplay* display, std::string text);

    private: static bool paste(EclipseDisplay* display);


            
    public: GDSwtClipboard();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSwtClipboard(JavaBlank javaBlank);
        
    private: bool isWatching = {};

    public: void watchPaste();

    private: void watch(EclipseDisplay* display);


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H_COMPLETE
        #if __has_include(<org/allbinary/game/canvas/GDTextInputFocus.h>)
#include <org/allbinary/game/canvas/GDTextInputFocus.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDClipboard.h>)
#include <org/allbinary/game/layout/GDClipboard.h>
#endif
#if __has_include(<org/eclipse/swt/EclipseSWT.h>)
#include <org/eclipse/swt/EclipseSWT.h>
#endif
#if __has_include(<org/eclipse/swt/dnd/EclipseClipboard.h>)
#include <org/eclipse/swt/dnd/EclipseClipboard.h>
#endif
#if __has_include(<org/eclipse/swt/dnd/EclipseTextTransfer.h>)
#include <org/eclipse/swt/dnd/EclipseTextTransfer.h>
#endif
#if __has_include(<org/eclipse/swt/dnd/EclipseTransfer.h>)
#include <org/eclipse/swt/dnd/EclipseTransfer.h>
#endif
#if __has_include(<org/eclipse/swt/widgets/EclipseDisplay.h>)
#include <org/eclipse/swt/widgets/EclipseDisplay.h>
#endif
#if __has_include(<org/eclipse/swt/widgets/EclipseEvent.h>)
#include <org/eclipse/swt/widgets/EclipseEvent.h>
#endif
#if __has_include(<org/eclipse/swt/widgets/EclipseListener.h>)
#include <org/eclipse/swt/widgets/EclipseListener.h>
#endif

        #endif
    
