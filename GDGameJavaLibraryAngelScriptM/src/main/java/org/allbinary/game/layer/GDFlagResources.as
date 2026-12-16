/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

class GDFlagResources : FlagGameResources
{
    

    GDFlagResources@ jinit_GDFlagResources()
    {
        this.jinit_FlagGameResources();
        string ROOT = "/gd_flag";
        string SMALL = "_64_by_64.png";
        string MEDIUM = SMALL;
        string SIZE_FOUR = SMALL;
        string SIZE_FIVE = SMALL;
        string SIZE_SIX = SMALL;
        string[]@ SIZE = array<string> = {SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX};
        FlagGameResources::init(ROOT, SIZE);
        this.NAME = "Player Waypoint";
        return this;
    }
}

namespace GDFlagResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = NullUtil::getInstance().NULL_OBJECT;
    }

    JObject@ jcell_instance;
    JObject@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(JObject@ value) property { jclinit(); @jcell_instance = value; }
    

    FlagGameResources@ getInstance()
    {
        if (GDFlagResources::instance is NullUtil::getInstance().NULL_OBJECT) {
            @GDFlagResources::instance = GDFlagResources().jinit_GDFlagResources();
        }
        return cast<GDFlagResources>(GDFlagResources::instance);
    }
}

