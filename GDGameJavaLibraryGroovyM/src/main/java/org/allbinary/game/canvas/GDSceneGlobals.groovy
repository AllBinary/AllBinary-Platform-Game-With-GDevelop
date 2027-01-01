/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDSceneGlobals {
    /** Public field names match the named children in a GDevelop coordinate array. */
    public static final class VariablePoint {
        public double X;

        public double Y;

        public VariablePoint(final double x, final double y) {
            this.@X = x;
            this.@Y = y;
        }

    }

    private static final ThreadLocal<GDSceneGlobals> ACTIVE = new ThreadLocal<>();

    public static boolean hasCurrent() {
        return GDSceneGlobals.ACTIVE.get() != null;
    }

    public void deactivate() {
        if (GDSceneGlobals.ACTIVE.get() === this) {
            GDSceneGlobals.ACTIVE.remove();
        }
    }

    public static GDSceneGlobals current() {
        final GDSceneGlobals globals = GDSceneGlobals.ACTIVE.get();
        if (globals == null) {
            throw new IllegalStateException('No active GDevelop scene');
        }
        return globals;
    }

    public void activate() {
        GDSceneGlobals.ACTIVE.set(this);
    }

    public final GDInstructionState instructions = new GDInstructionState();

    public final GameInputProcessor[] anyKeyProcessorArray = new GameInputProcessor[1];

    public final GameInputProcessor[] inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().@MAX];

    public final GameInputProcessor[] unmappedInputProcessorArray = new GameInputProcessor[InputFactory.getInstance().@MAX];

}


