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
import "RaceTrackGeographicMapCellTypeFactory"
import "EmptyRaceRaceTrackGeographicMapCellTypeFactory"

public class NormalRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory
{
public:
   NormalRaceTrackGeographicMapCellTypeFactory jinit_NormalRaceTrackGeographicMapCellTypeFactory_0()
   {
      EmptyRaceRaceTrackGeographicMapCellTypeFactory jtemp1;
      jinit_RaceTrackGeographicMapCellTypeFactory_0();
      {
        jtemp1 = EmptyRaceRaceTrackGeographicMapCellTypeFactory_getInstance();
        this.EMPTY_CELL_TYPE = jtemp1.EMPTY_CELL_TYPE;
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
      }
      return this;
   }
};

NormalRaceTrackGeographicMapCellTypeFactory NormalRaceTrackGeographicMapCellTypeFactory_instanceC;

void NormalRaceTrackGeographicMapCellTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NormalRaceTrackGeographicMapCellTypeFactory_instanceC = (NormalRaceTrackGeographicMapCellTypeFactory { }).jinit_NormalRaceTrackGeographicMapCellTypeFactory_0();
}

NormalRaceTrackGeographicMapCellTypeFactory NormalRaceTrackGeographicMapCellTypeFactory_getInstance()
{
        return (NormalRaceTrackGeographicMapCellTypeFactory_jclinit(), NormalRaceTrackGeographicMapCellTypeFactory_instanceC);
}


