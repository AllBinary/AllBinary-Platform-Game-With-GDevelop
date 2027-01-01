
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Runnable } from '../../../../java/lang/Runnable.js';
        
import { GDPointer } from '../../../../org/allbinary/game/layout/GDPointer.js';
//not GWT import const GDPointer

import { SWT } from '../../../../org/eclipse/swt/SWT.js';
//not GWT import const SWT

import { Cursor } from '../../../../org/eclipse/swt/graphics/Cursor.js';
//not GWT import const Cursor

import { ImageData } from '../../../../org/eclipse/swt/graphics/ImageData.js';
//not GWT import const ImageData

import { PaletteData } from '../../../../org/eclipse/swt/graphics/PaletteData.js';
//not GWT import const PaletteData

import { Display } from '../../../../org/eclipse/swt/widgets/Display.js';
//not GWT import const Display

import { Event } from '../../../../org/eclipse/swt/widgets/Event.js';
//not GWT import const Event

import { Listener } from '../../../../org/eclipse/swt/widgets/Listener.js';
//not GWT import const Listener

import { Shell } from '../../../../org/eclipse/swt/widgets/Shell.js';
//not GWT import const Shell

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
export class GDSwtPointer extends GDPointer {
        

    private tracking: boolean= false;

    public watchButtons(){

    let display: Display = Display.getDefault()!;;
    

                        if(display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
display.asyncExec(((outer$GDSwtPointer: any) => new class extends Object 
                                {
                                
    public run(){
outer$GDSwtPointer.track(display);
    
}

                                }())(this));
    
}


    track(display: Display){

                        if(this.tracking || display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.tracking= true;
    
display.addFilter(SWT.MouseDown, ((outer$GDSwtPointer: any) => new class extends Object 
                                {
                                
    public handleEvent(event: Event){
outer$GDSwtPointer.recordButton(event.button);
    
}

                                }())(this));
    
}


    updateCursor(show: boolean){

    let display: Display = Display.getDefault()!;;
    

                        if(display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
display.asyncExec(((outer$GDSwtPointer: any) => new class extends Object 
                                {
                                
    public run(){
outer$GDSwtPointer.updateShells(display, show);
    
}

                                }())(this));
    
}


    updateShells(display: Display, show: boolean){

    let key: string = GDSwtPointer.toString()!!;;
    

                        for (const shell of display.getShells())
        {

                        if(shell.isDisposed() || shell.getParent() != 
                                    null
                                )
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(show)
                        
                                    {
                                    
                        if(shell.getData(key) instanceof Cursor)
                        
                                    {
                                    shell.setCursor(shell.getData(key +".original") as Cursor);
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if(!(shell.getData(key) instanceof Cursor))
                        
                                    {
                                    shell.setData(key, this.hiddenCursor(display, shell));
    

                                    }
                                

                        if(shell.getCursor() != shell.getData(key))
                        
                                    {
                                    shell.setData(key +".original", shell.getCursor());
    
shell.setCursor(shell.getData(key) as Cursor);
    

                                    }
                                

                        }
                            
}

}


    hiddenCursor(display: Display, shell: Shell): Cursor{

    let image: ImageData = new ImageData(16, 16, 24, new PaletteData(0xff0000, 0xff00, 0xff));;
    
image.alphaData= new Array(256).fill(0);
    

    let hidden: Cursor = new Cursor(display, image, 0, 0);;
    
shell.addListener(SWT.Dispose, new class extends Object 
                                {
                                
    public handleEvent(event: Event){
hidden.dispose();
    
}

                                }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return hidden;
    
}


}

