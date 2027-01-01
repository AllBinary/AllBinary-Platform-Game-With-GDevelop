
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { LinkedHashMap } from '../../../../java/util/LinkedHashMap.js';
//not GWT import const LinkedHashMap

import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Panel } from './Panel.js';
//sameFolderImports - not GWT import - same folder const Panel
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Item } from './Item.js';
//sameFolderImports - not GWT import - same folder const Item
//import { Task } from './Task.js';
//sameFolderImports - not GWT import - same folder const Task
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// Shared state of the objective, inventory and pause panels in a scene. 
export class GDQuestUI
            extends Object
         {
        

//inner= member=true isStatic=static
static Task = class Task
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly title: string;

    readonly target: number;

    readonly reward: number;

    progress: number= 0;

    claimed: boolean= false;

 constructor (title: string, target: number, reward: number){

            super();
        this.title= title;
    
this.target= Math.max(1, target);
    
this.reward= reward;
    
}


}
//inner= member=true isStatic=static
static Item = class Item
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly name: string;

    readonly consumable: boolean;

    count: number= 0;

    equipped: boolean= false;

 constructor (name: string, consumable: boolean){

            super();
        this.name= name;
    
this.consumable= consumable;
    
}


}
//inner= member=true isStatic=static
static Panel = class Panel
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*/
    public static readonly EMPTY = new Panel(new GDQuestUI(), "", "", "", 0, 0);
