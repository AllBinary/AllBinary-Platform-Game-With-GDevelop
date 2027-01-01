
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_CPP
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/compound/SliderAnimation.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/J2MEUtil.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationBehavior.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/text/CustomTextAnimation.h>

      
#include <org/allbinary/game/layer/SWTUtil.h>

      
#include <org/allbinary/logic/math/PrimitiveIntUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Similar to ScollBar

SliderAnimation::SliderAnimation(JavaBlank javaBlank) : IndexedAnimation(javaBlank) {
            (void) javaBlank;
        }

        
SliderAnimation::SliderAnimation(JavaArray<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) : SliderAnimation(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(animationInterfaceArray, width, height, animationBehavior));
        }
        
auto SliderAnimation::javaConstruct(JavaArray<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) -> void
            {
        (JavaTemps(), JavaSuper<IndexedAnimation>{this, animationBehavior});


                            //For kotlin this is before the body of the constructor.
                    
this->animationInterfaceArray= animationInterfaceArray;
    
(JavaTemps(), this->dx= javaFresh(javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->getDx()));
    
this->width= width;
    
this->height= height;
    

    JavaFin<Animation*> animation = (JavaTemps(), javaFresh(this->animationInterfaceArray[4]));;
    

                        if(SWTUtil::isSWT)
                        
                                    {
                                    
    int32_t h = (JavaTemps(), this->dxhack());;
    
(JavaTemps(), animation->setDy( -h /3 *2));
    

                                    }
                                
                        else {
                            
    int32_t h = (JavaTemps(), this->dxhack());;
    
(JavaTemps(), animation->setDy( -h +(h /10)));
    

                        }
                            
}


    auto SliderAnimation::dxhack() -> int32_t{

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


    auto SliderAnimation::setFrame(int32_t frameIndex) -> void{



        
                        for (
    int32_t index = (JavaTemps(), this->animationInterfaceArray.javaLength());--index >= 0; )
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->setFrame(frameIndex));
    
}

}


    auto SliderAnimation::getFrame() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[0]))->getFrame());;
}


    auto SliderAnimation::getSize() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[0]))->getSize());;
}


    auto SliderAnimation::previousFrame() -> void{



        
                        for (
    int32_t index = (JavaTemps(), this->animationInterfaceArray.javaLength());--index >= 0; )
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->previousFrame());
    
}

}


    auto SliderAnimation::setSequence(JavaArray<int32_t> sequence) -> void{
}


    auto SliderAnimation::getSequence() -> JavaArray<int32_t>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(PrimitiveIntUtil::getArrayInstance());;
}


                //@Throws(Exception.constructor)
            
    auto SliderAnimation::nextFrame() -> void{



        
                        for (
    int32_t index = (JavaTemps(), this->animationInterfaceArray.javaLength());--index >= 0; )
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->nextFrame());
    
}

}


    auto SliderAnimation::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{

    int32_t size = (JavaTemps(), this->animationInterfaceArray.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->paintXY(graphics, x, y));
    
}

}


    auto SliderAnimation::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{

    int32_t size = (JavaTemps(), this->animationInterfaceArray.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[index]))->paintThreedXYZ(graphics, x, y, z));
    
}

}


    auto SliderAnimation::getAnimationInterfaceArray() -> JavaArray<IndexedAnimation*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->animationInterfaceArray;
}


    auto SliderAnimation::setAnimationInterfaceArray(JavaArray<IndexedAnimation*> animationInterfaceArray) -> void{
this->animationInterfaceArray= animationInterfaceArray;
    
}


    auto SliderAnimation::setValue(int32_t value) -> void{

                        if(value >= 0 && value < 101)
                        
                                    {
                                    this->value= value;
    

    int32_t newDx = this->dx +(value *this->width /100);;
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->setDx(newDx));
    

    JavaFin<CustomTextAnimation*> customTextAnimation = (JavaTemps(), javaFresh((javaCast<CustomTextAnimation*>(JavaTemps().keep(this->animationInterfaceArray[4])))));;
    
(JavaTemps(), customTextAnimation->setText(JavaTemps().keep(JavaString::numberText(javaRaw(this->value)))));
    
(JavaTemps(), customTextAnimation->setDx(JavaTemps().keep(newDx +(this->getThumbWidth() /2) -(customTextAnimation->getWidth() /2))));
    

                                    }
                                
}


    auto SliderAnimation::setValue2(int32_t thumbX) -> void{

    int32_t usedThumbX = thumbX;;
    

    int32_t maxX = this->width;;
    

                        if(thumbX >= this->dx && thumbX < this->dx +this->width)
                        
                                    {
                                    
                                    }
                                
                             else 
                        if(thumbX < 0)
                        
                                    {
                                    usedThumbX= 0;
    

                                    }
                                
                             else 
                        if(thumbX > maxX)
                        
                                    {
                                    usedThumbX= maxX;
    

                                    }
                                

    int32_t value = (JavaTemps(), (100 *usedThumbX /javaDivisor(javaRaw(this->width))));;
    

                        if(value > 100)
                        
                                    {
                                    value= 100;
    

                                    }
                                
(JavaTemps(), this->setValue(value));
    
}


    auto SliderAnimation::getThumbDx() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->getDx());;
}


    auto SliderAnimation::getThumbWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->animationInterfaceArray[3]))->getWidth());;
}


    auto SliderAnimation::getValue() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->value;
}


    auto SliderAnimation::setFocus(bool hasFocus) -> void{
this->hasFocus= hasFocus;
    
}




        #endif //ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_CPP
