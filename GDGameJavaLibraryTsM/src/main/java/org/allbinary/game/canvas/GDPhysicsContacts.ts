
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
import { IdentityHashMap } from '../../../../java/util/IdentityHashMap.js';
//not GWT import const IdentityHashMap

import { Body } from '../../../../org/jbox2d/dynamics/Body.js';
//not GWT import const Body

import { ContactEdge } from '../../../../org/jbox2d/dynamics/contacts/ContactEdge.js';
//not GWT import const ContactEdge

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Preserve contacts that begin and end between two GDevelop event passes. 
export class GDPhysicsContacts
            extends Object
         {
        

    private readonly previous: IdentityHashMap<Body, Boolean> = new IdentityHashMap<Body, Boolean>();

    private readonly current: IdentityHashMap<Body, Boolean> = new IdentityHashMap<Body, Boolean>();

    begin(body: Body){
this.previous.clear();
    




                        for (
    let edge: ContactEdge = body.getContactList()!;edge != 
                                    null
                                ; edge= edge.next)
        {

                        if(edge.contact.isTouching())
                        
                                    {
                                    this.previous.put(edge.other, true);
    

                                    }
                                
}

this.current.clear();
    
}


    sample(body: Body){




                        for (
    let edge: ContactEdge = body.getContactList()!;edge != 
                                    null
                                ; edge= edge.next)
        {

                        if(edge.contact.isTouching())
                        
                                    {
                                    this.current.put(edge.other, true);
    

                                    }
                                
}

}


    touching(other: Body, started: boolean): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.current.containsKey(other) && (!started ||  !this.previous.containsKey(other));
    
}


}

