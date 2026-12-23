/*
 * GDevelop to AllBinary Core
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
 * reserved. This project is released under the MIT License.
 */
package org.allbinary.gdevelop.loader;

import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.logic.string.tokens.Tokenizer;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;

/**
 *
 * @author User
 */
public class GDGenerateGDGameInfo
{
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();
    private final CommonSeps commonSeps = CommonSeps.getInstance();
    private final GDXslTemplates gdXslTemplates = GDXslTemplates.getInstance();
    private final GDPaths gdPaths = GDPaths.getInstance();
    private final GDData gdData = GDData.getInstance();
    
    public GDGenerateGDGameInfo()
    {
    }

    public GDGameInfo process()
    {
        try
        {
            final GDGameInfo gdGameInfo = new GDGameInfo();
         
            final SharedBytes sharedBytes = SharedBytes.getInstance();
            final StringMaker stringMaker = new StringMaker();
            
            final String gameXmlAsString = this.gdData.getAsString(this.gdPaths.GAME_XML_PATH, sharedBytes);

            final String xslAsString = this.gdData.getAsString(this.gdData.GD_GAME_INFO, sharedBytes);

            final String result = this.gdXslTemplates.translate(this.gdData.GD_GAME_INFO, xslAsString, gameXmlAsString);

            final BasicArrayList resultPartList = new Tokenizer(this.commonSeps.SPACE).getTokensFromString(result, new BasicArrayListD());

            gdGameInfo.layoutTotal = Integer.parseInt((String) resultPartList.get(0));

            final BasicArrayList externalLayoutsTotalAsStringList = new Tokenizer(this.commonSeps.COMMA).getTokensFromString((String) resultPartList.get(1), new BasicArrayListD());
            for (int index = 0; index < externalLayoutsTotalAsStringList.size(); index++) {
                gdGameInfo.externalLayoutsTotalPerLayoutPositionList.add(Integer.parseInt((String) externalLayoutsTotalAsStringList.get(index)));
            }

            // Each scene ends with a semicolon, including scenes without external layouts.
            final String groups = (String) resultPartList.get(2);
            int start = 0;
            for (int index = 0; index < gdGameInfo.layoutTotal; index++) {
                final int end = groups.indexOf(';', start);
                if (end < 0) {
                    throw new IllegalArgumentException("Missing external layout group for scene " + index);
                }
                final BasicArrayList indices = new BasicArrayListD();
                if (start < end) {
                    final BasicArrayList tokens = new Tokenizer(this.commonSeps.COMMA).getTokensFromString(groups.substring(start, end), new BasicArrayListD());
                    for (int item = 0; item < tokens.size(); item++) {
                        indices.add(Integer.parseInt((String) tokens.get(item)));
                    }
                }
                gdGameInfo.externalLayoutsIndexPerLayoutPositionList.add(indices);
                start = end + 1;
            }

            final BasicArrayList instanceTotalPerLayoutAsStringList = new Tokenizer(this.commonSeps.COMMA).getTokensFromString((String) resultPartList.get(3), new BasicArrayListD());
            for (int index = 0; index < instanceTotalPerLayoutAsStringList.size(); index++) {
                gdGameInfo.instanceTotalPerLayoutPositionList.add(Integer.parseInt((String) instanceTotalPerLayoutAsStringList.get(index)));
            }

            // With no external layouts the XSL ends in a space and there is no fifth token.
            if (resultPartList.size() > 4) {
                final BasicArrayList totals = new Tokenizer(this.commonSeps.COMMA).getTokensFromString((String) resultPartList.get(4), new BasicArrayListD());
                for (int index = 0; index < totals.size(); index++) {
                    gdGameInfo.instanceTotalPerExternalLayoutPositionList.add(Integer.parseInt((String) totals.get(index)));
                }
            }

            stringMaker.delete(0, stringMaker.length());
            this.logUtil.putF(stringMaker.append("result: ").append(result).toString(), this, this.commonStrings.PROCESS);

            stringMaker.delete(0, stringMaker.length());
            this.logUtil.putF(stringMaker.append("gdGameInfo: ").append(gdGameInfo.toString()).toString(), this, this.commonStrings.PROCESS);
            
            return gdGameInfo;

        } catch (Exception e)
        {
            this.logUtil.put("Is the game xml formatted when it is not we get an error from: gglobals.dVersion", this, this.commonStrings.PROCESS, e);
        }

        throw new RuntimeException();
    }

    public static void main(String[] args) throws Exception
    {
        DomDocumentHelper.init();
        GDPaths.init(args);
        new GDGenerateGDGameInfo().process();
    }

}
