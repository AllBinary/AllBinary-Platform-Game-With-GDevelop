package org.allbinary.gdevelop.loader;

import junit.framework.TestCase;
import org.allbinary.logic.string.StringMaker;

public final class GDLayoutParameterTest extends TestCase {
    private String convert(final String param) {
        GDPaths.init();
        final GDLayoutsToAllBinaryLayoutGenerator generator=new GDLayoutsToAllBinaryLayoutGenerator();
        return generator.addThisToGDUtilLocalCalls("<parameters>"+param+"</parameters>",new StringMaker());
    }

    public void testBlankMouseCameraIsZero() {
        TestCase.assertEquals("<parameters>this.gdUtil.MouseX(&quot;&quot;,0)-Video.X()</parameters>",
                this.convert("MouseX(EMPTY_STRING, )-Video.X()"));
        TestCase.assertEquals("<parameters>this.gdUtil.MouseY(&quot;&quot;,0)</parameters>",
                this.convert("MouseY(&quot;&quot;)"));
    }

    public void testQualifiedMouseCallsAndQuotedTextAreUnchanged() {
        final String literal="&quot;MouseX(EMPTY_STRING, )&quot; + Actor.MouseX()";
        TestCase.assertEquals("<parameters>"+literal+"</parameters>",this.convert(literal));
        TestCase.assertEquals("<parameters>this.gdUtil.MouseX(EMPTY_STRING, 2)</parameters>",
                this.convert("MouseX(EMPTY_STRING, 2)"));
    }
}
