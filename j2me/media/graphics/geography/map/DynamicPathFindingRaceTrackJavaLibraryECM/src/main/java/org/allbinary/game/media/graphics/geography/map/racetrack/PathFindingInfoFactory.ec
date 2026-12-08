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
import "SimplePathFinderGraphVisitorFactory"
import "PathFindingInfo"
import "BasicGeographicMapGraph"
import "BasicGeographicMapPathFinder"
import "PathFinderGraphVisitorFactoryBase"
import "CommonStrings"
import "PreLogUtil"
import "PathFindingNodeCostInfoFactory"
import "BasicArrayListS"
import "RaceTrackRoadsGeographicMapCellHistoryFactory"
import "BasicGeographicMap"
import "BasicGeographicMapCellPositionFactory"
import "GeographicMapCellTypeFactory"
import "GeographicMapCellType"
import "RaceTrackGeographicMapCellType"
import "AllBinaryTiledLayer"
import "PathFindingNodeCostInfoFactoryBase"
import "BasicGeographicMapUtil"
import "GeographicMapCellPosition"

public class PathFindingInfoFactory : BasePathFindingInfoFactory
{
public:
   int MAX_DIRECTIONS;
   PathFindingInfo pathFindingInfo;
   BasicGeographicMapGraph basicGeographicMapGraph;
   BasicGeographicMapPathFinder basicGeographicMapPathFinder;
   PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface;

   void jfields_PathFindingInfoFactory()
   {
    this.MAX_DIRECTIONS = 4;
   }
   PathFindingInfoFactory jinit_PathFindingInfoFactory_2(PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface, int max)
   {
      jinit_BasePathFindingInfoFactory_0();
      jfields_PathFindingInfoFactory();
      {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        PreLogUtil_put(JR_lit("Using Dynamic Path Finding"), this, commonStrings.GET_INSTANCE);
        this.basicGeographicMapPathFinder = (BasicGeographicMapPathFinder { }).jinit_BasicGeographicMapPathFinder_1(max);
        this.pathFindingInfo = (PathFindingInfo { }).jinit_PathFindingInfo_3((PathFindingNodeCostInfoFactory { }).jinit_PathFindingNodeCostInfoFactory_1(max), (BasicArrayListS { }).jinit_BasicArrayListS_1(1), (BasicArrayListS { }).jinit_BasicArrayListS_1(1));
        this.basicGeographicMapGraph = (BasicGeographicMapGraph { }).jinit_BasicGeographicMapGraph_1(((PathFindingNodeCostInfoFactory)(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface())));
        this.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface;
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
        this.basicGeographicMapPathFinder.init(geographicMapInterface, this.basicGeographicMapGraph, this.pathFinderGraphVisitorFactoryInterface.getInstance1(geographicMapInterface));
        pathFindingInfo.setPathFinder(this.basicGeographicMapPathFinder);
        return pathFindingInfo;
   }
   virtual void init(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int * * mapArray)
   {
        BasePathFindingInfoFactory::init(geographicMapInterface, pathFindingInfo, (void *)(mapArray));
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, (void *)(mapArray));
   }
   void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int * * mapArray, GeographicMapCellPosition cellPosition)
   {
      GeographicMapCellTypeFactory jtemp2;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        int cellTypeId;
        GeographicMapCellType geographicMapCellType;
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType;
        AllBinaryTiledLayer allBinaryTiledLayer;
        PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface;
        BasicGeographicMapUtil basicGeographicMapUtil;
        int row;
        int column;
        GeographicMapCellPosition goingToGeographicMapCellPosition;
        int costFromStart;
        int costToEnd;
        geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        cellTypeId = mapArray[cellPosition.getRow()][cellPosition.getColumn()];
        jtemp2 = GeographicMapCellTypeFactory_getInstance();
        geographicMapCellType = jtemp2.get_(geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId));
        raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(geographicMapCellType));
        allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        pathFindingNodeCostInfoFactoryInterface = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface();
        basicGeographicMapUtil = BasicGeographicMapUtil_getInstance();
        row = 0;
        column = 0;
        goingToGeographicMapCellPosition = null;
        costFromStart = 0;
        costToEnd = 0;
        { int index; for (index = 0; index < this.MAX_DIRECTIONS; index++) {
            row = basicGeographicMapUtil.getBorderingRow(index, cellPosition);
            column = basicGeographicMapUtil.getBorderingColumn(index, cellPosition);
            if (row < allBinaryTiledLayer.getRows() && column < allBinaryTiledLayer.getColumns() && row >= 0 && column >= 0) {
                goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                costFromStart = raceTrackGeographicMapCellType.getTravelCost();
                costToEnd = costFromStart;
                pathFindingNodeCostInfoFactoryInterface.create(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd);
            }
        } }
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

PathFindingInfoFactory PathFindingInfoFactory_instance = null;

void PathFindingInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

PathFindingInfoFactory PathFindingInfoFactory_getInstance()
{
        return PathFindingInfoFactory_instance;
}

void PathFindingInfoFactory_initMax(int max)
{
        PathFindingInfoFactory_instance = (PathFindingInfoFactory { }).jinit_PathFindingInfoFactory_2((SimplePathFinderGraphVisitorFactory { }).jinit_SimplePathFinderGraphVisitorFactory_3(1, 1, Integer_MAX_VALUE), max);
}


