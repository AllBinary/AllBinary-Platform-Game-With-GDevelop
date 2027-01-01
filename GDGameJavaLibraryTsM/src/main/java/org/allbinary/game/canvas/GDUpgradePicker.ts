
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Card } from './Card.js';
//sameFolderImports - not GWT import - same folder const Card
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog

function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
export class GDUpgradePicker
            extends Object
         {
        

//inner= member=true isStatic=static
static Card = class Card
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly id: string;

    readonly title: string;

    readonly description: string;

    readonly icon: string;

    readonly rarity: string;

    readonly badge: string;

    readonly stat: string;

 constructor (id: string, title: string, description: string, icon: string, rarity: string, badge: string, stat: string){

            super();
        this.id= id;
    
this.title= title;
    
this.description= description;
    
this.icon= icon;
    
this.rarity= rarity;
    
this.badge= badge;
    
this.stat= stat;
    
}


    color(): number{

                        if(jr$seqi("Legendary", this.rarity))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0xffbd42;
    

                                    }
                                

                        if(jr$seqi("Epic", this.rarity))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0xc48aff;
    

                                    }
                                

                        if(jr$seqi("Rare", this.rarity))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0x61c9ff;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0x7be3b2;
    
}


}
    public static readonly EMPTY: GDUpgradePicker = new GDUpgradePicker("", "", "", 0, 0, false, false, false);

    static description(graphics: Graphics, text: string, center: number, y: number, width: number){

    let font: Font = graphics.getFont()!;;
    

    let start: number = 0;;
    




                        for (
    let row: number = 0;row < 3 && start < text.length; row= row +1 | 0)
        {

    let end: number = text.length!;;
    

        while(end > (start +1 | 0) && font.stringWidth(text.substring(start, end)) > width)
        {
end= end -1 | 0;
    
}


                        if(end < text.length)
                        
                                    {
                                    
    let space: number = text.lastIndexOf(' ', end)!;;
    

                        if(space > start)
                        
                                    {
                                    end= space;
    

                                    }
                                

                                    }
                                
GDSettingsDialog.center(graphics, text.substring(start, end), center, (y +jr$imul(row, font.getHeight()) | 0));
    
start= end;
    

        while(start < text.length && text[start] == ' ')
        {
start= start +1 | 0;
    
}

}

}


    private readonly cards: ArrayList<Card> = new ArrayList();

    private readonly originalTitle: string;

    private readonly originalSubtitle: string;

    private readonly originalRerollText: string;

    private readonly originalCount: number;

    private readonly spacing: number;

    private readonly pause: boolean;

    private readonly darken: boolean;

    private readonly escape: boolean;

    private lastFrame: number =  -1;

    private pickedFrame: number =  -1;

    private rerollFrame: number =  -1;

    private picked_: string = "";

    private focused: number= 0;

    private bounds: number[] = [];

    private opened: boolean= false;

    private previousScale: number = 1;

    title: string;

    subtitle: string;

    rerollText: string;

    rerolls: number= 0;

