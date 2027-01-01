
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDParticleEmitter.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/Arrays.h>

      
#include <java/util/Random.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/layer/Particle.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
// Software particles in scene coordinates. Active particles occupy the start of the array. 

GDParticleEmitter::GDParticleEmitter(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDParticleEmitter::Particle::Particle() : Particle(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDParticleEmitter::Particle::javaConstruct() -> void {
        }
        
GDParticleEmitter::Particle::Particle(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDParticleEmitter::GDParticleEmitter(int32_t capacity, int32_t tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, JavaArray<int32_t> start, JavaArray<int32_t> end, bool additive, bool line, double width, double height, double initialSize, double finalSize, std::string resource) : GDParticleEmitter(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource));
        }
        
auto GDParticleEmitter::javaConstruct(int32_t capacity, int32_t tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, JavaArray<int32_t> start, JavaArray<int32_t> end, bool additive, bool line, double width, double height, double initialSize, double finalSize, std::string resource) -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->particles= javaFresh(JavaArray<Particle*>(JavaTemps().keep(Math::max(1, capacity)))));
    
this->flow= flow;
    
this->autoDestroy= autoDestroy;
    
this->radius= radius;
    
this->angle= fromAngle;
    
this->arc= toAngle -fromAngle;
    
this->force= minForce;
    
this->forceRange= maxForce -minForce;
    
this->lifetime= minLife;
    
this->lifeRange= maxLife -minLife;
    
this->gravityX= gravityX;
    
this->gravityY= gravityY;
    
this->start= start;
    
this->end= end;
    
this->additive= additive;
    
this->line= line;
    
this->width= width;
    
this->height= height;
    
this->initialSize= initialSize *0.01;
    
this->sizeChange= (finalSize -initialSize) *0.01;
    

                        if((JavaTemps(), !line && !JavaString::isEmpty(resource)))
                        
                                    {
                                    
    JavaFin<Image*> image = (JavaTemps(), javaFresh(GDWorldImage::load(resource)));;
    
(JavaTemps(), this->textureWidth= javaFresh(image->getWidth()));
    
(JavaTemps(), this->textureHeight= javaFresh(image->getHeight()));
    
(JavaTemps(), this->texture= javaFresh(JavaArray<int32_t>(this->textureWidth *this->textureHeight)));
    
(JavaTemps(), image->getRGB(javaRaw(this->texture), int32_t(0), javaRaw(this->textureWidth), int32_t(0), int32_t(0), javaRaw(this->textureWidth), javaRaw(this->textureHeight)));
    

                                    }
                                
this->remaining= tank;
    
}


    auto GDParticleEmitter::configureRendering(bool disk, double minSpin, double maxSpin) -> void{
this->disk= disk;
    
(JavaTemps(), this->minSpin= javaFresh(Math::toRadians(minSpin)));
    
(JavaTemps(), this->spinRange= javaFresh(Math::toRadians(maxSpin -minSpin)));
    
}


    auto GDParticleEmitter::size() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->count;
}


    auto GDParticleEmitter::emit() -> void{

                        if((JavaTemps(), this->particles[this->count] == 
                                    nullptr)
                                )
                        
                                    {
                                    (JavaTemps(), this->particles[this->count]= javaFresh(JavaNew<Particle>().get()));
    

                                    }
                                

    JavaFin<Particle*> particle = (JavaTemps(), javaFresh(this->particles[this->count++]));;
    

    double direction = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->angle +this->arc *javaHere(this->random)->nextDouble())));;
    

    double speed = (JavaTemps(), this->force +this->forceRange *javaHere(this->random)->nextDouble());;
    

    double distance = (JavaTemps(), this->radius *Math::sqrt(JavaTemps().keep(javaHere(this->random)->nextDouble())));;
    

    double bearing = (JavaTemps(), javaHere(this->random)->nextDouble() *2 *Math::PI);;
    
(JavaTemps(), particle->x= javaFresh(distance *Math::cos(bearing)));
    
(JavaTemps(), particle->y= javaFresh(distance *Math::sin(bearing)));
    
