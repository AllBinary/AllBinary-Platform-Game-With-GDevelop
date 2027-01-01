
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_CPP
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/compound/ScrollBarAnimation.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/J2MEUtil.h>

      
#include <org/allbinary/animation/AnimationBehavior.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/logic/math/PrimitiveIntUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Similar to Slider

ScrollBarAnimation::ScrollBarAnimation(JavaBlank javaBlank) : IndexedAnimation(javaBlank) {
            (void) javaBlank;
        }

        
ScrollBarAnimation::ScrollBarAnimation(JavaArray<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) : ScrollBarAnimation(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(animationInterfaceArray, width, height, animationBehavior));
        }
        
auto ScrollBarAnimation::javaConstruct(JavaArray<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) -> void
            {
        (JavaTemps(), JavaSuper<IndexedAnimation>{this, animationBehavior});


                            //For kotlin this is before the body of the constructor.
                    
this->animationInterfaceArray= animationInterfaceArray;
    
(JavaTemps(), this->dy= javaFresh(javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->getDy()));
    
this->width= width;
    
this->height= height;
    
}


    auto ScrollBarAnimation::dxhack() -> int32_t{

                        if((JavaTemps(), J2MEUtil::isHTML()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->height *2 /3;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->height;

                        }
                            
}


    auto ScrollBarAnimation::setFrame(int32_t frameIndex) -> void{



        
                        for (
    int32_t index = (JavaTemps(), this->animationInterfaceArray.javaLength());--index >= 0; )
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->setFrame(frameIndex));
    
}

}


    auto ScrollBarAnimation::getFrame() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[0]))->getFrame());;
}


    auto ScrollBarAnimation::getSize() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[0]))->getSize());;
}


    auto ScrollBarAnimation::previousFrame() -> void{



        
                        for (
    int32_t index = (JavaTemps(), this->animationInterfaceArray.javaLength());--index >= 0; )
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->previousFrame());
    
}

}


    auto ScrollBarAnimation::setSequence(JavaArray<int32_t> sequence) -> void{
}


    auto ScrollBarAnimation::getSequence() -> JavaArray<int32_t>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(PrimitiveIntUtil::getArrayInstance());;
}


                //@Throws(Exception.constructor)
            
    auto ScrollBarAnimation::nextFrame() -> void{



        
                        for (
    int32_t index = (JavaTemps(), this->animationInterfaceArray.javaLength());--index >= 0; )
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->nextFrame());
    
}

}


    auto ScrollBarAnimation::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{

    int32_t size = (JavaTemps(), this->animationInterfaceArray.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->paintXY(graphics, x, y));
    
}

}


    auto ScrollBarAnimation::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{

    int32_t size = (JavaTemps(), this->animationInterfaceArray.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->paintThreedXYZ(graphics, x, y, z));
    
}

}


    auto ScrollBarAnimation::getAnimationInterfaceArray() -> JavaArray<IndexedAnimation*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->animationInterfaceArray;
}


    auto ScrollBarAnimation::setAnimationInterfaceArray(JavaArray<IndexedAnimation*> animationInterfaceArray) -> void{
this->animationInterfaceArray= animationInterfaceArray;
    
}


    auto ScrollBarAnimation::setValue(int32_t value) -> void{

                        if(value >= 0 && value < 101)
                        
                                    {
                                    this->value= value;
    

    int32_t newDy = this->dy +(value *this->height /100);;
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->setDy(newDy));
    

                                    }
                                
}


    auto ScrollBarAnimation::setValue2(int32_t thumbY) -> void{

    int32_t usedThumbX = thumbY;;
    

    int32_t maxY = this->height;;
    

                        if(thumbY >= this->dy && thumbY < this->dy +this->height)
                        
                                    {
                                    
                                    }
                                
                             else 
                        if(thumbY < 0)
                        
                                    {
                                    usedThumbX= 0;
    

                                    }
                                
                             else 
                        if(thumbY > maxY)
                        
                                    {
                                    usedThumbX= maxY;
    

                                    }
                                

    int32_t value = (JavaTemps(), (100 *usedThumbX /javaDivisor(javaRaw(this->height))));;
    

                        if(value > 100)
                        
                                    {
                                    value= 100;
    

                                    }
                                
(JavaTemps(), this->setValue(value));
    
}


    auto ScrollBarAnimation::getThumbDy() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->getDy());;
}


    auto ScrollBarAnimation::getThumbHeight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->getHeight());;
}


    auto ScrollBarAnimation::getValue() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->value;
}


    auto ScrollBarAnimation::setFocus(bool hasFocus) -> void{
this->hasFocus= hasFocus;
    
}




        #endif //ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATION_CPP
