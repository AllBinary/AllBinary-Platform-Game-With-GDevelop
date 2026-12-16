/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_GDFlagResources;

import jall;
static import org_allbinary_game_layer_waypoint_FlagGameResources;
static import org_allbinary_logic_NullUtil;

class GDFlagResources : org_allbinary_game_layer_waypoint_FlagGameResources.FlagGameResources
{
    alias FlagGameResources = org_allbinary_game_layer_waypoint_FlagGameResources.FlagGameResources;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = jboxAny(NullUtil.getInstance().NULL_OBJECT);
}
    

    static FlagGameResources getInstance()
    {
        if (GDFlagResources.instance is NullUtil.getInstance().NULL_OBJECT) {
            GDFlagResources.instance = new GDFlagResources();
        }
        return jcast!(GDFlagResources)(GDFlagResources.instance);
    }
    

    this()
    {
        string ROOT = "/gd_flag";
        string SMALL = "_64_by_64.png";
        string MEDIUM = SMALL;
        string SIZE_FOUR = SMALL;
        string SIZE_FIVE = SMALL;
        string SIZE_SIX = SMALL;
        string[] SIZE = jtyped(cast(string[])[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]);
        super.init_(ROOT, SIZE);
        this.NAME = "Player Waypoint";
    }
}