(JavaTemps(), particle->vx= javaFresh(speed *Math::cos(direction)));
    
(JavaTemps(), particle->vy= javaFresh(speed *Math::sin(direction)));
    
(JavaTemps(), particle->age= 0);
    
(JavaTemps(), particle->spin= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->minSpin)); return javaOrdered1 +[&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(javaRaw(this->spinRange)); return javaOrdered1_1 *javaHere(this->random)->nextDouble(); }(); }()));
    
(JavaTemps(), particle->bearing= direction);
    
(JavaTemps(), particle->life= javaFresh(Math::max(0.001, JavaTemps().keep(this->lifetime +this->lifeRange *javaHere(this->random)->nextDouble()))));
    

                        if(this->remaining > 0)
                        
                                    {
                                    this->remaining--;
    

                                    }
                                
}


    auto GDParticleEmitter::step(int64_t elapsed) -> bool{

    double seconds = elapsed *0.001;;
    



        
                        for (
    int32_t i = this->count -1;i >= 0; i--)
        {

    JavaFin<Particle*> particle = (JavaTemps(), javaFresh(this->particles[i]));;
    
(JavaTemps(), particle->age += javaAdded(seconds));
    

                        if((JavaTemps(), particle->age >= particle->life))
                        
                                    {
                                    (JavaTemps(), this->particles[i]= javaFresh(this->particles[--this->count]));
    
(JavaTemps(), this->particles[this->count]= particle);
    


                        continue;
                    

                                    }
                                
(JavaTemps(), particle->x += javaAdded(JavaTemps().keep((particle->vx +this->gravityX *seconds *0.5) *seconds)));
    
(JavaTemps(), particle->y += javaAdded(JavaTemps().keep((particle->vy +this->gravityY *seconds *0.5) *seconds)));
    
(JavaTemps(), particle->vx += javaAdded(this->gravityX *seconds));
    
(JavaTemps(), particle->vy += javaAdded(this->gravityY *seconds));
    
}

(JavaTemps(), this->credit += this->flow < 0
                        ?
                                this->particles.javaLength()
                                :

                            this->flow *seconds);
    

    int32_t requested = javaNumberCast<int32_t>(javaRaw(this->credit));;
    
this->credit -= requested;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < requested && this->remaining != 0 && this->count < this->particles.javaLength()); i++)
        {
(JavaTemps(), this->emit());
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->autoDestroy && this->remaining == 0 && this->count == 0;
}


    auto GDParticleEmitter::channel(int32_t index, double t) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((this->start[index] +(this->end[index] -this->start[index]) *t))))))));;
}


    auto GDParticleEmitter::blend(int32_t index, int32_t alpha, int32_t red, int32_t green, int32_t blue) -> void{

                        if(alpha == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t previous = (JavaTemps(), this->pixels[index]);;
    

    int32_t weight = this->additive
                        ?
                                255
                                :

                            255 -alpha;;
    

    int32_t a = (JavaTemps(), Math::min(255, JavaTemps().keep(alpha +(previous>> JavaUnsignedShift() >>24) *weight /255)));;
    

    int32_t r = (JavaTemps(), Math::min(255, JavaTemps().keep((red *alpha +((previous>> JavaUnsignedShift() >>16)&255) *weight) /255)));;
    

    int32_t g = (JavaTemps(), Math::min(255, JavaTemps().keep((green *alpha +((previous>> JavaUnsignedShift() >>8)&255) *weight) /255)));;
    

    int32_t b = (JavaTemps(), Math::min(255, (blue *alpha +(previous&255) *weight) /255));;
    
(JavaTemps(), this->pixels[index]= (a<<24) | (r<<16) | (g<<8) | b);
    
}


    auto GDParticleEmitter::paint(Graphics* graphics, int32_t x, int32_t y) -> void{

                        if(this->count == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t left = Integer.MAX_VALUE;;
    

    int32_t top = Integer.MAX_VALUE;;
    

    int32_t right = Integer.MIN_VALUE;;
    

    int32_t bottom = Integer.MIN_VALUE;;
    

    int32_t pad = (JavaTemps(), 2 +javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep((this->width +this->height) *Math::max(javaRaw(this->initialSize), this->initialSize +this->sizeChange))))));;
    



        
                        for (
    int32_t i = 0;i < this->count; i++)
        {

    JavaFin<Particle*> p = (JavaTemps(), javaFresh(this->particles[i]));;
    
(JavaTemps(), left= Math::min(left, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(p->x)) -pad)));
    
