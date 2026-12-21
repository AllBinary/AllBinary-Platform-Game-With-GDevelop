/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.special;

import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDConditionWithGroupActions {
    public static final GDConditionWithGroupActions NULL_GD_CONDITION_WITH_GROUP_ACTIONS = new GDConditionWithGroupActions();

    public final BasicArrayList groupWithActionsList = new BasicArrayListD();

    public final BasicArrayList actionForGroupsList = new BasicArrayListD();

    public GDConditionWithGroupActions() {
    }

    public void append(final StringMaker stringBuilder) {
        stringBuilder.append('GDConditionWithGroupActions: ');
        final int size = this.groupWithActionsList.size();
        stringBuilder.appendint(size);
        stringBuilder.append(CommonSeps.getInstance().@SPACE);
        for (int index = 0; index < size; index++) {
            stringBuilder.append(this.groupWithActionsList.get(index).toString());
        }
    }

}


