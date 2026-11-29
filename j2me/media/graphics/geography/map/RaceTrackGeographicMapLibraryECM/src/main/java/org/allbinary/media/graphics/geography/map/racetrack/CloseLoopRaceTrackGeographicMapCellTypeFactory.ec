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

public class CloseLoopRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory
{
public:
   CloseLoopRaceTrackGeographicMapCellTypeFactory jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0()
   {
      EmptyRaceRaceTrackGeographicMapCellTypeFactory jtemp1;
      jinit_RaceTrackGeographicMapCellTypeFactory_0();
      {
        jtemp1 = EmptyRaceRaceTrackGeographicMapCellTypeFactory_getInstance();
        this.EMPTY_CELL_TYPE = jtemp1.EMPTY_CELL_TYPE;
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        this.FINISH_LINE_ROAD_CELL_TYPE = this.START_LINE_ROAD_CELL_TYPE;
      }
      return this;
   }
};

CloseLoopRaceTrackGeographicMapCellTypeFactory CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceC;

void CloseLoopRaceTrackGeographicMapCellTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceC = (CloseLoopRaceTrackGeographicMapCellTypeFactory { }).jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0();
}

CloseLoopRaceTrackGeographicMapCellTypeFactory CloseLoopRaceTrackGeographicMapCellTypeFactory_getInstance()
{
        return (CloseLoopRaceTrackGeographicMapCellTypeFactory_jclinit(), CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceC);
}


