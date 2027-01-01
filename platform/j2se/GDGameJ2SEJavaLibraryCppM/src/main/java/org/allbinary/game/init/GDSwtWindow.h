
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H
        #define ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Runnable.h"
        
class GDProjectEditor;
#include <org/allbinary/game/layout/GDWindow.h>
class EclipseSWT;
class EclipseDisplay;
class EclipseEvent;
class EclipseListener;
class EclipseShell;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSwtWindow: public GDWindow {

    private: static void closeShells(EclipseDisplay* display);


            
    public: GDSwtWindow();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSwtWindow(JavaBlank javaBlank);
        
    private: bool isWatching = {};

    public: void watchClose();

    private: void watch(EclipseDisplay* display);

    public: void close();


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H_COMPLETE
        #if __has_include(<org/allbinary/game/canvas/GDProjectEditor.h>)
#include <org/allbinary/game/canvas/GDProjectEditor.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDWindow.h>)
#include <org/allbinary/game/layout/GDWindow.h>
#endif
#if __has_include(<org/eclipse/swt/EclipseSWT.h>)
#include <org/eclipse/swt/EclipseSWT.h>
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
#if __has_include(<org/eclipse/swt/widgets/EclipseShell.h>)
#include <org/eclipse/swt/widgets/EclipseShell.h>
#endif

        #endif
    
