package org.allbinary.gdevelop.loader;

import java.io.StringReader;
import javax.xml.parsers.DocumentBuilderFactory;
import junit.framework.TestCase;
import org.xml.sax.InputSource;

public final class GDAndroidResourceTitleTest extends TestCase {
    public void testTitleSurvivesResourceSerialization() throws Exception {
        final String title="Save & Load <test> &amp;";
        final String[] projects={"GDGameAndroidApplicationM","GDGameAndroidApplicationNoLicensingGradle",
                "GDGameAndroidApplicationNoLicensingKtGradle","GDGameThreedAndroidApplicationM",
                "GDGameThreedAndroidApplicationNoLicensingGradle"};
        for (final String project : projects) {
            final String template="../platformx/android/"+project+"/strings.xml.xsl";
            final String xml=GDTemplateUtil.getInstance().process(template,"GD","name",GDTemplateUtil.xmlText(title));
            final InputSource input=new InputSource(new StringReader(xml));
            final String result=DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(input)
                    .getElementsByTagName("string").item(0).getTextContent();
            assertEquals(project,title,result);
        }
    }
}
