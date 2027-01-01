
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDWorldImage } from '../../../../org/allbinary/game/layer/GDWorldImage.js';
//not GWT import const GDWorldImage

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Card } from './Card.js';
//sameFolderImports - not GWT import - same folder const Card
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$ldiv(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lrem(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? a % b + 0 : jr$long(jr$big(a) % jr$big(b)); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
export class GDCharacterSelector
            extends Object
         {
        

//inner= member=true isStatic=static
static Card = class Card
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly id: string;

    readonly name: string;

    readonly description: string;

    readonly animation: string;

    readonly stats: number[] = new Array(3).fill(0);

    images: GDWorldImage[] = [];

    locked: boolean= false;

    price: number= 0;

 constructor (id: string, name: string, description: string, animation: string){

            super();
        this.id= id;
    
this.name= name;
    
this.description= description;
    
this.animation= animation;
    
}


}
    public static readonly EMPTY: GDCharacterSelector = new GDCharacterSelector([], [], new Array(0).fill(null)
                                                            );

    static button(g: Graphics, bounds: number[], index: number, x: number, y: number, label: string){

    let start: number = 2 +index *4 | 0;;
    

    let left: number = x +bounds[start] | 0;;
    

    let top: number = y +bounds[start +1] | 0;;
    

    let width: number = bounds[start +2]!;;
    

    let height: number = bounds[start +3]!;;
    
GDSettingsDialog.box(g, left, top, width, height, 0x3967a0);
    
GDSettingsDialog.center(g, label, (left +(width /2 | 0) | 0), (top +(height /2 | 0) | 0));
    
}


    private readonly cards: ArrayList<Card> = new ArrayList();

    private readonly labels: string[];

    private readonly bounds: number[];

    private readonly animations: string[][];

    private focused_: number= 0;

    private selected_: string = "";

    private lockedChoice_: string = "";

    private selectedFrame: number =  -1;

    private lockedFrame: number =  -1;

    private inputFrame: number =  -1;

public constructor (labels: string[], bounds: number[], animations: string[][]){

            super();
        this.labels= labels;
    
this.bounds= bounds;
    
this.animations= animations;
    
}


    public reset(){
this.cards.clear();
    
this.focused_= 0;
    
this.selected_= "";
    
this.lockedChoice_= "";
    
this.selectedFrame=  -1;
    
this.lockedFrame=  -1;
    
this.inputFrame=  -1;
    
}


    find(id: string): number{




                        for (
    let index: number = 0;index < this.cards.length; index++)
        {

                        if((id === this.cards.get(index)!.id))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return index;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    
}


                //@Throws(Exception.constructor)
            
    add(state: GDInstructionState, card: Card){

                        for (const frames of this.animations)
        {

                        if(frames.length > 1 && (frames[0] === card.animation))
                        
                                    {
                                    card.images= new Array(frames.length -1).fill(null);
    




                        for (
    let i: number = 1;i < frames.length; i++)
        {
card.images[i -1]= state.worldImage(frames[i]!)[0]!;
    
}

break;

                    

                                    }
                                
}


    let index: number = this.find(card.id)!;;
    

                        if(index < 0)
                        
                                    {
                                    this.cards.add(card);
    

                                    }
                                
                        else {
                            this.cards.set(index, card);
    

                        }
                            
}


    confirm(card: Card, frame: number){

                        if(card.locked)
                        
                                    {
                                    this.lockedChoice_= card.id;
    
this.lockedFrame= frame;
    

                                    }
                                
                        else {
                            this.selected_= card.id;
    
this.selectedFrame= frame;
    

                        }
                            
}


    input(state: GDInstructionState, layer: GDGameLayer){

    let frame: number = state.frameIndex()!;;
    

                        if(this.inputFrame == frame || this.cards.isEmpty() ||  !layer.isVisible())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.inputFrame= frame;
    

    let hit: number = state.titleHit(layer, this.bounds)!;;
    

                        if(hit == 0 || state.justPressed("Left") || state.justPressed("a"))
                        
                                    {
                                    this.focused_= jr$rem((this.focused_ +this.cards.length -1) | 0, this.cards.length);
    

                                    }
                                
                             else 
                        if(hit == 1 || state.justPressed("Right") || state.justPressed("d"))
                        
                                    {
                                    this.focused_= jr$rem((this.focused_ +1) | 0, this.cards.length);
    

                                    }
                                

                        if(hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn"))
                        
                                    {
                                    this.confirm(this.cards.get(this.focused_), frame);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    process(data: GDInstruction, layer: GDGameLayer, operation: string): boolean{

    let frame: number = data.state.frameIndex()!;;
    

                        if(("WasItemSelected" === operation) || ("WasLockedItemChosen" === operation))
                        
                                    {
                                    this.input(data.state, layer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (("WasItemSelected" === operation) ? this.selectedFrame == frame : this.lockedFrame == frame);
    

                                    }
                                

    let id: string = data.text(data.p(1))!;;
    

                        if(("AddItem" === operation))
                        
                                    {
                                    this.add(data.state, new GDCharacterSelector.Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

    let index: number = this.find(id)!;;
    

                        if(index < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let card = this.cards.get(index)!;;
    



        switch (operation) {
            case "SetItemStats": {



                        for (
    let i: number = 0;i < card.stats.length; i++)
        {
card.stats[i]= Math.max(0, Math.min(100, jr$l2i(jr$d2l(Math.round(data.n((i +2 | 0)))))));
    
}

break;

                    
}
case "LockItem": {card.locked= jr$seqi("yes", data.p(2)) || jr$seqi("true", data.p(2));
    
card.price= jr$d2i(data.n(3));
    
break;

                    
}
case "SelectItem": {this.selected_= id;
    
this.focused_= index;
    
break;

                    
}
case "FocusItem": {this.focused_= index;
    
break;

                    
}
case "ChooseItem": {this.confirm(card, frame);
    
break;

                    
}
case "IsItemLocked": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return card.locked;
    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


    selected(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.selected_;
    
}


    lockedChoice(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.lockedChoice_;
    
}


    focused(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.cards.isEmpty() ? "" : this.cards.get(this.focused_)!.id);
    
}


    public paint(g: Graphics, x: number, y: number){

                        if(this.cards.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let original: Font = g.getFont()!;;
    

    let color: number = g.getColor()!;;
    

 try { 
    let center: number = x +(this.bounds[0] /2 | 0) | 0;;
    
GDSettingsDialog.box(g, x, y, this.bounds[0]!, this.bounds[1]!, 0x14263e);
    
g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32));
    
GDSettingsDialog.center(g, this.labels[0]!, center, (y +66 | 0));
    




                        for (
    let delta: number =  -1;delta <= 1; delta++)
        {

                        if((Math.abs(delta) | 0) >= this.cards.length)
                        
                                    {
                                    

                        continue

                                    }
                                

    let card = this.cards.get(Math.floorMod((this.focused_ +delta | 0), this.cards.length))!;;
    

    let mid: number = center +delta *258 | 0;;
    

    let top: number = y +128 +28 *Math.abs(delta) | 0;;
    

    let width: number = (delta == 0 ? 268 : 190);;
    

    let height: number = (delta == 0 ? 362 : 304);;
    
GDSettingsDialog.box(g, (mid -(width /2 | 0) -3 | 0), (top -3 | 0), (width +6 | 0), (height +6 | 0), (delta == 0 ? 0xe9c064 : 0x344869));
    
GDSettingsDialog.box(g, (mid -(width /2 | 0) | 0), top, width, height, 0x223957);
    

                        if(card.images.length > 0)
                        
                                    {
                                    
    let image: GDWorldImage = card.images[jr$l2i(jr$lrem((jr$ldiv(Date.now(), 120)), card.images.length))]!;;
    

    let size: number = (delta == 0 ? 128 : 92);;
    

    let imageWidth: number = image.getSource()!.getWidth()!;;
    

    let imageHeight: number = image.getSource()!.getHeight()!;;
    

    let largest: number = Math.max(1, Math.max(imageWidth, imageHeight))!;;
    

    let w: number = jr$div(jr$imul(imageWidth, size), largest);;
    

    let h: number = jr$div(jr$imul(imageHeight, size), largest);;
    
image.draw$overload1(g, (mid -(w /2 | 0) | 0), (top +20 +((size -h | 0) /2 | 0) | 0), 0, w, h);
    

                                    }
                                
g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21));
    
GDSettingsDialog.center(g, card.name, mid, (top +height -176 | 0));
    
g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15));
    
GDSettingsDialog.center(g, card.description, mid, (top +height -148 | 0));
    




                        for (
    let i: number = 0;i < card.stats.length; i++)
        {

    let row: number = top +height -112 +27 *i | 0;;
    

    let start: number = mid -(width /2 | 0) +82 | 0;;
    
GDSettingsDialog.center(g, this.labels[i +1]!, (mid -(width /2 | 0) +44 | 0), row);
    
GDSettingsDialog.box(g, start, (row -5 | 0), (width -100 | 0), 10, 0x14263e);
    
GDSettingsDialog.box(g, start, (row -5 | 0), (jr$imul((width -100), card.stats[i]) /100 | 0), 10, 0x50d6bc);
    
}


                        if(card.locked || (this.selected_ === card.id))
                        
                                    {
                                    GDSettingsDialog.center(g, (card.locked ? this.labels[6] +" " +card.price : this.labels[5]), mid, (top +height -24 | 0));
    

                                    }
                                
}

g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23));
    
GDCharacterSelector.button(g, this.bounds, 0, x, y, "<");
    
GDCharacterSelector.button(g, this.bounds, 1, x, y, ">");
    
GDCharacterSelector.button(g, this.bounds, 2, x, y, (this.cards.get(this.focused_)!.locked ? this.labels[6] : this.labels[4]));
    
 }
 finally { g.setFont(original);
    
g.setColor(color);
    
 }
}


}

