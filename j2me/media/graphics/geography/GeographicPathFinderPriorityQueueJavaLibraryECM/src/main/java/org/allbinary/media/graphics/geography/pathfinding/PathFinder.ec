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
// package org.allbinary.media.graphics.geography.pathfinding
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicPathFinderBase"
import "LogUtil"
import "BasicArrayListUtil"
import "MathUtil"
import "ABPriorityQueue"
import "PathFindingNodeCost"
import "ABHashSet"
import "NullUtil"
import "AllBinaryTiledLayer"
import "BasicGeographicMapCellPositionFactory"
import "GeographicMapCellType"
import "RaceTrackGeographicMapCellType"
import "PathFindingNodeCostInfo"
import "BasicGeographicMap"
import "PathFindingNode"
import "CommonStrings"
import "BasicArrayList"
import "MultipassState"
import "BasicArrayListD"
import "GeographicMapCellPosition"

public class PathFinder : GeographicPathFinderBase
{
public:
   LogUtil logUtil;
   BasicArrayListUtil basicArrayListUtil;
   MathUtil mathUtil;
   ABPriorityQueue openPriorityQueue;
   ABHashSet closedSet;
   JObject geographicMapInterface;
   PathFindingNodeCost * * costArray;

   void jfields_PathFinder()
   {
      NullUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
    this.mathUtil = MathUtil_getInstance();
    this.openPriorityQueue = (ABPriorityQueue { }).jinit_ABPriorityQueue_0();
    this.closedSet = (ABHashSet { }).jinit_ABHashSet_0();
    jtemp1 = NullUtil_getInstance();
    this.geographicMapInterface = jtemp1.NULL_OBJECT;
    this.costArray = (PathFindingNodeCost_jclinit(), PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY);
   }

