/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2006 AllBinary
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
// package org.allbinary.media.graphics.geography.pathfinding
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PathFindingNodeCostInfoFactoryBase"
import "BasicGeographicMap"
import "GeographicMapCellPosition"
import "GeographicMapCellType"
import "RaceTrackGeographicMapCellType"

public class PathFindingNodeCostInfoFactory : PathFindingNodeCostInfoFactoryBase
{
public:
   PathFindingNodeCostInfoFactory jinit_PathFindingNodeCostInfoFactory_1(int max)
   {
      jinit_PathFindingNodeCostInfoFactoryBase_0();
      {
      }
      return this;
   }
   virtual void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
   {
   }
   virtual int64 getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
   {
        GeographicMapCellType geographicMapCellType;
        GeographicMapCellType geographicMapCellType2;
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType;
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType2;
        geographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition);
        geographicMapCellType2 = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
        raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(geographicMapCellType));
        raceTrackGeographicMapCellType2 = ((RaceTrackGeographicMapCellType)(geographicMapCellType2));
        return ((int64) raceTrackGeographicMapCellType.getTravelCost()) + ((int64) raceTrackGeographicMapCellType2.getTravelCost());
   }
};


void PathFindingNodeCostInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


