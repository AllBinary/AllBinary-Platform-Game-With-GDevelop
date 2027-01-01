
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H
        #define ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Runnable.h"
        
#include <org/allbinary/game/layout/GDPointer.h>
class EclipseSWT;
class EclipseCursor;
class EclipseImageData;
class EclipsePaletteData;
class EclipseDisplay;
class EclipseEvent;
class EclipseListener;
class EclipseShell;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSwtPointer: public GDPointer {


            
    public: GDSwtPointer();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSwtPointer(JavaBlank javaBlank);
        
    private: bool tracking = {};

    public: void watchButtons();

    private: void track(EclipseDisplay* display);

    /*protected*/ public: void updateCursor(bool show);

    private: void updateShells(EclipseDisplay* display, bool show);

    private: EclipseCursor* hiddenCursor(EclipseDisplay* display, EclipseShell* shell);


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H_COMPLETE
        #if __has_include(<org/allbinary/game/layout/GDPointer.h>)
#include <org/allbinary/game/layout/GDPointer.h>
#endif
#if __has_include(<org/eclipse/swt/EclipseSWT.h>)
#include <org/eclipse/swt/EclipseSWT.h>
#endif
#if __has_include(<org/eclipse/swt/graphics/EclipseCursor.h>)
#include <org/eclipse/swt/graphics/EclipseCursor.h>
#endif
#if __has_include(<org/eclipse/swt/graphics/EclipseImageData.h>)
#include <org/eclipse/swt/graphics/EclipseImageData.h>
#endif
#if __has_include(<org/eclipse/swt/graphics/EclipsePaletteData.h>)
#include <org/eclipse/swt/graphics/EclipsePaletteData.h>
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
    