   PathFinder jinit_PathFinder_0()
   {
      jinit_GeographicPathFinderBase_0();
      jfields_PathFinder();
      return this;
   }
   virtual void init(BasicGeographicMap geographicMapInterface)
   {
      NullUtil jtemp2;
        AllBinaryTiledLayer tiledLayer;
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory;
        PathFindingNodeCost node;
        int sizeX;
        int sizeY;
        this.geographicMapInterface = geographicMapInterface;
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.costArray = ((PathFindingNodeCost * *) JR_newArray2(sizeof(PathFindingNodeCost), 2, tiledLayer.getColumns(), tiledLayer.getRows()));
        basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        node = null;
        sizeX = JR_len(this.costArray);
        sizeY = JR_len(this.costArray[JR_index((void *)(this.costArray), 0)]);
        { int column; for (column = 0; column < sizeX; column++) {
            { int row; for (row = 0; row < sizeY; row++) {
                GeographicMapCellType geographicMapCellType;
                RaceTrackGeographicMapCellType raceTrackGeographicMapCellType;
                geographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory.getAt(column, row));
                raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(geographicMapCellType));
                jtemp2 = NullUtil_getInstance();
                node = (PathFindingNodeCost { }).jinit_PathFindingNodeCost_3(jtemp2.NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt(column, row), (PathFindingNodeCostInfo { }).jinit_PathFindingNodeCostInfo_2(((int64) raceTrackGeographicMapCellType.getTravelCost()), ((int64) (-1))));
                this.costArray[JR_index((void *)(this.costArray), column)][row] = node;
            } }
        } }
   }
   virtual BasicArrayList searchTotalPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { BasicArrayList jreturnValue = this.search(((PathFindingNode)(startPathFindingNodeList.get_(0))), ((PathFindingNode)(endPathFindingNodeList.get_(0)))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("search"), e);
            return this.basicArrayListUtil.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList searchTotalPathN(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths, MultipassState multipassState)
   {
        if (multipassState.step == 0) {
            multipassState.step++;
        } else if (multipassState.step == 1) {
            this.searchStart(((PathFindingNode)(startPathFindingNodeList.get_(0))), ((PathFindingNode)(endPathFindingNodeList.get_(0))), multipassState);
        } else if (multipassState.step == 2) {
            return this.searchN(((PathFindingNode)(startPathFindingNodeList.get_(0))), ((PathFindingNode)(endPathFindingNodeList.get_(0))), multipassState);
        }
        return this.basicArrayListUtil.getImmutableInstance();
   }
   virtual BasicArrayList search(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode)
   {
        BasicArrayList list;
        BasicArrayList pathList;
        list = this.findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition);
        pathList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        pathList.add(list);
        return pathList;
   }
   virtual void searchStart(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState)
   {
        this.findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
   }
   virtual BasicArrayList searchN(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState)
   {
        BasicArrayList list;
        BasicArrayList pathList;
        list = this.findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
        if (list == null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        pathList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        pathList.add(list);
        multipassState.iteration = 0;
        multipassState.step = 0;
        return pathList;
   }
   virtual BasicArrayList findPath(GeographicMapCellPosition start, GeographicMapCellPosition target)
   {
        int64 discoveryCalculation;
        PathFindingNodeCost node;
        int targetColumn;
        int targetRow;
        int sizeX;
        int sizeY;
        PathFindingNodeCost startNode;
        BasicGeographicMap geographicMapInterface;
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory;
        AllBinaryTiledLayer allBinaryTiledLayer;
        PathFindingNodeCost targetNode;
        PathFindingNodeCost current;
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        discoveryCalculation = 0;
        node = null;
        targetColumn = target.getColumn();
        targetRow = target.getRow();
        sizeX = JR_len(this.costArray);
        sizeY = JR_len(this.costArray[JR_index((void *)(this.costArray), 0)]);
        { int column; for (column = 0; column < sizeX; column++) {
            { int row; for (row = 0; row < sizeY; row++) {
                discoveryCalculation = ((int64) this.mathUtil.abs(column - targetColumn)) + ((int64) this.mathUtil.abs(row - targetRow));
                node = this.costArray[JR_index((void *)(this.costArray), column)][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0LL;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            } }
        } }
        startNode = this.costArray[JR_index((void *)(this.costArray), start.getColumn())][start.getRow()];
        this.openPriorityQueue.add(startNode);
        geographicMapInterface = ((BasicGeographicMap)(this.geographicMapInterface));
        basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        targetNode = this.costArray[JR_index((void *)(this.costArray), target.getColumn())][target.getRow()];
        current = null;
        do {
            PathFindingNodeCost neighbor;
            PathFindingNodeCostInfo neighborInfo;
            int64 calculatedCost;
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            neighbor = null;
            neighborInfo = null;
            calculatedCost = 0;
            { int column; for (column = current.geographicMapCellPosition.getColumn() - 1; column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                { int row; for (row = current.geographicMapCellPosition.getRow() - 1; row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        neighbor = this.costArray[JR_index((void *)(this.costArray), column)][row];
                        if (this.closedSet.contains(neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!this.openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                } }
            } }
        } while (!this.openPriorityQueue.isEmpty());
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void findPathStart(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState)
   {
        int64 discoveryCalculation;
        PathFindingNodeCost node;
        int targetColumn;
        int targetRow;
        int sizeX;
        int sizeY;
        PathFindingNodeCost startNode;
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        discoveryCalculation = 0;
        node = null;
        targetColumn = target.getColumn();
        targetRow = target.getRow();
        sizeX = JR_len(this.costArray);
        sizeY = JR_len(this.costArray[JR_index((void *)(this.costArray), 0)]);
        { int column; for (column = 0; column < sizeX; column++) {
            { int row; for (row = 0; row < sizeY; row++) {
                discoveryCalculation = ((int64) this.mathUtil.abs(column - targetColumn)) + ((int64) this.mathUtil.abs(row - targetRow));
                node = this.costArray[JR_index((void *)(this.costArray), column)][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0LL;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            } }
        } }
        startNode = this.costArray[JR_index((void *)(this.costArray), start.getColumn())][start.getRow()];
        this.openPriorityQueue.add(startNode);
        multipassState.step++;
   }
   virtual BasicArrayList findPathEnd(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState)
   {
        BasicGeographicMap geographicMapInterface;
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory;
        AllBinaryTiledLayer allBinaryTiledLayer;
        PathFindingNodeCost targetNode;
        PathFindingNodeCost current;
        int total;
        geographicMapInterface = ((BasicGeographicMap)(this.geographicMapInterface));
        basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        targetNode = this.costArray[JR_index((void *)(this.costArray), target.getColumn())][target.getRow()];
        current = null;
        total = 0;
        do {
            PathFindingNodeCost neighbor;
            PathFindingNodeCostInfo neighborInfo;
            int64 calculatedCost;
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            neighbor = null;
            neighborInfo = null;
            calculatedCost = 0;
            { int column; for (column = current.geographicMapCellPosition.getColumn() - 1; column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                { int row; for (row = current.geographicMapCellPosition.getRow() - 1; row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        neighbor = this.costArray[JR_index((void *)(this.costArray), column)][row];
                        if (this.closedSet.contains(neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!this.openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                } }
            } }
            total++;
            if (total > 10) {
                return this.basicArrayListUtil.getImmutableInstance();
            }
        } while (!this.openPriorityQueue.isEmpty());
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   BasicArrayList extractPath(GeographicMapCellPosition start, PathFindingNodeCost current)
   {
      NullUtil jtemp3;
        BasicArrayList path;
        path = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp3 = NullUtil_getInstance();
        while (current.parent != jtemp3.NULL_OBJECT) {
            path.add(current.geographicMapCellPosition);
            current = ((PathFindingNodeCost)(current.parent));
        }
        path.add(start);
        this.basicArrayListUtil.reverse(path);
        return path;
   }
};


void PathFinder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


