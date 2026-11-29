/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellHistory"

public class RaceTrackRoadsGeographicMapCellHistoryFactory : JObject
{
public:
   RaceTrackRoadsGeographicMapCellHistoryFactory jinit_RaceTrackRoadsGeographicMapCellHistoryFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

GeographicMapCellHistory RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistory;

void RaceTrackRoadsGeographicMapCellHistoryFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistory = (GeographicMapCellHistory { }).jinit_GeographicMapCellHistory_0();
}

GeographicMapCellHistory RaceTrackRoadsGeographicMapCellHistoryFactory_getInstance()
{
        return (RaceTrackRoadsGeographicMapCellHistoryFactory_jclinit(), RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistory);
}