(JavaTemps(), right= Math::max(right, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(p->x)) +pad)));
    
(JavaTemps(), top= Math::min(top, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(p->y)) -pad)));
    
(JavaTemps(), bottom= Math::max(bottom, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(p->y)) +pad)));
    
}

(JavaTemps(), left= Math::max(left, JavaTemps().keep(javaHere(graphics)->getClipX() -x)));
    
(JavaTemps(), top= Math::max(top, JavaTemps().keep(javaHere(graphics)->getClipY() -y)));
    
(JavaTemps(), right= Math::min(right, JavaTemps().keep(javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth() -x)));
    
(JavaTemps(), bottom= Math::min(bottom, JavaTemps().keep(javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight() -y)));
    

    int32_t stride = right -left;;
    

    int32_t rows = bottom -top;;
    

                        if(stride <= 0 || rows <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t length = stride *rows;;
    

                        if((JavaTemps(), this->pixels.javaLength() < length))
                        
                                    {
                                    (JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(length +length /4)));
    

                                    }
                                
(JavaTemps(), Arrays::fill(javaRaw(this->pixels), int32_t(0), length, int32_t(0)));
    



        
                        for (
    int32_t i = 0;i < this->count; i++)
        {

    JavaFin<Particle*> p = (JavaTemps(), javaFresh(this->particles[i]));;
    

    double t = (JavaTemps(), p->age /javaDivisor(JavaTemps().keep(p->life)));;
    

    int32_t alpha = (JavaTemps(), this->channel(3, t));;
    

    int32_t red = (JavaTemps(), this->channel(int32_t(0), t));;
    

    int32_t green = (JavaTemps(), this->channel(1, t));;
    

    int32_t blue = (JavaTemps(), this->channel(2, t));;
    

    double scale = this->initialSize +t *this->sizeChange;;
    

    int32_t w = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->width *scale))))));;
    

    int32_t h = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->height *scale))))));;
    

    int32_t cx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(p->x)))) -left);;
    

    int32_t cy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(p->y)))) -top);;
    

                        if(this->disk)
                        
                                    {
                                    


        
                        for (
    int32_t dy = (JavaTemps(), Math::max( -w,  -cy));(JavaTemps(), dy <= Math::min(w, rows -1 -cy)); dy++)
        {

    int32_t extent = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::sqrt(static_cast<double>(w) *w -static_cast<double>(dy) *dy))));;
    



        
                        for (
    int32_t dx = (JavaTemps(), Math::max( -extent,  -cx));(JavaTemps(), dx <= Math::min(extent, stride -1 -cx)); dx++)
        {
(JavaTemps(), this->blend((cy +dy) *stride +cx +dx, alpha, red, green, blue));
    
}

}


                                    }
                                
                             else 
                        if(this->line)
                        
                                    {
                                    
    double direction = (JavaTemps(), p->spin == 0 && (p->vx != 0 || p->vy != 0)
                        ?
                                Math::atan2(JavaTemps().keep(p->vy), JavaTemps().keep(p->vx))
                                :

                            p->bearing +p->age *p->spin);;
    

    double cos = (JavaTemps(), Math::cos(direction));;
    

    double sin = (JavaTemps(), Math::sin(direction));;
    



        
                        for (
    int32_t j =  -w /2;j < w -w /2; j++)
        {



        
                        for (
    int32_t k =  -h /2;k < h -h /2; k++)
        {

    int32_t px = (JavaTemps(), cx +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(cos *j -sin *k))));;
    

    int32_t py = (JavaTemps(), cy +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(sin *j +cos *k))));;
    

                        if(px >= 0 && py >= 0 && px < stride && py < rows)
                        
                                    {
                                    (JavaTemps(), this->blend(py *stride +px, alpha, red, green, blue));
    

                                    }
                                
}

}


                                    }
                                
                             else 
                        if((JavaTemps(), p->spin != 0))
                        
                                    {
                                    
    double cos = (JavaTemps(), Math::cos(JavaTemps().keep(p->age *p->spin)));;
    

    double sin = (JavaTemps(), Math::sin(JavaTemps().keep(p->age *p->spin)));;
    

    int32_t radius = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(Math::hypot(w, h) /2)))));;
    



        
                        for (
    int32_t py = (JavaTemps(), Math::max(int32_t(0), cy -radius));(JavaTemps(), py < Math::min(rows, cy +radius)); py++)
        {



        
                        for (
    int32_t px = (JavaTemps(), Math::max(int32_t(0), cx -radius));(JavaTemps(), px < Math::min(stride, cx +radius)); px++)
        {

    double dx = px -cx +0.5;;
    

    double dy = py -cy +0.5;;
    

    int32_t sx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep((0.5 +(dx *cos +dy *sin) /javaDivisor(w)) *this->textureWidth)))));;
    

    int32_t sy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep((0.5 +(dy *cos -dx *sin) /javaDivisor(h)) *this->textureHeight)))));;
    

                        if(sx < 0 || sy < 0 || sx >= this->textureWidth || sy >= this->textureHeight)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t sample = (JavaTemps(), this->texture[sy *this->textureWidth +sx]);;
    
