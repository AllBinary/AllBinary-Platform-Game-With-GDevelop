
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Runnable } from '../../../../java/lang/Runnable.js';
        
import { GDTextInputFocus } from '../../../../org/allbinary/game/canvas/GDTextInputFocus.js';
//not GWT import const GDTextInputFocus

import { GDClipboard } from '../../../../org/allbinary/game/layout/GDClipboard.js';
//not GWT import const GDClipboard

import { SWT } from '../../../../org/eclipse/swt/SWT.js';
//not GWT import const SWT

import { Clipboard } from '../../../../org/eclipse/swt/dnd/Clipboard.js';
//not GWT import const Clipboard

import { TextTransfer } from '../../../../org/eclipse/swt/dnd/TextTransfer.js';
//not GWT import const TextTransfer

import { Transfer } from '../../../../org/eclipse/swt/dnd/Transfer.js';
//not GWT import const Transfer

import { Display } from '../../../../org/eclipse/swt/widgets/Display.js';
//not GWT import const Display

import { Event } from '../../../../org/eclipse/swt/widgets/Event.js';
//not GWT import const Event

import { Listener } from '../../../../org/eclipse/swt/widgets/Listener.js';
//not GWT import const Listener

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
export class GDSwtClipboard extends GDClipboard {
        

    static isTaken(display: Display, event: Event): boolean{

    let keys: number = event.stateMask&SWT.MODIFIER_MASK;;
    

    let isControl: boolean = keys == SWT.MOD1 || keys == (SWT.MOD1 | SWT.SHIFT);;
    

                        if(keys == SWT.MOD1 && event.keyCode == 118 || keys == SWT.SHIFT && event.keyCode == SWT.INSERT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDSwtClipboard.paste(display);;
    

                                    }
                                

                        if(keys == SWT.MOD1 && (event.keyCode == 99 || event.keyCode == 120))
                        
                                    {
                                    
    let text: string = GDTextInputFocus.getInstance()!.copy(event.keyCode == 120)!;;
    

                        if(text.length > 0)
                        
                                    {
                                    GDSwtClipboard.copy(display, text);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

                                    }
                                

    let typed: string = (isControl && event.keyCode > 31 && event.keyCode < 127 ? String.fromCharCode(event.keyCode) : event.character);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.getInstance()!.key(GDSwtClipboard.key(event.keyCode), (typed.charCodeAt(0) < 32 || typed.charCodeAt(0) == 127 ? String.fromCharCode(0) : typed), (keys&SWT.SHIFT) != 0, isControl);;
    
}


    static key(code: number): number{

                        if(code == SWT.BS.charCodeAt(0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.KEY_BACKSPACE;
    

                                    }
                                

                        if(code == SWT.DEL.charCodeAt(0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.KEY_DELETE;
    

                                    }
                                

                        if(code == SWT.ARROW_LEFT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.KEY_LEFT;
    

                                    }
                                

                        if(code == SWT.ARROW_RIGHT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.KEY_RIGHT;
    

                                    }
                                

                        if(code == SWT.HOME)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.KEY_HOME;
    

                                    }
                                

                        if(code == SWT.END)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.KEY_END;
    

                                    }
                                

                        if(code == SWT.CR.charCodeAt(0) || code == SWT.KEYPAD_CR)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.KEY_ENTER;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (code == SWT.ESC.charCodeAt(0) ? GDTextInputFocus.KEY_ESCAPE : GDTextInputFocus.KEY_NONE);
    
}


    static copy(display: Display, text: string){

    let clipboard: Clipboard = new Clipboard(display);;
    

 try { clipboard.setContents([
text
                                                ], [
TextTransfer.getInstance()
                                                ]);
    
 }
 finally { clipboard.dispose();
    
 }
}


    static paste(display: Display): boolean{

    let clipboard: Clipboard = new Clipboard(display);;
    

 try { 
    let text: any = clipboard.getContents(TextTransfer.getInstance())!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDTextInputFocus.getInstance()!.paste((text == 
                                    null
                                 ? "" : text.toString()));;
    
 }
 finally { clipboard.dispose();
    
 }
}


    private isWatching: boolean= false;

    public watchPaste(){

    let display: Display = Display.getDefault()!;;
    

                        if(display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
display.asyncExec(((outer$GDSwtClipboard: any) => new class extends Object 
                                {
                                
    public run(){
outer$GDSwtClipboard.watch(display);
    
}

                                }())(this));
    
}


    watch(display: Display){

                        if(this.isWatching || display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.isWatching= true;
    
display.addFilter(SWT.KeyDown, new class extends Object 
                                {
                                
    public handleEvent(event: Event){

                        if(GDSwtClipboard.isTaken(display, event))
                        
                                    {
                                    event.type= SWT.None;
    
event.doit= false;
    

                                    }
                                
}

                                }());
    
}


}

