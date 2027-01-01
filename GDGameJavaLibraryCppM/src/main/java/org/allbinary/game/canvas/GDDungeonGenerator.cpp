
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDDungeonGenerator.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/Random.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#elif __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#elif __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#endif
// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 

GDDungeonGenerator::GDDungeonGenerator(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDDungeonGenerator::GDDungeonGenerator(int32_t width, int32_t height, Random* random) : GDDungeonGenerator(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(width, height, random));
        }
        
auto GDDungeonGenerator::javaConstruct(int32_t width, int32_t height, Random* random) -> void
            {
        (JavaTemps(), this->javaFields());

                        if((JavaTemps(), width < 3 || height < 3 || width > GDDungeonGenerator::MAX_CELLS /javaDivisor(height)))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Invalid dungeon grid"));

                                    }
                                
this->width= width;
    
this->height= height;
    
(JavaTemps(), this->tiles= javaFresh(JavaArray<int32_t>(width *height)));
    
this->random= random;
    
}


    auto GDDungeonGenerator::range(int32_t min, int32_t max) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(min +javaHere(this->random)->nextInt(JavaTemps().keep(Math::max(1, max -min +1))));
}


    auto GDDungeonGenerator::free(int32_t x, int32_t y, int32_t w, int32_t h) -> bool{



        
                        for (
    int32_t row = y -1;row <= y +h; row++)
        {



        
                        for (
    int32_t col = x -1;col <= x +w; col++)
        {

                        if((JavaTemps(), this->tiles[row *this->width +col] != 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDDungeonGenerator::rooms(int32_t count, int32_t minW, int32_t maxW, int32_t minH, int32_t maxH, int32_t attempts, int32_t thickness, bool loop, int32_t extra) -> void{

                        if(minW > this->width -2 || minH > this->height -2)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t attempt = 0;(JavaTemps(), attempt < attempts && javaHere(this->rooms_)->size() < count); attempt++)
        {

    int32_t w = (JavaTemps(), this->range(JavaTemps().keep(Math::max(1, minW)), JavaTemps().keep(Math::min(this->width -2, maxW))));;
    

    int32_t h = (JavaTemps(), this->range(JavaTemps().keep(Math::max(1, minH)), JavaTemps().keep(Math::min(this->height -2, maxH))));;
    

    int32_t x = (JavaTemps(), this->range(1, this->width -w -1));;
    

    int32_t y = (JavaTemps(), this->range(1, this->height -h -1));;
    

                        if((JavaTemps(), !this->free(x, y, w, h)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(this->rooms_)->add(JavaTemps().keep((JavaArray<int32_t>{x,y,w,h}))));
    



        
                        for (
    int32_t row = y;row < y +h; row++)
        {



        
                        for (
    int32_t col = x;col < x +w; col++)
        {
(JavaTemps(), this->tiles[row *this->width +col]= javaFresh(javaHere(this->rooms_)->size()));
    
}

}

}


    int32_t size = (JavaTemps(), javaHere(this->rooms_)->size());;
    

                        if(size < 2)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t i = 1;i < size; i++)
        {
(JavaTemps(), this->join(i -1, i, thickness));
    
}


                        if(loop && size > 2)
                        
                                    {
                                    (JavaTemps(), this->join(size -1, int32_t(0), thickness));
    

                                    }
                                



        
                        for (
    int32_t i = 0;i < extra; i++)
        {

    int32_t start = (JavaTemps(), javaHere(this->random)->nextInt(size));;
    
(JavaTemps(), this->join(start, JavaTemps().keep(javaRemainder(JavaTemps().keep((start +this->range(1, size -1))), size)), thickness));
    
}

}


    auto GDDungeonGenerator::join(int32_t from, int32_t to, int32_t thickness) -> void{

    JavaArray<int32_t> a = (JavaTemps(), javaHere(this->rooms_)->get(from));;
    

    JavaArray<int32_t> b = (JavaTemps(), javaHere(this->rooms_)->get(to));;
    

    int32_t x = (JavaTemps(), a[0] +a[2] /2);;
    

    int32_t y = (JavaTemps(), a[1] +a[3] /2);;
    

    int32_t targetX = (JavaTemps(), b[0] +b[2] /2);;
    

    int32_t targetY = (JavaTemps(), b[1] +b[3] /2);;
    

    bool horizontal = (JavaTemps(), javaHere(this->random)->nextBoolean());;
    

    int32_t size = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::min(thickness, JavaTemps().keep(Math::min(javaRaw(this->width), javaRaw(this->height)))))));;
    

        while(x != targetX || y != targetY)
        {

                        if(x != targetX && (horizontal || y == targetY))
                        
                                    {
                                    x += x < targetX
                        ?
                                1
                                :

                             -1;
    

                                    }
                                
                        else {
                            y += y < targetY
                        ?
                                1
                                :

                             -1;
    

                        }
                            



        
                        for (
    int32_t row = (JavaTemps(), Math::max(1, y -size /2));(JavaTemps(), row < Math::min(this->height -1, y +(size +1) /2)); row++)
        {



        
                        for (
    int32_t col = (JavaTemps(), Math::max(1, x -size /2));(JavaTemps(), col < Math::min(this->width -1, x +(size +1) /2)); col++)
        {

    int32_t cell = row *this->width +col;;
    

                        if((JavaTemps(), this->tiles[cell] == 0))
                        
                                    {
                                    (JavaTemps(), this->tiles[cell]= GDDungeonGenerator::CORRIDOR);
    

                                    }
                                
}

}

this->steps++;
    
}

}


    auto GDDungeonGenerator::cave(double fraction, int32_t brush, int32_t border) -> void{

    int32_t margin = (JavaTemps(), Math::max(1, border));;
    

                        if((JavaTemps(), margin > (Math::min(javaRaw(this->width), javaRaw(this->height)) -1) /2))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t target = (JavaTemps(), Math::min((this->width -2 *margin) *(this->height -2 *margin), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(Math::min(1, fraction) *this->tiles.javaLength())))))));;
    

    JavaArray<int32_t> frontier = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(this->tiles.javaLength())));;
    

    JavaArray<bool> queued = (JavaTemps(), JavaArray<bool>(JavaTemps().keep(this->tiles.javaLength())));;
    

    int32_t center = this->height /2 *this->width +this->width /2;;
    

    int32_t head = center;;
    
