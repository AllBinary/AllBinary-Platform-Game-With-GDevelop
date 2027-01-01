
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDPointer.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDPointer::GDPointer() : GDPointer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPointer::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPointer::GDPointer(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDPointer::instance_owner() -> JavaVar<GDPointer*>& { static JavaOnce<JavaVar<GDPointer*>> value; return value.get([](JavaVar<GDPointer*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDPointer>().get())); }); }
JavaVar<GDPointer*> GDPointer::instance = std::move(GDPointer::instance_owner());

    auto GDPointer::watchButtons() -> void{
}


    auto GDPointer::recordButton(int32_t button) -> void{

                        if(button == 3)
                        
                                    {
                                    this->rightPresses_= this->rightPresses_ +1;
    

                                    }
                                
this->latestButton_= button;
    
}


    auto GDPointer::rightPresses() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->rightPresses_;
}


    auto GDPointer::latestButton() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->latestButton_;
}


    auto GDPointer::getInstance() -> GDPointer*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDPointer::instance;
}


    auto GDPointer::install(GDPointer* pointer) -> void{
GDPointer::instance= pointer;
    
}


    auto GDPointer::setVisible(bool show) -> void{

                        if(this->visible != show)
                        
                                    {
                                    this->visible= show;
    
(JavaTemps(), this->updateCursor(show));
    

                                    }
                                
}


    auto GDPointer::updateCursor(bool show) -> void{
}


    auto GDPointer::javaFields() -> void{
this->visible= true;
    
this->latestButton_= 1;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_CPP
