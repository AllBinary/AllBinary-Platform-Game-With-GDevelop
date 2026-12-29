package org.allbinary.gdevelop.loader;

import org.json.JSONArray;
import org.json.JSONObject;

/** Native dispatch for the authored AirHockeyUI extension. The scene still owns match rules and input. */
final class GDScene3DHockey {
    private GDScene3DHockey() {}

    private static String number(final JSONArray fields,final int index) {
        return GDScene3DFrameCode.expression(fields.getString(index));
    }

    private static String text(final JSONArray fields,final int index) {
        return GDScene3DFrameCode.textExpression(fields.getString(index));
    }

    private static String caption(final String key,final String value) {
        return "this.labels.get("+JSONObject.quote(key)+").update("+value+")";
    }

    private static String parts(final String prefix,final boolean shown,final String... names) {
        final StringBuilder output=new StringBuilder();
        for (final String name : names) {
            output.append("this.visible(").append(prefix).append("+").append(JSONObject.quote(name)).append(",").append(shown).append("); ");
        }
        return output.toString();
    }

    static String tiles(final boolean shown) {
        return "for (final GDSceneBody tile : this.pieces) { if (tile.name.equals(\"UI_CountryTile\")) { "
                +GDScene3DHockey.parts("tile.text(\"$prefix\")",shown,"Flag","Code","SelectedFrame","OpponentFrame","Button")
                +" } }";
    }

    static String options() {
        final StringBuilder code=new StringBuilder("        if (this.variable(\"$options\")!=0) {\n");
        for (final String key : new String[]{"Volume","Sensitivity"}) {
            final String quantity=key.equals("Volume")?"$volume":"$sensitivity";
            final int step=key.equals("Volume")?10:1;
            final int min=key.equals("Volume")?0:1;
            for (final int delta : new int[]{-step,step}) {
                code.append("            if (this.clickName.equals(\"UI_OptionsModal#").append(key).append(delta>0?"Up":"Down")
                        .append("Button\")) { this.numbers.put(\"").append(quantity).append("\",Math.max(").append(min)
                        .append(",Math.min(").append(step*10).append(",this.variable(\"").append(quantity).append("\")+(").append(delta).append(")))); }\n");
            }
            code.append("            ").append(GDScene3DHockey.caption("UI_OptionsModal#"+key+"Value","this.displayNumber(this.variable(\""+quantity+"\"))"
                    +(key.equals("Volume")?"+\"%\"":""))).append(";\n");
        }
        return code.append("            if (this.clickName.equals(\"UI_OptionsModal#CloseButton\")) { this.numbers.put(\"$options\",0.0); }\n        }\n").toString();
    }

    static String action(final String operation,final JSONArray p) {
        final String id=p.getString(0)+"#";
        final String prefix=JSONObject.quote(id);
        final String tile="this.first("+JSONObject.quote(p.getString(0))+")";
        final String key=tile+".text(\"$prefix\")";
        switch (operation) {
            case "AirHockeyUI::UI_CountryTile::SetCountry":
                return tile+".variables.put(\"Index\",(double)("+GDScene3DHockey.number(p,3)+")); this.controlFrame("+key+"+\"Flag\","
                        +GDScene3DHockey.text(p,1)+"); this.labels.get("+key+"+\"Code\").update("+GDScene3DHockey.text(p,2)+")";
            case "AirHockeyUI::UI_CountryTile::SetHighlight":
                final String mode=GDScene3DHockey.text(p,1);
                return "this.visible("+key+"+\"SelectedFrame\",\"Player\".equals("+mode+")); this.visible("+key+"+\"OpponentFrame\",\"Opponent\".equals("+mode+"))";
            case "AirHockeyUI::UI_CountryTile::SetClickable":
                return "for (final GDSceneBody tile : this.pieces) { if (tile.name.equals("+JSONObject.quote(p.getString(0))
                        +")) { this.activatePanel(tile.text(\"$prefix\")+\"Button\","+"yes".equals(p.getString(1))+"); } }";
            case "AirHockeyUI::UI_OptionsModal::Open":
                return "this.numbers.put(\"$options\",1.0); this.numbers.put(\"$volume\","+GDScene3DHockey.number(p,1)
                        +"); this.numbers.put(\"$sensitivity\","+GDScene3DHockey.number(p,2)+")";
            case "AirHockeyUI::UI_OptionsModal::Close":
                return "this.numbers.put(\"$options\",0.0)";
            case "AirHockeyUI::UI_OptionsModal::SetBackButtonVisible":
                return "this.visible("+prefix+"+\"BackButton\","+"yes".equals(p.getString(1))+")";
            case "AirHockeyUI::UI_Announcement::ShowMessage":
                return "this.numbers.put(\"$showing\",1.0); "+GDScene3DHockey.caption(id+"Label",GDScene3DHockey.text(p,1))+"; this.visible("+prefix+"+\"Label\",true)";
            case "AirHockeyUI::UI_Announcement::HideMessage":
                return "this.numbers.put(\"$showing\",0.0); this.visible("+prefix+"+\"Label\",false)";
            case "AirHockeyUI::UI_ResultMenu::Open":
                return GDScene3DHockey.parts(prefix,true,"Panel","Title","FinalScore","ReplayButton")
                        +GDScene3DHockey.caption(id+"Title",GDScene3DHockey.text(p,1))+"; "+GDScene3DHockey.caption(id+"FinalScore",GDScene3DHockey.text(p,2));
            case "AirHockeyUI::UI_Scoreboard::SetTeams":
                return "this.controlFrame("+prefix+"+\"LeftFlag\","+GDScene3DHockey.text(p,1)+"); this.controlFrame("+prefix+"+\"RightFlag\","+GDScene3DHockey.text(p,3)+"); "
                        +GDScene3DHockey.caption(id+"LeftName",GDScene3DHockey.text(p,2))+"; "+GDScene3DHockey.caption(id+"RightName",GDScene3DHockey.text(p,4));
            case "AirHockeyUI::UI_Scoreboard::SetScore":
                return GDScene3DHockey.caption(id+"Score","this.displayNumber("+GDScene3DHockey.number(p,1)+")+\" - \"+this.displayNumber("+GDScene3DHockey.number(p,2)+")");
            case "AirHockeyUI::UI_Scoreboard::SetClock":
                return "{ final int whole=(int)Math.ceil(Math.max(0,"+GDScene3DHockey.number(p,2)+")); "
                        +GDScene3DHockey.caption(id+"Period",GDScene3DHockey.text(p,1)+"+\" \"+(whole/60)+\":\"+String.valueOf(100+whole%60).substring(1)")+"; }";
            case "AirHockeyUI::UI_Scoreboard::SetIntroSlide":
                return "{ final double progress="+GDScene3DHockey.number(p,1)+"; final double shift=1400*Math.pow(1-progress,3); "
                        +"this.moveControl("+prefix+"+\"Left\",this.labels.values(),\"$leftSlide\",-shift,true); "
                        +"this.moveControl("+prefix+"+\"Right\",this.labels.values(),\"$rightSlide\",shift,true); "
                        +"this.opacity("+prefix+"+\"Frame\",255*progress); }";
            default: throw new IllegalArgumentException(operation);
        }
    }
}
