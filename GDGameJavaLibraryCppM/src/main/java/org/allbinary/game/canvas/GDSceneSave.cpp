
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDSceneSave.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
#include <org/json/me/JSONArray.h>

      
#include <org/json/me/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Profiles.h"
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#elif __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#elif __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#elif __has_include("GDGlobals.h")
#include "GDGlobals.h"
#endif
//#include "org/allbinary/game/canvas/Definition.h"
// Local save slots for primitive scene variables and sprite placements. 

GDSceneSave::GDSceneSave() : GDSceneSave(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSceneSave::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDSceneSave::GDSceneSave(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSceneSave::Profiles::Profiles(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSceneSave::Profiles::Profiles(bool standard, std::string names) : Profiles(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(standard, names));
        }
        
auto GDSceneSave::Profiles::javaConstruct(bool standard, std::string names) -> void
            {
this->standard= standard;
    
(JavaTemps(), this->names= javaFresh(JavaString::split(names, ",")));
    
}


    auto GDSceneSave::Profiles::allows(std::string profile) -> bool{

                        for (std::string candidate : javaRange([&] { return javaIterable(JavaTemps().keep(JavaString::split(profile, ","))); }))
                            {

    std::string value = (JavaTemps(), JavaString::trim(candidate));;
    

                        if((JavaTemps(), (JavaString::isEmpty(javaRaw(value)) || JavaObjects::equals(javaRaw(GDSceneSave::DEFAULT), javaRaw(value))) && this->standard))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(value))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        for (std::string name : javaRange([&] { return javaIterable(javaRaw(this->names)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(javaRaw(value), JavaTemps().keep(JavaString::trim(name)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GDSceneSave::Definition::Definition() : Definition(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSceneSave::Definition::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDSceneSave::Definition::Definition(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDSceneSave::Definition::variable(std::string name, bool global) -> void{

                        if(global)
                        
                                    {
                                    (JavaTemps(), javaHere(this->globals)->add(name));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->locals)->add(name));
    

                        }
                            
}


    auto GDSceneSave::Definition::anyType(std::string name, GDExtensionObjectList* factory, bool standard, std::string profiles) -> void{
(JavaTemps(), javaHere(this->profiles)->put(name, JavaTemps().keep(JavaNew<Profiles>(standard, profiles).get())));
    
(JavaTemps(), javaHere(this->types)->put(name, javaRaw(factory)));
    
}


    auto GDSceneSave::Definition::javaFields() -> void{
(JavaTemps(), this->profiles= javaFresh(JavaNew<HashMap<std::string, Profiles*>>().get()));
    
(JavaTemps(), this->types= javaFresh(JavaNew<HashMap<std::string, GDExtensionObjectList*>>().get()));
    
(JavaTemps(), this->globals= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->locals= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
}


    auto GDSceneSave::clear() -> void{
this->saveFrame=  -1;
    
this->loadFrame=  -1;
    
this->lastSave=  -1;
    
this->lastLoad=  -1;
    
(JavaTemps(), javaHere(this->settings)->clear());
    
}


    auto GDSceneSave::configure(std::string name, bool standard, std::string profiles) -> void{
(JavaTemps(), javaHere(this->settings)->put(name, JavaTemps().keep(JavaNew<Profiles>(standard, profiles).get())));
    
}


    auto GDSceneSave::completed(bool save, bool success, int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return save
                        ?
                                this->saveFrame == frame && this->saved == success
                                :

                            this->loadFrame == frame && this->loaded == success;;
}


    auto GDSceneSave::elapsed(bool save, int64_t now) -> double{

    int64_t then = (JavaTemps(), save
                        ?
                                javaRaw(this->lastSave)
                                :

                            javaRaw(this->lastLoad));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return then < 0
                        ?
                                 -1
                                :

                            (now -then) *0.001;;
}


    auto GDSceneSave::allowed(std::string variable, std::string profile) -> bool{

                        if((JavaTemps(), javaHere(this->settings)->containsKey(variable)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->settings)->get(variable)))->allows(profile));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(profile) || JavaObjects::equals(javaRaw(GDSceneSave::DEFAULT), profile));
}


                //@Throws(Exception.constructor)
            
    auto GDSceneSave::variables(GDInstructionVariables* vars, Object* scope, ArrayList<std::string>* names, std::string profile, JSONObject* data, bool save) -> void{

                        for (std::string name : javaRange([&] { return javaIterable(names); }))
                            {

                        if((JavaTemps(), !this->allowed(name, profile)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(save)
                        
                                    {
                                    
    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(vars)->get(scope, name)))));;
    

                        if(
                                    (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                 || 
                                    (dynamic_cast<const JavaStringObject*>(javaRaw(value)) != nullptr)
                                 || 
                                    (dynamic_cast<const JavaBox<bool>*>(javaRaw(value)) != nullptr))
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(data)->put(name, javaRaw(value)));
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(data)->has(name)))
                        
                                    {
                                    (JavaTemps(), javaHere(vars)->set(scope, name, JavaTemps().keep(javaHere(data)->get(name))));
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    auto GDSceneSave::capture(GDExtensionObjectList* factory) -> JSONArray*{

    JavaFin<JSONArray*> records = (JavaTemps(), javaFresh(JavaNew<JSONArray>().get()));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(JavaTemps().keep(javaHere(factory)->instances))->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(factory)->instances))->get(i)))));;
    

                        if((JavaTemps(), layer->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(layer->gdObject));;
    

    JavaFin<JSONObject*> row = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    
(JavaTemps(), row->put("x", JavaTemps().keep(anyType->X())));
    
(JavaTemps(), row->put("y", JavaTemps().keep(anyType->Y())));
    
(JavaTemps(), row->put("angle", JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(anyType->Angle())))));
    
(JavaTemps(), row->put("animation", JavaTemps().keep(anyType->animation)));
    
(JavaTemps(), row->put("z", JavaTemps().keep(anyType->zOrder)));
    
(JavaTemps(), row->put("layer", JavaTemps().keep(anyType->gdLayerName)));
    
(JavaTemps(), row->put("visible", JavaTemps().keep(layer->isVisible())));
    
(JavaTemps(), javaHere(records)->put(javaRaw(row)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(records);
}


                //@Throws(Exception.constructor)
            
    auto GDSceneSave::restore(GDInstructionState* state, GDExtensionObjectList* factory, JSONArray* records) -> void{



        
                        for (
    int32_t i = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(factory)->instances))->size() -1);(JavaTemps(), i >= javaHere(records)->length()); i--)
        {
(JavaTemps(), javaHere(JavaTemps().keep((javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(factory)->instances))->get(i))))))->setDestroyed(true));
    
}




        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(records)->length()); i++)
        {

    JavaFin<JSONObject*> row = (JavaTemps(), javaFresh(javaHere(records)->getJSONObject(i)));;
    

    int32_t x = (JavaTemps(), row->getInt("x"));;
    

    int32_t y = (JavaTemps(), row->getInt("y"));;
    

    std::string layerName = (JavaTemps(), row->getString("layer"));;
    

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(i < javaHere(JavaTemps().keep(javaHere(factory)->instances))->size()
                        ?
                                javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(factory)->instances))->get(i)))
                                :

                            javaHere(factory)->create(state, x, y, layerName)));;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(layer->gdObject));;
    
