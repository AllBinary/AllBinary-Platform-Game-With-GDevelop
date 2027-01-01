
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDQuestUI.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/LinkedHashMap.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Panel.h"
//#include "org/allbinary/game/canvas/Task.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
//#include "org/allbinary/game/canvas/Item.h"
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#elif __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#endif
// Shared state of the objective, inventory and pause panels in a scene. 

GDQuestUI::GDQuestUI() : GDQuestUI(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDQuestUI::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDQuestUI::GDQuestUI(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDQuestUI::Task::Task(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDQuestUI::Task::Task(std::string title, int32_t target, int32_t reward) : Task(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(title, target, reward));
        }
        
auto GDQuestUI::Task::javaConstruct(std::string title, int32_t target, int32_t reward) -> void
            {
this->title= title;
    
(JavaTemps(), this->target= javaFresh(Math::max(1, target)));
    
this->reward= reward;
    
}


GDQuestUI::Item::Item(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDQuestUI::Item::Item(std::string name, bool consumable) : Item(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(name, consumable));
        }
        
auto GDQuestUI::Item::javaConstruct(std::string name, bool consumable) -> void
            {
this->name= name;
    
this->consumable= consumable;
    
}


GDQuestUI::Panel::Panel(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDQuestUI::Panel::EMPTY_owner() -> JavaVar<Panel*>& { static JavaOnce<JavaVar<Panel*>> value; return value.get([](JavaVar<Panel*>& made) { made = (JavaTemps(), javaFresh(JavaNew<Panel>(JavaTemps().keep(JavaNew<GDQuestUI>().get()),javaOrdered( ""),javaOrdered( ""),javaOrdered( ""),javaOrdered( int32_t(0)), int32_t(0)).get())); }); }
/*final*/decltype(GDQuestUI::Panel::EMPTY) GDQuestUI::Panel::EMPTY = std::move(GDQuestUI::Panel::EMPTY_owner());

GDQuestUI::Panel::Panel(GDQuestUI* ui, std::string type, std::string title, std::string inventory, int32_t width, int32_t height) : Panel(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(ui, type, title, inventory, width, height));
        }
        
auto GDQuestUI::Panel::javaConstruct(GDQuestUI* ui, std::string type, std::string title, std::string inventory, int32_t width, int32_t height) -> void
            {
        (JavaTemps(), this->javaFields());
this->ui= ui;
    
this->type= type;
    
this->title= title;
    
this->inventory= inventory;
    
this->width= width;
    
this->height= height;
    
}


    auto GDQuestUI::Panel::show(GDInstructionState* state, bool open) -> void{

                        if(this->opened == open)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PauseDialog", javaRaw(this->type))))
                        
                                    {
                                    
                        if(open)
                        
                                    {
                                    (JavaTemps(), this->previousScale= javaFresh(javaHere(state)->timeScale));
    

                                    }
                                
(JavaTemps(), javaHere(state)->timeScale= javaFresh(open
                        ?
                                0
                                :

                            javaRaw(this->previousScale)));
    

                                    }
                                
this->opened= open;
    

                        if(!open)
                        
                                    {
                                    (JavaTemps(), this->closed= javaFresh(javaHere(state)->frameIndex()));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDQuestUI::Panel::input(GDInstruction* data, GDGameLayer* layer) -> void{

    JavaFin<GDInstructionState*> state = (JavaTemps(), javaFresh(javaHere(data)->state));;
    

    int64_t frame = (JavaTemps(), javaHere(state)->frameIndex());;
    

                        if(frame == this->sampled)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->sampled= frame;
    

                        if((JavaTemps(), this->opened && javaHere(state)->justPressed("Escape") && !JavaObjects::equals("PauseDialog", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), this->show(javaRaw(state), false));
    

                                    }
                                

                        if((JavaTemps(), !this->opened && !JavaObjects::equals("InventoryBar", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MissionsDialog", javaRaw(this->type))))
                        
                                    {
                                    
    int32_t row = 0;;
    

                        for (JavaFin<Task*> task : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->tasks)->values())); }))
                            {

                        if((JavaTemps(), !task->claimed && task->progress >= task->target && javaHere(state)->titleHit(javaRaw(layer), JavaTemps().keep((JavaArray<int32_t>{javaRaw(this->width),javaRaw(this->height),12,54 +row *44,this->width -24,40}))) == 0))
                        
                                    {
                                    this->claimed= frame;
    
(JavaTemps(), task->claimed= true);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(data)->variables))->set(JavaTemps().keep(javaHere(layer)->gdObject), "ClaimedAmount", JavaTemps().keep(task->reward)));
    

                                    }
                                
row++;
    
}


                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("PauseDialog", javaRaw(this->type))))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(state)->titleHit(javaRaw(layer), JavaTemps().keep((JavaArray<int32_t>{javaRaw(this->width),javaRaw(this->height),0,50,javaRaw(this->width),this->height -50}))) == 0))
                        
                                    {
                                    (JavaTemps(), this->show(javaRaw(state), false));
    

                                    }
                                

                                    }
                                
                             else 
                        if(this->interactive)
                        
                                    {
                                    
    int32_t slot = 0;;
    

                        for (std::string key : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->ui)->items))->keySet())); }))
                            {

    JavaFin<Item*> item = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->ui)->items))->get(key)));;
    

                        if((JavaTemps(), item->count < 1))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool bar = (JavaTemps(), JavaObjects::equals("InventoryBar", javaRaw(this->type)));;
    

    int32_t x = bar
                        ?
                                slot *84
                                :

                            12;;
    

    int32_t y = bar
                        ?
                                8
                                :

                            54 +slot *44;;
    

    int32_t w = bar
                        ?
                                80
                                :

                            this->width -24;;
    

                        if((JavaTemps(), item->consumable && (javaHere(state)->justPressed(JavaTemps().keep(JavaString::valueOf("Num") +JavaString::valueOf((slot +1)))) || javaHere(state)->titleHit(javaRaw(layer), JavaTemps().keep((JavaArray<int32_t>{javaRaw(this->width),javaRaw(this->height),x,y,w,(bar
                        ?
                                88
                                :

                            40)}))) == 0)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->ui)->quantity(data, javaRaw(this->inventory), key, JavaTemps().keep(item->count -1)));
    
