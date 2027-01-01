
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDNoise2D.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Random.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Scene-local 2D simplex noise for procedural terrain expressions. 

GDNoise2D::GDNoise2D(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        decltype(GDNoise2D::SKEW) GDNoise2D::SKEW = (JavaTemps(), (Math::sqrt(3) -1) /2);
decltype(GDNoise2D::UNSKEW) GDNoise2D::UNSKEW = (JavaTemps(), (3 -Math::sqrt(3)) /6);
decltype(GDNoise2D::X) GDNoise2D::X = {1, -1,1, -1,1, -1,1, -1,0,0,0,0};
decltype(GDNoise2D::Y) GDNoise2D::Y = {1,1, -1, -1,0,0,0,0,1, -1,1, -1};

GDNoise2D::GDNoise2D() : GDNoise2D(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDNoise2D::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->setSeed(int32_t(0)));
    
}


    auto GDNoise2D::seed() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->seed_;
}


    auto GDNoise2D::setSeed(int32_t seed_) -> void{
this->seed_= seed_;
    

    JavaFin<Random*> random = (JavaTemps(), javaFresh(JavaNew<Random>(seed_).get()));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->permutation.javaLength()); i++)
        {

    int32_t j = (JavaTemps(), random->nextInt(i +1));;
    
(JavaTemps(), this->permutation[i]= javaFresh(this->permutation[j]));
    
(JavaTemps(), this->permutation[j]= i);
    
}

}


    auto GDNoise2D::contribution(int32_t i, int32_t j, double x, double y) -> double{

    double weight = 0.5 -x *x -y *y;;
    

                        if(weight <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    int32_t gradient = (JavaTemps(), javaRemainder(JavaTemps().keep(this->permutation[(i +this->permutation[j&255])&255]), JavaTemps().keep(GDNoise2D::X.javaLength())));;
    

    double square = weight *weight;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(square *square *(x *GDNoise2D::X[gradient] +y *GDNoise2D::Y[gradient]));
}


    auto GDNoise2D::value(double x, double y) -> double{

    double skew = (x +y) *GDNoise2D::SKEW;;
    

    int32_t i = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(x +skew))));;
    

    int32_t j = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(y +skew))));;
    

    double unskew = (i +j) *GDNoise2D::UNSKEW;;
    

    double a = x -i +unskew;;
    

    double b = y -j +unskew;;
    

    int32_t stepX = a > b
                        ?
                                1
                                :

                            0;;
    

    int32_t stepY = 1 -stepX;;
    

    double far = 2 *GDNoise2D::UNSKEW -1;;
    

    double total = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->contribution(i, j, a, b))); return javaOrdered1_1 +this->contribution(i +stepX, j +stepY, a -stepX +GDNoise2D::UNSKEW, b -stepY +GDNoise2D::UNSKEW); }())); return javaOrdered1 +this->contribution(i +1, j +1, a +far, b +far); }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max( -1.0, JavaTemps().keep(Math::min(1.0, 70 *total))));;
}


    auto GDNoise2D::javaFields() -> void{
(JavaTemps(), this->permutation= javaFresh(JavaArray<int32_t>(256)));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_CPP