(JavaTemps(), anyType->gdLayerName= layerName);
    
(JavaTemps(), anyType->zOrder= javaFresh(row->getInt("z")));
    
(JavaTemps(), layer->setPosition(x, y, JavaTemps().keep(anyType->zOrder)));
    
(JavaTemps(), layer->updateGDObject(int32_t(0)));
    

                        if((JavaTemps(), anyType->setAnimationByIndex(JavaTemps().keep(row->getInt("animation")))))
                        
                                    {
                                    (JavaTemps(), layer->resetAnimation());
    

                                    }
                                
(JavaTemps(), anyType->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(row->getInt("angle")))), javaRaw(layer)));
    

                        if((JavaTemps(), javaHere(state)->hasPhysics()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->physics()))->restorePlacement(javaRaw(layer)));
    

                                    }
                                
(JavaTemps(), layer->setVisible(JavaTemps().keep(row->getBoolean("visible"))));
    
}

}


    auto GDSceneSave::run(GDInstructionState* state, GDSceneGlobals* scene, GDGlobals* globals, Definition* definition, std::string slot, std::string profile, bool save, AbeClientInformationInterface* client) -> bool{

    std::string name = (JavaTemps(), JavaString::valueOf("GDState_") +JavaString::valueOf(JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::replace(slot, '/', '_')), '\\', '_'))));;
    

        try {
            
    JavaVar<JSONObject*> data;;
    

                        if(save)
                        
                                    {
                                    (JavaTemps(), data= javaFresh(JavaNew<JSONObject>().get()));
    
(JavaTemps(), javaHere(data)->put("globals", JavaTemps().keep(JavaNew<JSONObject>().get())));
    
(JavaTemps(), javaHere(data)->put("scene", JavaTemps().keep(JavaNew<JSONObject>().get())));
    
(JavaTemps(), javaHere(data)->put("sprites", JavaTemps().keep(JavaNew<JSONObject>().get())));
    

                                    }
                                
                        else {
                            (JavaTemps(), data= javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(state)->load(name, client, false)))->getJSONObject("snapshot")))->getJSONObject("value")));
    

                        }
                            