public constructor (title: string, subtitle: string, rerollText: string, rerolls: number, spacing: number, pause: boolean, darken: boolean, escape: boolean){

            super();
        this.originalTitle= title;
    
this.originalSubtitle= subtitle;
    
this.originalRerollText= rerollText;
    
this.originalCount= Math.max(0, rerolls);
    
this.spacing= Math.max(0, spacing);
    
this.pause= pause;
    
this.darken= darken;
    
this.escape= escape;
    
this.reset();
    
}


    public reset(){
this.clear();
    
this.title= this.originalTitle;
    
this.subtitle= this.originalSubtitle;
    
this.rerollText= this.originalRerollText;
    
this.rerolls= this.originalCount;
    
this.opened= false;
    
this.lastFrame=  -1;
    
this.pickedFrame=  -1;
    
this.rerollFrame=  -1;
    
this.picked_= "";
    
}


    clear(){
this.cards.clear();
    
this.focused= 0;
    
this.bounds= [];
    
}


    add(id: string, title: string, description: string, icon: string, rarity: string, badge: string, stat: string){
this.cards.add(new GDUpgradePicker.Card(id, title, description, icon, rarity, badge, stat));
    
}


    count(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.cards.length;;
    
}


    isOpen(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.opened;
    
}


    rerolled(frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.rerollFrame == frame;
    
}


    wasPicked(frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pickedFrame == frame;
    
}


    picked(frame: number, id: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.wasPicked(frame) && (this.picked_ === id);
    
}


    open(state: GDInstructionState){

                        if(!this.opened && this.pause)
                        
                                    {
                                    this.previousScale= state.timeScale;
    
state.timeScale= 0;
    

                                    }
                                
this.opened= true;
    
this.lastFrame= state.frameIndex();
    
this.focused= 0;
    
}


    close(state: GDInstructionState){

                        if(this.opened && this.pause)
                        
                                    {
                                    state.timeScale= this.previousScale;
    

                                    }
                                
this.opened= false;
    
}


    layout(width: number, height: number){

    let count: number = this.cards.length!;;
    

    let length: number = 2 +4 *(count +1) | 0;;
    

                        if(this.bounds.length == length && this.bounds[0] == width && this.bounds[1] == height)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.bounds= new Array(length).fill(0);
    
this.bounds[0]= width;
    
this.bounds[1]= height;
    

    let gap: number = Math.min(this.spacing, jr$div(width, (3 *(count +1)) | 0))!;;
    

    let cardWidth: number = jr$div((width -jr$imul((count +1), gap)) | 0, Math.max(1, count));;
    




                        for (
    let i: number = 0;i < count; i++)
        {

    let start: number = 2 +4 *i | 0;;
    
this.bounds[start]= gap +jr$imul(i, (cardWidth +gap)) | 0;
    
this.bounds[start +1]= (height /5 | 0);
    
this.bounds[start +2]= cardWidth;
    
this.bounds[start +3]= ((height *3 | 0) /5 | 0);
    
}

this.bounds[length -4]= (width /3 | 0);
    
this.bounds[length -3]= ((height *5 | 0) /6 | 0);
    
this.bounds[length -2]= (width /3 | 0);
    
this.bounds[length -1]= (height /8 | 0);
    
}


    input(state: GDInstructionState, layer: GDGameLayer){

    let frame: number = state.frameIndex()!;;
    

                        if(!this.opened || this.lastFrame == frame || this.cards.isEmpty() ||  !layer.isVisible())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.lastFrame= frame;
    
this.layout(layer.gdObject!.width, layer.gdObject!.height);
    

    let hit: number = state.titleHit(layer, this.bounds)!;;
    

    let count: number = this.cards.length!;;
    

                        if(this.escape && state.justPressed("Escape"))
                        
                                    {
                                    this.close(state);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let selection: number = hit;;
    

                        if(selection < 0)
                        
                                    {
                                    



                        for (
    let i: number = 0;i < Math.min(4, count); i++)
        {

                        if(state.justPressed("Num" +(i +1 | 0)))
                        
                                    {
                                    selection= i;
    
break;

                    

                                    }
                                
}


                                    }
                                

                        if(this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r"))))
                        
                                    {
                                    this.rerolls= this.rerolls -1 | 0;
    
this.rerollFrame= frame;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(selection < 0)
                        
                                    {
                                    
                        if(state.justPressed("Right") || state.justPressed("d"))
                        
                                    {
                                    this.focused= jr$rem((this.focused +1) | 0, count);
    

                                    }
                                
                             else 
                        if(state.justPressed("Left") || state.justPressed("a"))
                        
                                    {
                                    this.focused= jr$rem((this.focused +count -1) | 0, count);
    

                                    }
                                

                        if(state.justPressed("Space") || state.justPressed("Return"))
                        
                                    {
                                    selection= this.focused;
    

                                    }
                                

                                    }
                                

                        if(selection >= 0 && selection < count)
                        
                                    {
                                    this.picked_= this.cards.get(selection)!.id;
    
this.pickedFrame= frame;
    
this.close(state);
    

                                    }
                                
}


    public paint(graphics: Graphics, x: number, y: number, width: number, height: number){

                        if(!this.opened || width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.layout(width, height);
    

    let font: Font = graphics.getFont()!;;
    

    let color: number = graphics.getColor()!;;
    

 try { 
                        if(this.darken)
                        
                                    {
                                    GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30);
    

                                    }
                                
graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, (height /16 | 0))));
    
GDSettingsDialog.center(graphics, this.title, (x +(width /2 | 0) | 0), (y +(height /15 | 0) | 0));
    

    let regular: Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, (height /30 | 0)))!;;
    
graphics.setFont(regular);
    
GDSettingsDialog.center(graphics, this.subtitle, (x +(width /2 | 0) | 0), (y +(height /7 | 0) | 0));
    




                        for (
    let i: number = 0;i < this.cards.length; i++)
        {

    let card = this.cards.get(i)!;;
    

    let offset: number = 2 +4 *i | 0;;
    

    let left: number = x +this.bounds[offset] | 0;;
    

    let top: number = y +this.bounds[offset +1] | 0;;
    

    let w: number = this.bounds[offset +2]!;;
    

    let h: number = this.bounds[offset +3]!;;
    

    let center: number = left +(w /2 | 0) | 0;;
    
GDSettingsDialog.box(graphics, left, top, w, h, (i == this.focused ? 0xffffff : card.color()));
    
GDSettingsDialog.box(graphics, (left +4 | 0), (top +4 | 0), (w -8 | 0), (h -8 | 0), (i == this.focused ? 0x394575 : 0x283253));
    
GDSettingsDialog.text(graphics, (i +1 | 0) +"  " +card.rarity, (left +14 | 0), (top +(h /10 | 0) | 0), card.color());
    
GDSettingsDialog.center(graphics, card.badge, center, (top +(h /4 | 0) | 0));
    
graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(11, Math.min((w /10 | 0), (h /13 | 0)))));
    
GDSettingsDialog.center(graphics, card.title, center, (top +((h *2 | 0) /5 | 0) | 0));
    
graphics.setFont(regular);
    
GDUpgradePicker.description(graphics, card.description, center, (top +((h *11 | 0) /20 | 0) | 0), (w -26 | 0));
    
GDSettingsDialog.center(graphics, card.stat, center, (top +((h *7 | 0) /8 | 0) | 0));
    
}


    let button: number = this.bounds.length -4;;
    
GDSettingsDialog.box(graphics, (x +this.bounds[button] | 0), (y +this.bounds[button +1] | 0), this.bounds[button +2]!, this.bounds[button +3]!, (this.rerolls > 0 ? 0x395d90 : 0x3e4353));
    
GDSettingsDialog.center(graphics, (this.rerollText ?? null) +" (" +this.rerolls +")", (x +(width /2 | 0) | 0), (y +this.bounds[button +1] +(this.bounds[button +3] /2 | 0) | 0));
    
 }
 finally { graphics.setFont(font);
    
graphics.setColor(color);
    
 }
}


}

