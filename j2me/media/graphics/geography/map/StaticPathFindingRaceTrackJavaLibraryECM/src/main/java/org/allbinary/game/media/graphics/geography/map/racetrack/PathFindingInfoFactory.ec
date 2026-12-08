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
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasePathFindingInfoFactory"
import "CommonStrings"
import "PreLogUtil"
import "PathFindingInfo"
import "PathFindingNodeCostInfoFactoryBase"
import "BasicArrayListS"
import "RaceTrackRoadsGeographicMapCellHistoryFactory"
import "BasicGeographicMap"

public class PathFindingInfoFactory : BasePathFindingInfoFactory
{
public:
   PathFindingInfoFactory jinit_PathFindingInfoFactory_0()
   {
      jinit_BasePathFindingInfoFactory_0();
      {
      }
      return this;
   }
   virtual PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int * * graphArray)
   {
      GeographicMapCellHistory jtemp1;
        CommonStrings commonStrings;
        PathFindingInfo pathFindingInfo;
        commonStrings = CommonStrings_getInstance();
        PreLogUtil_put(commonStrings.START, this, commonStrings.GET_INSTANCE);
        pathFindingInfo = (PathFindingInfo { }).jinit_PathFindingInfo_3((PathFindingNodeCostInfoFactoryBase { }).jinit_PathFindingNodeCostInfoFactoryBase_0(), (BasicArrayListS { }).jinit_BasicArrayListS_1(1), (BasicArrayListS { }).jinit_BasicArrayListS_1(1));
        jtemp1 = RaceTrackRoadsGeographicMapCellHistoryFactory_getInstance();
        jtemp1.init();
        this.init(geographicMapInterface, pathFindingInfo, (void *)(graphArray));
        return pathFindingInfo;
   }
};

PathFindingInfoFactory PathFindingInfoFactory_instance;

void PathFindingInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathFindingInfoFactory_instance = (PathFindingInfoFactory { }).jinit_PathFindingInfoFactory_0();
}

PathFindingInfoFactory PathFindingInfoFactory_getInstance()
{
        return (PathFindingInfoFactory_jclinit(), PathFindingInfoFactory_instance);
}


