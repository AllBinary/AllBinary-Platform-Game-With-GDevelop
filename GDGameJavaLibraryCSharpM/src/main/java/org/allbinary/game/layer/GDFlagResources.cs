/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using FlagGameResources = org.allbinary.game.layer.waypoint.FlagGameResources;
using NullUtil = org.allbinary.logic.NullUtil;

namespace org.allbinary.game.layer;

public class GDFlagResources : FlagGameResources
{
    private static object instance = NullUtil.getInstance().NULL_OBJECT;
    public static FlagGameResources getInstance()
    {
        if (GDFlagResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GDFlagResources.instance = new GDFlagResources();
        }
        return ((GDFlagResources) GDFlagResources.instance);
    }

    private GDFlagResources()
    {
        string ROOT = "/gd_flag";
        string SMALL = "_64_by_64.png";
        string MEDIUM = SMALL;
        string SIZE_FOUR = SMALL;
        string SIZE_FIVE = SMALL;
        string SIZE_SIX = SMALL;
        string[] SIZE = new string[] { SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX };
        base.init(ROOT, SIZE);
        this.NAME = "Player Waypoint";
    }

}

