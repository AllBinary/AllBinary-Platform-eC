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
import "CommonStrings"
import "RaceTrackGeographicMapCellType"
import "PathFindingNodeCostInfoData"

public class EmptyRaceRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory
{
public:
   EmptyRaceRaceTrackGeographicMapCellTypeFactory jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0()
   {
      PathFindingNodeCostInfoData jtemp1;
      jinit_RaceTrackGeographicMapCellTypeFactory_0();
      {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        jtemp1 = PathFindingNodeCostInfoData_getInstance();
        this.EMPTY_CELL_TYPE = (RaceTrackGeographicMapCellType { }).jinit_RaceTrackGeographicMapCellType_4(commonStrings.EMPTY, 0, jtemp1.MAX_NODE_COST, 1);
        this.EASY_CELL_TYPE = (RaceTrackGeographicMapCellType { }).jinit_RaceTrackGeographicMapCellType_4(JR_lit("Easy"), 19, 1, 0);
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
      }
      return this;
   }
};

EmptyRaceRaceTrackGeographicMapCellTypeFactory EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceC;

void EmptyRaceRaceTrackGeographicMapCellTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceC = (EmptyRaceRaceTrackGeographicMapCellTypeFactory { }).jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0();
}

EmptyRaceRaceTrackGeographicMapCellTypeFactory EmptyRaceRaceTrackGeographicMapCellTypeFactory_getInstance()
{
        return (EmptyRaceRaceTrackGeographicMapCellTypeFactory_jclinit(), EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceC);
}