this->used= frame;
    
break;

                    

                                    }
                                
slot++;
    
}


                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDQuestUI::Panel::process(GDInstruction* data, GDGameLayer* layer, std::string op) -> bool{

    JavaFin<GDInstructionState*> state = (JavaTemps(), javaFresh(javaHere(data)->state));;
    
(JavaTemps(), this->input(data, javaRaw(layer)));
    



        switch ((JavaTemps(), JavaString::switchIndex(op, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"IsOpen", "WasClosed", "WasItemUsed", "WasRewardClaimed", "Toggle", "Open", "Close", "SetInteractive", "StartMission", "CompleteMission", "AddMission", "AddObjective", "AddObjectiveProgress", "CompleteObjective", "SetMissionProgress", "AddMissionProgress", "PointToObject", "ClearTarget"}; return labels; }))) {
            case 0 /* IsOpen */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->opened;
}
case 1 /* WasClosed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->closed)); return javaOrdered1 == javaHere(state)->frameIndex(); }());
}
case 2 /* WasItemUsed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->used)); return javaOrdered1 == javaHere(state)->frameIndex(); }());
}
case 3 /* WasRewardClaimed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->claimed)); return javaOrdered1 == javaHere(state)->frameIndex(); }());
}
case 4 /* Toggle */: {(JavaTemps(), this->show(javaRaw(state), !this->opened));
    
break;

                    
}
case 5 /* Open */: {(JavaTemps(), this->show(javaRaw(state), true));
    
break;

                    
}
case 6 /* Close */: {(JavaTemps(), this->show(javaRaw(state), false));
    
break;

                    
}
case 7 /* SetInteractive */: {(JavaTemps(), this->interactive= javaFresh(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(javaHere(data)->p(1)))));
    
break;

                    
}
case 8 /* StartMission */: {(JavaTemps(), this->banner= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(1))))) +JavaString::valueOf("  -  "))); return JavaString::valueOf(std::move(javaOrdered1)) +JavaString::valueOf(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(2))))); }()));
    
(JavaTemps(), this->until= javaFresh(System.currentTimeMillis() +4000));
    
break;

                    
}
case 9 /* CompleteMission */: {this->banner= "Mission complete!";
    
(JavaTemps(), this->until= javaFresh(System.currentTimeMillis() +4000));
    
break;

                    
}
case 10 /* AddMission */:  case 11 /* AddObjective */: {
    bool mission = (JavaTemps(), JavaObjects::equals(op, "AddMission"));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(1))))); return javaHere(this->tasks)->put(std::move(javaOrdered1), JavaTemps().keep(JavaNew<Task>{JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(2)))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(mission
                        ?
                                4
                                :

                            3)))), JavaTemps().keep(mission
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(5)))
                                :

                            0)}.get())); }());
    
