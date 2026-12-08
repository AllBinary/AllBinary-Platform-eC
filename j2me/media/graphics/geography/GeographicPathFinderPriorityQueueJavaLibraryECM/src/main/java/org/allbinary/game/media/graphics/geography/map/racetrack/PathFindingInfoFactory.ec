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
import "PathFindingInfo"
import "PathFinder"
import "PathFindingNodeCostInfoFactory"
import "BasicArrayListS"
import "RaceTrackRoadsGeographicMapCellHistoryFactory"
import "BasicGeographicMap"
import "GeographicMapCellPosition"
import "BasicGeographicMapCellPositionFactory"
import "AllBinaryTiledLayer"

//1.4.2
public class PathFindingInfoFactory : BasePathFindingInfoFactory
{
public:
   PathFindingInfo pathFindingInfo;
   PathFinder pathFinder;
   PathFindingInfoFactory jinit_PathFindingInfoFactory_0()
   {
      jinit_BasePathFindingInfoFactory_0();
      {
        this.pathFindingInfo = (PathFindingInfo { }).jinit_PathFindingInfo_3((PathFindingNodeCostInfoFactory { }).jinit_PathFindingNodeCostInfoFactory_1(PathFindingInfoFactory_MAX), (BasicArrayListS { }).jinit_BasicArrayListS_1(1), (BasicArrayListS { }).jinit_BasicArrayListS_1(1));
        this.pathFinder = (PathFinder { }).jinit_PathFinder_0();
      }
      return this;
   }
   virtual PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int * * mapArray)
   {
      GeographicMapCellHistory jtemp1;
        PathFindingInfo pathFindingInfo;
        pathFindingInfo = (PathFindingInfo { }).jinit_PathFindingInfo_3(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), (BasicArrayListS { }).jinit_BasicArrayListS_1(1), (BasicArrayListS { }).jinit_BasicArrayListS_1(1));
        jtemp1 = RaceTrackRoadsGeographicMapCellHistoryFactory_getInstance();
        jtemp1.init();
        this.init(geographicMapInterface, pathFindingInfo, (void *)(mapArray));
        this.pathFinder.init(geographicMapInterface);
        pathFindingInfo.setPathFinder(this.pathFinder);
        return pathFindingInfo;
   }
   virtual void init(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int * * mapArray)
   {
        BasePathFindingInfoFactory::init(geographicMapInterface, pathFindingInfo, (void *)(mapArray));
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, (void *)(mapArray));
   }
   void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int * * mapArray, GeographicMapCellPosition cellPosition)
   {
   }
   void buildPathFindingNodes(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int * * mapArray)
   {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        AllBinaryTiledLayer allBinaryTiledLayer;
        int totalColumns;
        int totalRows;
        geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        totalColumns = allBinaryTiledLayer.getColumns();
        totalRows = allBinaryTiledLayer.getRows();
        { int column; for (column = 0; column < totalColumns; column++) {
            { int row; for (row = 0; row < totalRows; row++) {
                this.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, (void *)(mapArray), geographicMapCellPositionFactory.getAt(column, row));
            } }
        } }
   }
};

PathFindingInfoFactory PathFindingInfoFactory_instance;
int PathFindingInfoFactory_MAX = 32768;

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

void PathFindingInfoFactory_initMax(int max)
{
        PathFindingInfoFactory_MAX = max;
}


