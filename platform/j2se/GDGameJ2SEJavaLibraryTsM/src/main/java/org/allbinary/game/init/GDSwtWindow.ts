
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Runnable } from '../../../../java/lang/Runnable.js';
        
import { GDProjectEditor } from '../../../../org/allbinary/game/canvas/GDProjectEditor.js';
//not GWT import const GDProjectEditor

import { GDWindow } from '../../../../org/allbinary/game/layout/GDWindow.js';
//not GWT import const GDWindow

import { SWT } from '../../../../org/eclipse/swt/SWT.js';
//not GWT import const SWT

import { Display } from '../../../../org/eclipse/swt/widgets/Display.js';
//not GWT import const Display

import { Event } from '../../../../org/eclipse/swt/widgets/Event.js';
//not GWT import const Event

import { Listener } from '../../../../org/eclipse/swt/widgets/Listener.js';
//not GWT import const Listener

import { Shell } from '../../../../org/eclipse/swt/widgets/Shell.js';
//not GWT import const Shell

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
export class GDSwtWindow extends GDWindow {
        

    static closeShells(display: Display){

                        if(display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let shells: Shell[] = display.getShells()!;;
    




                        for (
    let index: number = 0;index < shells.length; index++)
        {

                        if(!shells[index]!.isDisposed() && shells[index]!.getParent() == 
                                    null
                                )
                        
                                    {
                                    shells[index]!.dispose();
    

                                    }
                                
}

}


    private isWatching: boolean= false;

    public watchClose(){

    let display: Display = Display.getDefault()!;;
    

                        if(display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
display.asyncExec(((outer$GDSwtWindow: any) => new class extends Object 
                                {
                                
    public run(){
outer$GDSwtWindow.watch(display);
    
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
    
display.addFilter(SWT.Close, new class extends Object 
                                {
                                
    public handleEvent(event: Event){

                        if(!(event.widget instanceof Shell))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let shell: Shell = event.widget as Shell;;
    

                        if(shell.getParent() != 
                                    null
                                 || GDProjectEditor.getInstance()!.mayClose())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
event.doit= false;
    
event.type= SWT.None;
    

                        if(shell.getMinimized())
                        
                                    {
                                    shell.setMinimized(false);
    

                                    }
                                
shell.setActive();
    
}

                                }());
    
}


    public close(){

    let display: Display = Display.getDefault()!;;
    

                        if(display.isDisposed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
display.asyncExec(new class extends Object 
                                {
                                
    public run(){
GDSwtWindow.closeShells(display);
    
}

                                }());
    
}


}

