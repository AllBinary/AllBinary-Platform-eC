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
import "BasePathFinderGraphVisitor"
import "LogUtil"
import "BasicGeographicMap"
import "SimpleWeightedGraph"
import "BasicArrayList"
import "BasicGeographicMapCellPositionFactory"
import "AllBinaryTiledLayer"
import "PathFindingNode"
import "GeographicMapCellPosition"
import "CellPosition"
import "DefaultWeightedEdge"
import "RaceTrackGeographicMap"
import "CellPositionArray"
import "BasicGeographicMapUtil"
import "GraphPath"

public class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor
{
public:
   LogUtil logUtil;

   void jfields_PathFinderGraphHackVisitor()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PathFinderGraphHackVisitor jinit_PathFinderGraphHackVisitor_4(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
   {
      {
        jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight);
        jfields_PathFinderGraphHackVisitor();
      }
      return this;
   }
   virtual void visit_3_SimpleWeightedGraphBasicArrayListBasicArrayList(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
   {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
   }
   void fixStart(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList)
   {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        AllBinaryTiledLayer tiledLayer;
        geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        { int index; for (index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode startPathFindingNode;
            GeographicMapCellPosition geographicMapCellPosition;
            int column;
            int row;
            int nextRow;
            startPathFindingNode = ((PathFindingNode)(startPathFindingNodeList.get_(index)));
            geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
            column = geographicMapCellPosition.getColumn();
            row = geographicMapCellPosition.getRow();
            nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition geographicMapCellPositionNeighbor;
                geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.removeEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        } }
   }
   void fixEnd(SimpleWeightedGraph graph, BasicArrayList endPathFindingNodeList)
   {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        AllBinaryTiledLayer tiledLayer;
        geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        { int index; for (index = endPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode endPathFindingNode;
            GeographicMapCellPosition geographicMapCellPosition;
            int column;
            int row;
            int nextRow;
            endPathFindingNode = ((PathFindingNode)(endPathFindingNodeList.get_(index)));
            geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition;
            graph.addVertex(geographicMapCellPosition);
            column = geographicMapCellPosition.getColumn();
            row = geographicMapCellPosition.getRow();
            nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition geographicMapCellPositionNeighbor;
                geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.addEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        } }
   }
   void fixOverPassEdges(SimpleWeightedGraph graph)
   {
      RaceTrackData jtemp1;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        RaceTrackGeographicMap raceTrackGeographicMap;
        CellPosition * CellPositionArray;
        geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        raceTrackGeographicMap = ((RaceTrackGeographicMap)(this.geographicMapInterface));
        jtemp1 = raceTrackGeographicMap.getRaceTrackData();
        CellPositionArray = jtemp1.getOverPassGeographicMapCellPositionArray();
        { int index; for (index = JR_len(CellPositionArray) - 1; index >= 0; index--) {
            CellPosition overPassGeographicMapCellPosition;
            GeographicMapCellPosition underPassGeographicMapCellPosition;
            GeographicMapCellPosition rightUnderPassGeographicMapCellPosition;
            GeographicMapCellPosition leftUnderPassGeographicMapCellPosition;
            overPassGeographicMapCellPosition = CellPositionArray[index];
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Fixing Over Pass: ")), JR_ofInt(overPassGeographicMapCellPosition.getColumn()))), JR_ofString(JR_lit(", ")))), JR_ofInt(overPassGeographicMapCellPosition.getRow())), this, JR_lit("fixOverPassEdges"));
            underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() + 1, overPassGeographicMapCellPosition.getRow());
            leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() - 1, overPassGeographicMapCellPosition.getRow());
            graph.removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
            graph.addVertex(overPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
        } }
   }
   virtual void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
   {
      BasicGeographicMapUtil jtemp2;
        { int index; for (index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode endPathFindingNode;
            PathFindingNode startPathFindingNode;
            endPathFindingNode = ((PathFindingNode)(endPathFindingNodeList.get_(index)));
            startPathFindingNode = ((PathFindingNode)(startPathFindingNodeList.get_(index)));
            jtemp2 = BasicGeographicMapUtil_getInstance();
            if (jtemp2.isSameCellPosition(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)) {
                if (pathList.remove(endPathFindingNode.geographicMapCellPosition)) {
                    pathList.remove(startPathFindingNode.geographicMapCellPosition);
                    pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
                }
            }
        } }
        this.removeOverPassEdges(pathList);
   }
   void removeOverPassEdges(BasicArrayList pathList)
   {
      RaceTrackData jtemp3;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        RaceTrackGeographicMap raceTrackGeographicMap;
        CellPosition * CellPositionArray;
        geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        raceTrackGeographicMap = ((RaceTrackGeographicMap)(this.geographicMapInterface));
        jtemp3 = raceTrackGeographicMap.getRaceTrackData();
        CellPositionArray = jtemp3.getOverPassGeographicMapCellPositionArray();
        { int index; for (index = JR_len(CellPositionArray) - 1; index >= 0; index--) {
            CellPosition overPassGeographicMapCellPosition;
            GeographicMapCellPosition underPassGeographicMapCellPosition;
            int indexOf;
            overPassGeographicMapCellPosition = CellPositionArray[index];
            underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            indexOf = pathList.indexOf(overPassGeographicMapCellPosition);
            if (indexOf != -1) {
                pathList.set_(indexOf, underPassGeographicMapCellPosition);
            }
        } }
   }
   virtual bool isValid_1_GraphPath(GraphPath graphPath)
   {
      BasicArrayList jtemp4;
        jtemp4 = graphPath.getEdgeList();
        if (jtemp4.size() > this.edgeMinimum && graphPath.getWeight() < this.maxPathWeight && graphPath.getWeight() > this.minPathWeight) {
            return true;
        } else {
            return false;
        }
   }
};


void PathFinderGraphHackVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