/**/


    private readonly ui: GDQuestUI;

    private readonly type: string;

    private readonly title: string;

    private readonly inventory: string;

    private readonly width: number;

    private readonly height: number;

    private readonly tasks: LinkedHashMap<string, Task> = new LinkedHashMap();

    private opened: boolean= false;

    private interactive: boolean = true;

    private closed: number =  -1;

    private used: number =  -1;

    private claimed: number =  -1;

    private sampled: number =  -1;

    private banner: string = "";

    private until: number= 0;

    private previousScale: number = 1;

    private markerX: number= 0;

    private markerY: number= 0;

    private pointing: boolean= false;

 constructor (ui: GDQuestUI, type: string, title: string, inventory: string, width: number, height: number){

            super();
        this.ui= ui;
    
this.type= type;
    
this.title= title;
    
this.inventory= inventory;
    
this.width= width;
    
this.height= height;
    
}


    show(state: GDInstructionState, open: boolean){

                        if(this.opened == open)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(("PauseDialog" === this.type))
                        
                                    {
                                    
                        if(open)
                        
                                    {
                                    this.previousScale= state.timeScale;
    

                                    }
                                
state.timeScale= (open ? 0 : this.previousScale);
    

                                    }
                                
this.opened= open;
    

                        if(!open)
                        
                                    {
                                    this.closed= state.frameIndex();
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    input(data: GDInstruction, layer: GDGameLayer){

    let state: GDInstructionState = data.state;;
    

    let frame: number = state.frameIndex()!;;
    

                        if(frame == this.sampled)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.sampled= frame;
    

                        if(this.opened && state.justPressed("Escape") &&  !("PauseDialog" === this.type))
                        
                                    {
                                    this.show(state, false);
    

                                    }
                                

                        if(!this.opened &&  !("InventoryBar" === this.type))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(("MissionsDialog" === this.type))
                        
                                    {
                                    
    let row: number = 0;;
    

                        for (const task of this.tasks.values())
        {

                        if(!task.claimed && task.progress >= task.target && state.titleHit(layer, [this.width,this.height,12,(54 +row *44 | 0),(this.width -24 | 0),40]) == 0)
                        
                                    {
                                    this.claimed= frame;
    
task.claimed= true;
    
data.variables.set(layer.gdObject, "ClaimedAmount", task.reward);
    

                                    }
                                
row= row +1 | 0;
    
}


                                    }
                                
                             else 
                        if(("PauseDialog" === this.type))
                        
                                    {
                                    
                        if(state.titleHit(layer, [this.width,this.height,0,50,this.width,(this.height -50 | 0)]) == 0)
                        
                                    {
                                    this.show(state, false);
    

                                    }
                                

                                    }
                                
                             else 
                        if(this.interactive)
                        
                                    {
                                    
    let slot: number = 0;;
    

                        for (const key of this.ui.items.keySet())
        {

    let item = this.ui.items.get(key)!;;
    

                        if(item.count < 1)
                        
                                    {
                                    

                        continue

                                    }
                                

    let bar: boolean = ("InventoryBar" === this.type)!;;
    

    let x: number = (bar ? (slot *84 | 0) : 12);;
    

    let y: number = (bar ? 8 : (54 +slot *44 | 0));;
    

    let w: number = (bar ? 80 : (this.width -24 | 0));;
    

                        if(item.consumable && (state.justPressed("Num" +(slot +1 | 0)) || state.titleHit(layer, [this.width,this.height,x,y,w,(bar ? 88 : 40)]) == 0))
                        
                                    {
                                    this.ui.quantity(data, this.inventory, key, (item.count -1 | 0));
    
this.used= frame;
    
break;

                    

                                    }
                                
slot= slot +1 | 0;
    
}


                                    }
                                
}


                //@Throws(Exception.constructor)
            
    process(data: GDInstruction, layer: GDGameLayer, op: string): boolean{

    let state: GDInstructionState = data.state;;
    
this.input(data, layer);
    



        switch (op) {
            case "IsOpen": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.opened;
    
}
case "WasClosed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.closed == state.frameIndex();
    
}
case "WasItemUsed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.used == state.frameIndex();
    
}
case "WasRewardClaimed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.claimed == state.frameIndex();
    
}
case "Toggle": {this.show(state, !this.opened);
    
break;

                    
}
case "Open": {this.show(state, true);
    
break;

                    
}
case "Close": {this.show(state, false);
    
break;

                    
}
case "SetInteractive": {this.interactive= jr$seqi("yes", data.p(1));
    
break;

                    
}
case "StartMission": {this.banner= data.text(data.p(1)) +"  -  " +data.text(data.p(2));
    
this.until= jr$ladd(Date.now(), 4000);
    
break;

                    
}
case "CompleteMission": {this.banner= "Mission complete!";
    
this.until= jr$ladd(Date.now(), 4000);
    
break;

                    
}
case "AddMission":  case "AddObjective": {
    let mission: boolean = (op === "AddMission")!;;
    
this.tasks.put(data.text(data.p(1)), new GDQuestUI.Task(data.text(data.p(2)), jr$d2i(data.n((mission ? 4 : 3))), (mission ? jr$d2i(data.n(5)) : 0)));
    
break;

                    
}
case "AddObjectiveProgress":  case "CompleteObjective":  case "SetMissionProgress":  case "AddMissionProgress": {
    let task = this.tasks.get(data.text(data.p(1)))!;;
    

                        if(task == 
                                    null
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        if((op === "CompleteObjective"))
                        
                                    {
                                    task.progress= task.target;
    

                                    }
                                
                             else 
                        if((op === "SetMissionProgress"))
                        
                                    {
                                    task.progress= jr$d2i(data.n(2));
    

                                    }
                                
                        else {
                            task.progress= task.progress +jr$d2i(data.n(2)) | 0;
    

                        }
                            
break;

                    
}
case "PointToObject": {
    let targets: ArrayList<GDGameLayer> = new ArrayList();;
    
data.collect(data.p(2), targets);
    
this.pointing= !targets.isEmpty();
    

                        if(this.pointing)
                        
                                    {
                                    this.markerX= targets.get(0)!.gdObject!.CenterX();
    
this.markerY= targets.get(0)!.gdObject!.Y() -16 | 0;
    

                                    }
                                
break;

                    
}
case "ClearTarget": {this.pointing= false;
    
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


    public paint(graphics: Graphics, x: number, y: number){

                        if(this.type.endsWith("Dialog") &&  !this.opened)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let oldFont: Font = graphics.getFont()!;;
    

    let oldColor: number = graphics.getColor()!;;
    

 try { graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16));
    

                        if((this.type === "ObjectiveMarker"))
                        
                                    {
                                    
                        if(this.pointing)
                        
                                    {
                                    GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if((this.type === "MissionBanner"))
                        
                                    {
                                    
                        if(Date.now() < this.until)
                        
                                    {
                                    GDSettingsDialog.box(graphics, x, y, this.width, 46, 0x263e5b);
    
GDSettingsDialog.center(graphics, this.banner, (x +(this.width /2 | 0) | 0), (y +23 | 0));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
GDSettingsDialog.box(graphics, x, y, this.width, this.height, 0x162840);
    
GDSettingsDialog.center(graphics, this.title, (x +(this.width /2 | 0) | 0), (y +18 | 0));
    

                        if((this.type === "PauseDialog"))
                        
                                    {
                                    GDSettingsDialog.center(graphics, "Resume", (x +(this.width /2 | 0) | 0), (y +(this.height /2 | 0) | 0));
    

                                    }
                                
                             else 
                        if(this.type.startsWith("Inventory"))
                        
                                    {
                                    
    let slot: number = 0;;
    

                        for (const item of this.ui.items.values())
        {

                        if(item.count < 1)
                        
                                    {
                                    

                        continue

                                    }
                                

    let bar: boolean = (this.type === "InventoryBar")!;;
    

    let left: number = (bar ? (x +slot *84 +2 | 0) : (x +12 | 0));;
    

    let top: number = (bar ? (y +10 | 0) : (y +54 +slot *44 | 0));;
    

    let w: number = (bar ? 80 : (this.width -24 | 0));;
    
GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? 0x236e72 : 0x34516c));
    
GDSettingsDialog.center(graphics, item.name, (left +(w /2 | 0) | 0), (top +((bar ? 26 : 20)) | 0));
    

                        if(bar)
                        
                                    {
                                    GDSettingsDialog.center(graphics, "x" +item.count, (left +(w /2 | 0) | 0), (top +60 | 0));
    

                                    }
                                
slot= slot +1 | 0;
    
}


                                    }
                                
                        else {
                            
    let row: number = 0;;
    

                        for (const task of this.tasks.values())
        {

    let progress: string = Math.min(task.progress, task.target) +" / " +task.target;;
    

    let done: boolean = task.progress >= task.target;;
    

    let claim: boolean = !task.claimed && done && task.reward > 0;;
    
GDSettingsDialog.text(graphics, task.title +"   " +((claim ? "Claim " +task.reward : progress)), (x +15 | 0), (y +((this.opened ? (74 +44 *row | 0) : (45 +25 *row | 0))) | 0), (done ? 0x8ce6aa : 0xe4edf4));
    
row= row +1 | 0;
    
}


                        }
                            
 }
 finally { graphics.setFont(oldFont);
    
graphics.setColor(oldColor);
    
 }
}


}
    private readonly items: LinkedHashMap<string, Item> = new LinkedHashMap();

    enabled: boolean= false;

    public panel(type: string, title: string, inventory: string, w: number, h: number): Panel{
this.enabled= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDQuestUI.Panel(this, type, title, inventory, w, h);
    
}


    reset(){
this.items.clear();
    
this.enabled= false;
    
}


                //@Throws(Exception.constructor)
            
    quantity(data: GDInstruction, inventory: string, id: string, count: number){

                        if(!this.items.containsKey(id))
                        
                                    {
                                    this.items.put(id, new GDQuestUI.Item(id, false));
    

                                    }
                                

    let total: number = Math.max(0, count)!;;
    
this.items.get(id)!.count= total;
    
data.variables.set(data.scene, "Inventories." +inventory +"." +id +".Count", total);
    
}


                //@Throws(Exception.constructor)
            
    process(data: GDInstruction, instruction: string): boolean{

                        if(("InventoryUI::DefineItem" === instruction))
                        
                                    {
                                    this.items.put(data.text(data.p(1)), new GDQuestUI.Item(data.text(data.p(2)), ("Consumable" === data.text(data.p(5)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

                        if(("Inventories::SetItemCount" === instruction))
                        
                                    {
                                    this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), jr$d2i(data.n(2)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

                        if(("InventoryUI::AddItems" === instruction) || ("Inventories::RemoveItem" === instruction))
                        
                                    {
                                    
    let id: string = data.text(data.p(2))!;;
    

    let current: number = (this.items.containsKey(id) ? this.items.get(id)!.count : 0);;
    
this.quantity(data, data.text(data.p(1)), id, (current +((instruction.endsWith("RemoveItem") ?  -1 : jr$d2i(data.n(3)))) | 0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

                        if(("Inventories::SetIsItemEquipped" === instruction))
                        
                                    {
                                    
    let item = this.items.get(data.text(data.p(2)))!;;
    

                        if(item == 
                                    null
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
item.equipped= jr$seqi("yes", data.p(3));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
data.collect(data.p(0), data.selection);
    

    let accepted: boolean = false;;
    

    let operation: string = instruction.substring((instruction.lastIndexOf("::") +2 | 0))!;;
    

                        for (const layer of data.selection)
        {

                        if(layer.questPanel != GDQuestUI.Panel.EMPTY)
                        
                                    {
                                    accepted= !!(accepted | layer.questPanel!.process(data, layer, operation));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return accepted;
    
}


}

