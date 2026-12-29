package org.allbinary.gdevelop.loader;

import java.io.StringReader;
import javax.xml.parsers.DocumentBuilderFactory;
import junit.framework.TestCase;
import org.allbinary.gdevelop.loader.utils.XmlUnicodeReplacer;
import org.w3c.dom.Document;
import org.xml.sax.InputSource;

public final class XmlUnicodeReplacerTest extends TestCase {
    public void testInitialLabelAndActionTextSurviveXmlSanitation() throws Exception {
        final String label = "Quick perk (K) \u2022 Arrows \ud83d\udc8e";
        final String xml = "<game><layouts><objects><string>" + label + "</string>"
                + "<type>TextObject::Text</type><content><text>" + label + "</text></content>"
                + "</objects><actions><type><value>TextObject::String</value></type>"
                + "<parameters>&quot;" + label + "&quot;</parameters></actions></layouts></game>";
        final String safe = XmlUnicodeReplacer.sanitize(XmlUnicodeReplacer.preserveTextLiterals(xml));
        assertFalse(safe.contains("foundUNICODEchar"));
        assertTrue(safe.contains("&#8226;"));
        final Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder()
                .parse(new InputSource(new StringReader(safe)));
        assertEquals(label, document.getElementsByTagName("string").item(0).getTextContent());
        assertEquals(label, document.getElementsByTagName("text").item(0).getTextContent());
        assertEquals("\"" + label + "\"", document.getElementsByTagName("parameters").item(0).getTextContent());
    }

    public void testOtherPropertiesAreUnaffected() {
        final String xml = "<game><objects><name>Caf\u00e9</name><type>TextObject::Text</type>"
                + "<string>Welcome</string><font>caf\u00e9.ttf</font></objects>"
                + "<objects><type>Sprite</type><string>caf\u00e9</string></objects></game>";
        assertEquals(xml, XmlUnicodeReplacer.preserveTextLiterals(xml));
    }
}
