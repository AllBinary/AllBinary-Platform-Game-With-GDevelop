
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_H
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class BasicArrayList;
class BasicArrayListD;
class BasicArrayListUtil;
class LogUtil;
class FeaturedAnimationInterfaceFactoryInterfaceFactory;
class CellPositionFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/input/motion/button/BaseTouchInput.h"
#if !__has_include("org/allbinary/input/motion/button/TouchButtonLocationHelper.h") && __has_include("TouchButtonLocationHelper.h")
#include "TouchButtonLocationHelper.h"
#else
class TouchButtonLocationHelper;
#endif
#if !__has_include("org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.h") && __has_include("BasicTouchButtonCellPositionFactory.h")
#include "BasicTouchButtonCellPositionFactory.h"
#else
class BasicTouchButtonCellPositionFactory;
#endif
#if !__has_include("org/allbinary/input/motion/button/CommonButtons.h") && __has_include("CommonButtons.h")
#include "CommonButtons.h"
#else
class CommonButtons;
#endif
#if !__has_include("org/allbinary/input/motion/button/BasicTouchInputFactory.h") && __has_include("BasicTouchInputFactory.h")
#include "BasicTouchInputFactory.h"
#else
class BasicTouchInputFactory;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButton.h") && __has_include("TouchButton.h")
#include "TouchButton.h"
#else
class TouchButton;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButtonUpResource.h") && __has_include("TouchButtonUpResource.h")
#include "TouchButtonUpResource.h"
#else
class TouchButtonUpResource;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButtonDownResource.h") && __has_include("TouchButtonDownResource.h")
#include "TouchButtonDownResource.h"
#else
class TouchButtonDownResource;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h") && __has_include("TouchButtonTurnLeftResource.h")
#include "TouchButtonTurnLeftResource.h"
#else
class TouchButtonTurnLeftResource;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButtonTurnRightResource.h") && __has_include("TouchButtonTurnRightResource.h")
#include "TouchButtonTurnRightResource.h"
#else
class TouchButtonTurnRightResource;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.h") && __has_include("TouchButtonStrafeLeftResource.h")
#include "TouchButtonStrafeLeftResource.h"
#else
class TouchButtonStrafeLeftResource;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButtonStrafeRightResource.h") && __has_include("TouchButtonStrafeRightResource.h")
#include "TouchButtonStrafeRightResource.h"
#else
class TouchButtonStrafeRightResource;
#endif
#if !__has_include("org/allbinary/input/motion/button/TouchButtonGenericActionResource.h") && __has_include("TouchButtonGenericActionResource.h")
#include "TouchButtonGenericActionResource.h"
#else
class TouchButtonGenericActionResource;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameMultiTouchButtonsBuilder: public BaseTouchInput {


            
    public: GDGameMultiTouchButtonsBuilder();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameMultiTouchButtonsBuilder(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    public: virtual BasicArrayList* getList();

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_H_COMPLETE
        #if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListUtil.h>)
#include <org/allbinary/util/BasicArrayListUtil.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>)
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/CellPositionFactory.h>)
#include <org/allbinary/graphics/CellPositionFactory.h>
#endif
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonLocationHelper.h")
#include "org/allbinary/input/motion/button/TouchButtonLocationHelper.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.h")
#include "org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/CommonButtons.h")
#include "org/allbinary/input/motion/button/CommonButtons.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BasicTouchInputFactory.h")
#include "org/allbinary/input/motion/button/BasicTouchInputFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButton.h")
#include "org/allbinary/input/motion/button/TouchButton.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonUpResource.h")
#include "org/allbinary/input/motion/button/TouchButtonUpResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonDownResource.h")
#include "org/allbinary/input/motion/button/TouchButtonDownResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnRightResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnRightResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.h")
#include "org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonStrafeRightResource.h")
#include "org/allbinary/input/motion/button/TouchButtonStrafeRightResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonGenericActionResource.h")
#include "org/allbinary/input/motion/button/TouchButtonGenericActionResource.h"
#endif

        #endif
    
