/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDNodeUtil {
    private static final GDNodeUtil instance = new GDNodeUtil();

    /**      * @return the instance      */
    public static GDNodeUtil getInstance() {
        return GDNodeUtil.instance;
    }

    public final GDNode NULL_GDNODE = new GDNode(Integer.MIN_VALUE);

    public final BasicArrayList gdNodesList = new BasicArrayListD();

    public GDNodes getOrCreateInstance(final int index) {
        while (index > this.gdNodesList.size() - 1) {
            this.gdNodesList.add(new GDNodes());
        }
        return ((GDNodes) this.gdNodesList.get(index));
    }

}


