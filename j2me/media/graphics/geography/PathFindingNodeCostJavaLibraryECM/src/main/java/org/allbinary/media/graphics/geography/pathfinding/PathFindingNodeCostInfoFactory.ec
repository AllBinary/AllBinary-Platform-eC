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
import "PathFindingNodeCostInfo"
import "BasicGeographicMap"
import "GeographicMapCellPosition"

public class PathFindingNodeCostInfoFactory : PathFindingNodeCostInfoFactoryBase
{
public:
   PathFindingNodeCostInfo * * pathFindingNodeCostInfoAdjacencyList;
   PathFindingNodeCostInfoFactory jinit_PathFindingNodeCostInfoFactory_1(int max)
   {
      jinit_PathFindingNodeCostInfoFactoryBase_0();
      {
        this.pathFindingNodeCostInfoAdjacencyList = ((PathFindingNodeCostInfo * *) JR_newArray2(sizeof(PathFindingNodeCostInfo), 2, max, max));
      }
      return this;
   }
   virtual void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
   {
        this.getInstance4(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd);
   }
   virtual PathFindingNodeCostInfo getInstance4(GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
   {
        PathFindingNodeCostInfo pathFindingNodeCostInfo;
        pathFindingNodeCostInfo = this.getInstance2(goingToGeographicMapCellPosition, geographicMapCellPosition);
        if (pathFindingNodeCostInfo == null) {
            pathFindingNodeCostInfo = (PathFindingNodeCostInfo { }).jinit_PathFindingNodeCostInfo_2(costFromStart, costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
            this.pathFindingNodeCostInfoAdjacencyList[JR_index((void *)(this.pathFindingNodeCostInfoAdjacencyList), geographicMapCellPosition.getId())][goingToGeographicMapCellPosition.getId()] = pathFindingNodeCostInfo;
        } else {
            pathFindingNodeCostInfo.setCostFromStart(costFromStart);
            pathFindingNodeCostInfo.setCostToEnd(costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
        }
        return pathFindingNodeCostInfo;
   }
   virtual PathFindingNodeCostInfo getInstance2(GeographicMapCellPosition goingToFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
   {
        return this.pathFindingNodeCostInfoAdjacencyList[JR_index((void *)(this.pathFindingNodeCostInfoAdjacencyList), geographicMapCellPosition.getId())][goingToFromGeographicMapCellPosition.getId()];
   }
   virtual int64 getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
   {
      PathFindingNodeCostInfo jtemp1;
        jtemp1 = this.getInstance2(comingFromGeographicMapCellPosition, geographicMapCellPosition);
        return jtemp1.totalCostP;
   }
};


void PathFindingNodeCostInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


