
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDRelativePointer.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/graphics/GPoint.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 

GDRelativePointer::GDRelativePointer() : GDRelativePointer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRelativePointer::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDRelativePointer::GDRelativePointer(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDRelativePointer::active() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->active_;
}


    auto GDRelativePointer::request(int32_t mouseX, int32_t mouseY) -> void{

                        if(this->active_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->active_= true;
    
this->releaseWithContact= this->contact;
    

                        if(!this->contact)
                        
                                    {
                                    this->x= mouseX;
    
this->y= mouseY;
    

                                    }
                                
this->sampled= true;
    
this->dx= 0;
    
this->dy= 0;
    
}


    auto GDRelativePointer::exit() -> void{
this->active_= false;
    
this->releaseWithContact= false;
    
this->dx= 0;
    
this->dy= 0;
    
}


    auto GDRelativePointer::reset() -> void{
(JavaTemps(), this->exit());
    
this->contact= false;
    
this->sampled= false;
    
this->touchSpeed= GDRelativePointer::DEFAULT_TOUCH_SPEED;
    
}


    auto GDRelativePointer::pressed(int32_t id, GPoint* point) -> void{

                        if(this->contact && this->contactId != id)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->contact= true;
    
this->contactId= id;
    
(JavaTemps(), this->x= javaFresh(javaHere(point)->getX()));
    
(JavaTemps(), this->y= javaFresh(javaHere(point)->getY()));
    
this->sampled= true;
    
}


    auto GDRelativePointer::moved(int32_t id, GPoint* point, bool ended) -> void{

                        if(!this->contact || id != this->contactId)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->active_)
                        
                                    {
                                    (JavaTemps(), this->dx += (javaHere(point)->getX() -this->x) *this->touchSpeed);
    
(JavaTemps(), this->dy += (javaHere(point)->getY() -this->y) *this->touchSpeed);
    

                                    }
                                
(JavaTemps(), this->x= javaFresh(javaHere(point)->getX()));
    
(JavaTemps(), this->y= javaFresh(javaHere(point)->getY()));
    
this->sampled= true;
    

                        if(ended)
                        
                                    {
                                    this->contact= false;
    

                        if(this->releaseWithContact)
                        
                                    {
                                    (JavaTemps(), this->exit());
    

                                    }
                                

                                    }
                                
}


    auto GDRelativePointer::hover(int32_t mouseX, int32_t mouseY) -> void{

                        if(!this->active_ || this->contact || this->sampled)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->dx += mouseX -this->x;
    
this->dy += mouseY -this->y;
    
this->x= mouseX;
    
this->y= mouseY;
    
this->sampled= true;
    
}


    auto GDRelativePointer::finishFrame() -> void{
this->sampled= false;
    
this->dx= 0;
    
this->dy= 0;
    
}


    auto GDRelativePointer::javaFields() -> void{
this->touchSpeed= GDRelativePointer::DEFAULT_TOUCH_SPEED;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_CPP