break;

                    
}
case 12 /* AddObjectiveProgress */:  case 13 /* CompleteObjective */:  case 14 /* SetMissionProgress */:  case 15 /* AddMissionProgress */: {
    JavaFin<Task*> task = (JavaTemps(), javaFresh(javaHere(this->tasks)->get(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(1)))))));;
    

                        if(task == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(op, "CompleteObjective")))
                        
                                    {
                                    (JavaTemps(), task->progress= javaFresh(task->target));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(op, "SetMissionProgress")))
                        
                                    {
                                    (JavaTemps(), task->progress= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(2)))));
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = task->progress; auto&& javaValue = javaOrdered(JavaTemps().keep(javaAdded(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(2))))))); (JavaTemps(), task->progress = javaBefore); return task->progress += javaValue; }());
    

                        }
                            
break;

                    
}
case 16 /* PointToObject */: {
    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(2)), javaRaw(targets)));
    
(JavaTemps(), this->pointing= javaFresh(!JavaString::isEmpty(javaRaw(targets))));;
    

                        if(this->pointing)
                        
                                    {
                                    (JavaTemps(), this->markerX= javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(targets->get(int32_t(0))))->gdObject))->CenterX()));
    
(JavaTemps(), this->markerY= javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(targets->get(int32_t(0))))->gdObject))->Y() -16));
    

                                    }
                                
break;

                    
}
case 17 /* ClearTarget */: {this->pointing= false;
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDQuestUI::Panel::paint(Graphics* graphics, int32_t x, int32_t y) -> void{

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "Dialog") && !this->opened))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Font*> oldFont = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

    int32_t oldColor = (JavaTemps(), javaHere(graphics)->getColor());;
    

        {
        
        auto finallyFunction_N71773 = [&]() {
            (JavaTemps(), javaHere(graphics)->setFont(javaRaw(oldFont)));
    
(JavaTemps(), javaHere(graphics)->setColor(oldColor));
    

        };
        
        struct FinallyGuard_N71773 { decltype(finallyFunction_N71773)& function; bool active; ~FinallyGuard_N71773() noexcept(false) { if (active) function(); } } finallyGuard_N71773{finallyFunction_N71773, true};
        try {
        
        {
            (JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 16))));
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "ObjectiveMarker")))
                        
                                    {
                                    
                        if(this->pointing)
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::center(graphics, "V", javaRaw(this->markerX), javaRaw(this->markerY)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "MissionBanner")))
                        
                                    {
                                    
                        if((JavaTemps(), System.currentTimeMillis() < this->until))
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::box(graphics, x, y, javaRaw(this->width), 46, 0x263e5b));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->banner), x +this->width /2, y +23));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), GDSettingsDialog::box(graphics, x, y, javaRaw(this->width), javaRaw(this->height), 0x162840));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->title), x +this->width /2, y +18));
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "PauseDialog")))
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::center(graphics, "Resume", x +this->width /2, y +this->height /2));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "Inventory")))
                        
                                    {
                                    
    int32_t slot = 0;;
    

                        for (JavaFin<Item*> item : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->ui)->items))->values())); }))
                            {

                        if((JavaTemps(), item->count < 1))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool bar = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "InventoryBar"));;
    

    int32_t left = bar
                        ?
                                x +slot *84 +2
                                :

                            x +12;;
    

    int32_t top = bar
                        ?
                                y +10
                                :

                            y +54 +slot *44;;
    

    int32_t w = bar
                        ?
                                80
                                :

                            this->width -24;;
    
(JavaTemps(), GDSettingsDialog::box(graphics, left, top, w, bar
                        ?
                                86
                                :

                            40, JavaTemps().keep(item->equipped
                        ?
                                0x236e72
                                :

                            0x34516c)));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(item->name), left +w /2, top +(bar
                        ?
                                26
                                :

                            20)));
    

                        if(bar)
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(JavaString::valueOf("x") +JavaString::valueOf(JavaTemps().keep(item->count))), left +w /2, top +60));
    

                                    }
                                
slot++;
    
}


                                    }
                                
                        else {
                            
    int32_t row = 0;;
    

                        for (JavaFin<Task*> task : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->tasks)->values())); }))
                            {

    std::string progress = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(Math::min(JavaTemps().keep(task->progress), JavaTemps().keep(task->target)))) +JavaString::valueOf(" / "))) +JavaString::valueOf(JavaTemps().keep(task->target)));;
    

    bool done = (JavaTemps(), task->progress >= task->target);;
    

    bool claim = (JavaTemps(), !task->claimed && done && task->reward > 0);;
    