(JavaTemps(), this->blend(py *stride +px, JavaTemps().keep(alpha *(sample>> JavaUnsignedShift() >>24) /255), JavaTemps().keep(red *((sample>> JavaUnsignedShift() >>16)&255) /255), JavaTemps().keep(green *((sample>> JavaUnsignedShift() >>8)&255) /255), blue *(sample&255) /255));
    
}

}


                                    }
                                
                        else {
                            
    int32_t ox = cx -w /2;;
    

    int32_t oy = cy -h /2;;
    



        
                        for (
    int32_t py = (JavaTemps(), Math::max(int32_t(0), oy));(JavaTemps(), py < Math::min(rows, oy +h)); py++)
        {

    int32_t sy = (JavaTemps(), (py -oy) *this->textureHeight /javaDivisor(h));;
    



        
                        for (
    int32_t px = (JavaTemps(), Math::max(int32_t(0), ox));(JavaTemps(), px < Math::min(stride, ox +w)); px++)
        {

    int32_t sample = (JavaTemps(), this->texture[sy *this->textureWidth +(px -ox) *this->textureWidth /javaDivisor(w)]);;
    
(JavaTemps(), this->blend(py *stride +px, JavaTemps().keep(alpha *(sample>> JavaUnsignedShift() >>24) /255), JavaTemps().keep(red *((sample>> JavaUnsignedShift() >>16)&255) /255), JavaTemps().keep(green *((sample>> JavaUnsignedShift() >>8)&255) /255), blue *(sample&255) /255));
    
}

}


                        }
                            
}




        
                        for (
    int32_t i = 0;i < length; i++)
        {

    int32_t pixel = (JavaTemps(), this->pixels[i]);;
    

    int32_t alpha = (JavaTemps(), pixel>> JavaUnsignedShift() >>24);;
    

                        if(alpha > 0 && alpha < 255)
                        
                                    {
                                    (JavaTemps(), this->pixels[i]= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep((alpha<<24) | ((((pixel>> JavaUnsignedShift() >>16)&255) *255 /javaDivisor(alpha))<<16))); return javaOrdered1_1 | ((((pixel>> JavaUnsignedShift() >>8)&255) *255 /javaDivisor(alpha))<<8); }())); return javaOrdered1 | ((pixel&255) *255 /javaDivisor(alpha)); }()));
    

                                    }
                                
}

(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), stride, x +left, y +top, stride, rows, true));
    
}


    auto GDParticleEmitter::javaFields() -> void{
(JavaTemps(), this->random= javaFresh(JavaNew<Random>().get()));
    
this->texture= { -1};
    
this->textureWidth= 1;
    
this->textureHeight= 1;
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_CPP