(JavaTemps(), this->variables(JavaTemps().keep(javaHere(state)->variables), globals, JavaTemps().keep(javaHere(definition)->globals), profile, JavaTemps().keep(javaHere(data)->getJSONObject("globals")), save));
    
(JavaTemps(), this->variables(JavaTemps().keep(javaHere(state)->variables), scene, JavaTemps().keep(javaHere(definition)->locals), profile, JavaTemps().keep(javaHere(data)->getJSONObject("scene")), save));
    

    JavaFin<JSONObject*> sprites = (JavaTemps(), javaFresh(javaHere(data)->getJSONObject("sprites")));;
    

                        for (std::string type : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(definition)->types))->keySet())); }))
                            {

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(definition)->profiles))->get(type)))->allows(profile)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDExtensionObjectList*> factory = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(definition)->types))->get(type)));;
    

                        if(save)
                        
                                    {
                                    (JavaTemps(), sprites->put(type, JavaTemps().keep(GDSceneSave::capture(javaRaw(factory)))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), sprites->has(type)))
                        
                                    {
                                    (JavaTemps(), GDSceneSave::restore(state, javaRaw(factory), JavaTemps().keep(sprites->getJSONArray(type))));
    

                                    }
                                
}


                        if(save)
                        
                                    {
                                    (JavaTemps(), javaHere(state)->storeValue(name, JavaTemps().keep(JavaNew<JSONObject>().get()), "snapshot", javaRaw(data), client));
    
(JavaTemps(), this->lastSave= javaFresh(javaHere(state)->sceneTime()));
    
this->saved= true;
    

                                    }
                                
                        else {
                            (JavaTemps(), this->lastLoad= javaFresh(javaHere(state)->sceneTime()));
    
this->loaded= true;
    

                        }
                            

                //: 
} catch(Exception& failure_javaThrown)
            { const auto failure_javaHeld = javaCaught(failure_javaThrown); Exception& failure = *failure_javaHeld.get(); (void) failure;

                        if(save)
                        
                                    {
                                    this->saved= false;
    

                                    }
                                
                        else {
                            this->loaded= false;
    

                        }
                            
}


                        if(save)
                        
                                    {
                                    (JavaTemps(), this->saveFrame= javaFresh(javaHere(state)->frameIndex()));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->loadFrame= javaFresh(javaHere(state)->frameIndex()));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(save
                        ?
                                javaRaw(this->saved)
                                :

                            javaRaw(this->loaded));;
}


    auto GDSceneSave::javaFields() -> void{
(JavaTemps(), this->settings= javaFresh(JavaNew<HashMap<std::string, Profiles*>>().get()));
    
this->saveFrame=  -1;
    
this->loadFrame=  -1;
    
this->lastSave=  -1;
    
this->lastLoad=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_CPP