(JavaTemps(), GDSettingsDialog::text(graphics, JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(task->title)) +JavaString::valueOf("   "))) +JavaString::valueOf(JavaTemps().keep((claim
                        ?
                                JavaString::valueOf("Claim ") +JavaString::valueOf(JavaTemps().keep(task->reward))
                                :

                            progress)))), x +15, y +(this->opened
                        ?
                                74 +44 *row
                                :

                            45 +25 *row), done
                        ?
                                0x8ce6aa
                                :

                            0xe4edf4));
    
row++;
    
}


                        }
                            

        }

        } catch (...) {
            finallyGuard_N71773.active = false;
            (JavaTemps(), finallyFunction_N71773());
            throw;
        }
        }

}


    auto GDQuestUI::Panel::javaFields() -> void{
(JavaTemps(), this->tasks= javaFresh(JavaNew<LinkedHashMap<std::string, Task*>>().get()));
    
this->interactive= true;
    
this->closed=  -1;
    
this->used=  -1;
    
this->claimed=  -1;
    
this->sampled=  -1;
    
this->banner= "";
    
this->previousScale= 1;
    
}


    auto GDQuestUI::panel(std::string type, std::string title, std::string inventory, int32_t w, int32_t h) -> Panel*{
this->enabled= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<Panel>(this, type, title, inventory, w, h).get());
}


    auto GDQuestUI::reset() -> void{
(JavaTemps(), javaHere(this->items)->clear());
    
this->enabled= false;
    
}


                //@Throws(Exception.constructor)
            
    auto GDQuestUI::quantity(GDInstruction* data, std::string inventory, std::string id, int32_t count) -> void{

                        if((JavaTemps(), !javaHere(this->items)->containsKey(id)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->items)->put(id, JavaTemps().keep(JavaNew<Item>(id, false).get())));
    

                                    }
                                

    int32_t total = (JavaTemps(), Math::max(int32_t(0), count));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->items)->get(id)))->count= total);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(data)->variables))->set(JavaTemps().keep(javaHere(data)->scene), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("Inventories.") +JavaString::valueOf(inventory))) +JavaString::valueOf("."))) +JavaString::valueOf(id))) +JavaString::valueOf(".Count")), total));
    
}


                //@Throws(Exception.constructor)
            
    auto GDQuestUI::process(GDInstruction* data, std::string instruction) -> bool{

                        if((JavaTemps(), JavaObjects::equals("InventoryUI::DefineItem", instruction)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(1))))); return javaHere(this->items)->put(std::move(javaOrdered1), JavaTemps().keep(JavaNew<Item>{JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(2)))), JavaTemps().keep(JavaObjects::equals("Consumable", JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(5))))))}.get())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Inventories::SetItemCount", instruction)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(3))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(4))))); return this->quantity(data, std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(2))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("InventoryUI::AddItems", instruction) || JavaObjects::equals("Inventories::RemoveItem", instruction)))
                        
                                    {
                                    
    std::string id = (JavaTemps(), javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(2))));;
    

    int32_t current = (JavaTemps(), javaHere(this->items)->containsKey(id)
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->items)->get(id)))->count)
                                :

                            0);;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(1))))); return this->quantity(data, std::move(javaOrdered1), id, JavaTemps().keep(current +(JavaString::endsWith(instruction, "RemoveItem")
                        ?
                                 -1
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(3)))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Inventories::SetIsItemEquipped", instruction)))
                        
                                    {
                                    
    JavaFin<Item*> item = (JavaTemps(), javaFresh(javaHere(this->items)->get(JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(2)))))));;
    

                        if(item == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), item->equipped= javaFresh(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(javaHere(data)->p(3)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->p(int32_t(0)))); return javaHere(data)->collect(std::move(javaOrdered1), JavaTemps().keep(javaHere(data)->selection)); }());
    

    bool accepted = false;;
    

    std::string operation = (JavaTemps(), JavaString::substring(instruction, JavaTemps().keep(JavaString::lastIndexOf(instruction, "::") +2)));;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(data)->selection)); }))
                            {

                        if((JavaTemps(), javaHere(layer)->questPanel != Panel::EMPTY))
                        
                                    {
                                    (JavaTemps(), accepted |= javaHere(JavaTemps().keep(javaHere(layer)->questPanel))->process(data, javaRaw(layer), operation));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return accepted;
}


    auto GDQuestUI::javaFields() -> void{
(JavaTemps(), this->items= javaFresh(JavaNew<LinkedHashMap<std::string, Item*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_CPP