(JavaTemps(), frontier[0]= head);
    
(JavaTemps(), queued[head]= true);
    

    int32_t active = 1;;
    

    int32_t carved = 0;;
    

    int32_t retraced = 0;;
    

    JavaArray<int32_t> directions = {1, -1,javaRaw(this->width), -this->width};;
    

    int32_t size = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::min(brush, JavaTemps().keep(Math::min(javaRaw(this->width), javaRaw(this->height)))))));;
    

        while(carved < target && active > 0)
        {

                        if(retraced >= size *4)
                        
                                    {
                                    
    int32_t index = (JavaTemps(), javaHere(this->random)->nextInt(active));;
    
(JavaTemps(), head= frontier[index]);
    
(JavaTemps(), frontier[index]= javaFresh(frontier[--active]));
    

                        if((JavaTemps(), this->tiles[head] != 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
this->restarts++;
    

                                    }
                                

    int32_t previous = carved;;
    

    int32_t x = (JavaTemps(), head % javaDivisor(javaRaw(this->width)));;
    

    int32_t y = (JavaTemps(), head /javaDivisor(javaRaw(this->width)));;
    



        
                        for (
    int32_t row = (JavaTemps(), Math::max(margin, y -size /2));(JavaTemps(), row < Math::min(this->height -margin, y +(size +1) /2)); row++)
        {



        
                        for (
    int32_t col = (JavaTemps(), Math::max(margin, x -size /2));(JavaTemps(), col < Math::min(this->width -margin, x +(size +1) /2)); col++)
        {

    int32_t cell = row *this->width +col;;
    

                        if((JavaTemps(), this->tiles[cell] != 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), this->tiles[cell]= GDDungeonGenerator::FLOOR);
    
carved++;
    

                        for (int32_t delta : javaRange([&] { return javaIterable(directions); }))
                            {

    int32_t next = cell +delta;;
    

    int32_t nx = (JavaTemps(), next % javaDivisor(javaRaw(this->width)));;
    

    int32_t ny = (JavaTemps(), next /javaDivisor(javaRaw(this->width)));;
    

                        if((JavaTemps(), !queued[next] && this->tiles[next] == 0 && nx >= margin && nx < this->width -margin && ny >= margin && ny < this->height -margin))
                        
                                    {
                                    (JavaTemps(), frontier[active++]= next);
    
(JavaTemps(), queued[next]= true);
    

                                    }
                                
}

}

}

this->steps++;
    
retraced= previous == carved
                        ?
                                retraced +1
                                :

                            0;
    

    int32_t next = (JavaTemps(), head +directions[javaHere(this->random)->nextInt(4)]);;
    

                        if((JavaTemps(), next % javaDivisor(javaRaw(this->width)) < margin || next % javaDivisor(javaRaw(this->width)) >= this->width -margin || next /javaDivisor(javaRaw(this->width)) < margin || next /javaDivisor(javaRaw(this->width)) >= this->height -margin))
                        
                                    {
                                    head= center;
    
this->restarts++;
    

                                    }
                                
                        else {
                            head= next;
    

                        }
                            
}

}


    auto GDDungeonGenerator::neighbors(int32_t cell) -> int32_t{

    int32_t count = 0;;
    



        
                        for (
    int32_t dy =  -1;dy <= 1; dy++)
        {



        
                        for (
    int32_t dx =  -1;dx <= 1; dx++)
        {

    int32_t x = (JavaTemps(), cell % javaDivisor(javaRaw(this->width)) +dx);;
    

    int32_t y = (JavaTemps(), cell /javaDivisor(javaRaw(this->width)) +dy);;
    

                        if((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this->width || y >= this->height)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t adjacent = (JavaTemps(), this->tiles[y *this->width +x]);;
    

                        if(adjacent != 0)
                        
                                    {
                                    count++;
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count;
}


    auto GDDungeonGenerator::entrance(int32_t cell) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->tiles[cell] == GDDungeonGenerator::CORRIDOR && (this->tiles[cell -1] > 0 || this->tiles[cell +1] > 0 || this->tiles[cell -this->width] > 0 || this->tiles[cell +this->width] > 0));
}


    auto GDDungeonGenerator::enabled(std::string value) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::equalsIgnoreCase("yes", value) || JavaString::equalsIgnoreCase("true", value) || JavaObjects::equals("1", value));
}


                //@Throws(Exception.constructor)
            
    auto GDDungeonGenerator::generate(GDInstruction* call, bool cave, HashMap<std::string, GDExtensionObjectList*>* objects, HashMap<std::string, std::string>* images) -> bool{

    int32_t tile = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(1))));;
    

    int32_t width = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(2))));;
    

    int32_t height = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(3))));;
    

                        if((JavaTemps(), tile <= 0 || width < 3 || height < 3 || width > GDDungeonGenerator::MAX_CELLS /javaDivisor(height) || tile > Integer.MAX_VALUE /javaDivisor(JavaTemps().keep(Math::max(width, height)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDDungeonGenerator*> map = (JavaTemps(), javaFresh(JavaNew<GDDungeonGenerator>(width, height, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(call)->state))->instanceRandom)).get()));;
    

    std::string layer = (JavaTemps(), GDInstructionOperands::unquote(JavaTemps().keep(javaHere(call)->p(cave
                        ?
                                6
                                :

                            8))));;
    

    bool clear = (JavaTemps(), GDDungeonGenerator::enabled(JavaTemps().keep(javaHere(call)->p(cave
                        ?
                                11
                                :

                            19))));;
    

    std::string floor = (JavaTemps(), javaHere(call)->p(5));;
    

    std::string wall = (JavaTemps(), javaHere(call)->p(cave
                        ?
                                12
                                :

                            20));;
    

                        if((JavaTemps(), !javaHere(objects)->containsKey(floor) || (!cave && !javaHere(objects)->containsKey(JavaTemps().keep(javaHere(call)->p(6))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(cave)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(call)->n(8))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(9))))); return map->cave(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(10))))); }());
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(7))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(9))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(10))))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(11))))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(12))))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(15))))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(17))))); auto&& javaOrdered8 = javaOrdered(JavaTemps().keep(GDDungeonGenerator::enabled(JavaTemps().keep(javaHere(call)->p(16))))); return map->rooms(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), std::move(javaOrdered8), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(call)->n(18))))); }());
    

                        }
                            
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(call)->variables))->set(JavaTemps().keep(javaHere(call)->scene), "__DungeonGenerator.StepsTaken", JavaTemps().keep(map->steps)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(call)->variables))->set(JavaTemps().keep(javaHere(call)->scene), "__DungeonGenerator.WalkerRestarts", JavaTemps().keep(map->restarts)));
    

    JavaFin<GDInstructionState*> state = (JavaTemps(), javaFresh(javaHere(call)->state));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->dungeonLayers))->add(layer)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((width *tile -javaHere(JavaTemps().keep(javaHere(call)->util))->SceneWindowWidth()) /2)); return javaHere(state)->centerWorldView(layer, std::move(javaOrdered1), JavaTemps().keep((height *tile -javaHere(JavaTemps().keep(javaHere(call)->util))->SceneWindowHeight()) /2)); }());
    

    double preview = (JavaTemps(), javaHere(call)->numericVariable(JavaTemps().keep(javaHere(call)->scene), "ZoomTarget"));;
    

                        if(preview > 0)
                        
                                    {
                                    (JavaTemps(), javaHere(state)->setCameraZoom(layer, preview));
    

                                    }
                                

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(JavaTemps().keep(map->rooms_))->size()); i++)
        {

    JavaArray<int32_t> bounds = (JavaTemps(), javaHere(JavaTemps().keep(map->rooms_))->get(i));;
    

    JavaFin<GDGameLayer*> room = (JavaTemps(), javaFresh(GDDungeonGenerator::place(javaRaw(state), JavaTemps().keep(javaHere(objects)->get(floor)), JavaTemps().keep(javaHere(images)->get(floor)), layer, JavaTemps().keep(tile *bounds[0]), JavaTemps().keep(tile *bounds[1]), JavaTemps().keep(tile *bounds[2]), JavaTemps().keep(tile *bounds[3]))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(room->gdObject), "__DungeonGenerator.RoomID", i +1));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(room->gdObject), "__DungeonGenerator.RoomWidth", JavaTemps().keep(bounds[2])));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(room->gdObject), "__DungeonGenerator.RoomHeight", JavaTemps().keep(bounds[3])));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(room->gdObject), "__DungeonGenerator.Visited", true));
    
}




        
                        for (
    int32_t cell = 0;(JavaTemps(), cell < map->tiles.javaLength()); cell++)
        {

    int32_t kind = (JavaTemps(), map->tiles[cell]);;
    

                        if(kind > 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    std::string name;;
    

                        if(kind == GDDungeonGenerator::FLOOR)
                        
                                    {
                                    name= floor;
    

                                    }
                                
                             else 
                        if(kind == GDDungeonGenerator::CORRIDOR)
                        
                                    {
                                    (JavaTemps(), name= javaHere(call)->p(6));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(objects)->containsKey(wall) && map->neighbors(cell) != 0))
                        
                                    {
                                    name= wall;
    

                                    }
                                
                             else 
                        if((JavaTemps(), !clear && javaHere(objects)->containsKey(JavaTemps().keep(javaHere(call)->p(4)))))
                        
                                    {
                                    (JavaTemps(), name= javaHere(call)->p(4));
    

                                    }
                                
                        else {
                            

                        continue;
                    

                        }
                            

    JavaFin<GDGameLayer*> item = (JavaTemps(), javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(tile *(cell % javaDivisor(width)))); return GDDungeonGenerator::place(javaRaw(state), JavaTemps().keep(javaHere(objects)->get(name)), JavaTemps().keep(javaHere(images)->get(name)), layer, std::move(javaOrdered1), JavaTemps().keep(tile *(cell /javaDivisor(width))), tile, tile); }()));;
    

                        if(kind == GDDungeonGenerator::CORRIDOR)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(item->gdObject)); return javaHere(JavaTemps().keep(javaHere(state)->variables))->set(std::move(javaOrdered1), "__DungeonGenerator.IsRoomEntrance", JavaTemps().keep(map->entrance(cell)
                        ?
                                1
                                :

                            0)); }());
    

                                    }
                                
                             else 
                        if((JavaTemps(), kind == GDDungeonGenerator::FLOOR && GDDungeonGenerator::enabled(JavaTemps().keep(javaHere(call)->p(13)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(item->gdObject)); return javaHere(JavaTemps().keep(javaHere(state)->variables))->set(std::move(javaOrdered1), "__DungeonGenerator.Neighbors", JavaTemps().keep(map->neighbors(cell))); }());
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDDungeonGenerator::place(GDInstructionState* state, GDExtensionObjectList* factory, std::string image, std::string layer, int32_t x, int32_t y, int32_t width, int32_t height) -> GDGameLayer*{

    JavaFin<GDGameLayer*> item = (JavaTemps(), javaFresh(javaHere(factory)->createSized(javaRaw(state), x, y, layer, width, height, JavaTemps().keep(JavaString::isEmpty(image)
                        ?
                                javaRaw(GDObject::NO_SHARED_FRAME)
                                :

                            javaHere(state)->worldImage(image)))));;
    
(JavaTemps(), item->setTextGeometry(width, height));
    
(JavaTemps(), item->viewZoom= javaFresh(javaHere(state)->cameraZoom(layer)));
    
(JavaTemps(), item->viewOriginX= javaFresh(javaHere(state)->cameraLeft(layer)));
    
(JavaTemps(), item->viewOriginY= javaFresh(javaHere(state)->cameraTop(layer)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(item);
}


    auto GDDungeonGenerator::javaFields() -> void{
(JavaTemps(), this->rooms_= javaFresh(JavaNew<ArrayList<JavaArray<int32_t>>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDUNGEONGENERATOR_CPP
