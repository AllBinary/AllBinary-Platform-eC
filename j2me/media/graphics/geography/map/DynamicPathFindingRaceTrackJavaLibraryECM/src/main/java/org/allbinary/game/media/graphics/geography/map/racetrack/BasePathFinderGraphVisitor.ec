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
import "PathFinderGraphVisitorBase"
import "BasicGeographicMap"
import "SimpleWeightedGraph"
import "BasicArrayList"
import "PathFindingNode"
import "GraphPath"
import "StringMaker"

public class BasePathFinderGraphVisitor : PathFinderGraphVisitorBase
{
public:
   BasicGeographicMap geographicMapInterface;
   int edgeMinimum;
   int minPathWeight;
   int maxPathWeight;
   BasePathFinderGraphVisitor jinit_BasePathFinderGraphVisitor_4(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
   {
      jinit_PathFinderGraphVisitorBase_0();
      {
        this.geographicMapInterface = geographicMapInterface;
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
      }
      return this;
   }
   virtual void visit_3_SimpleWeightedGraphBasicArrayListBasicArrayList(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
   {
   }
   virtual void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
   {
        { int index; for (index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode startPathFindingNode;
            startPathFindingNode = ((PathFindingNode)(startPathFindingNodeList.get_(index)));
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        } }
   }
   virtual bool isValid_1_GraphPath(GraphPath graphPath)
   {
        
        if (graphPath.getEdgeList().size() > this.edgeMinimum && graphPath.getWeight() < ((int64) this.maxPathWeight) && graphPath.getWeight() > ((int64) this.minPathWeight)) {
            return true;
        } else {
            return false;
        }
   }
   virtual JString getInvalidReason_1_GraphPath(GraphPath graphPath)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        if (graphPath.getEdgeList().size() < this.edgeMinimum) {
            
            stringBuffer.append(JR_concat(JR_ofString(JR_lit("Ignoring Small: ")), JR_ofInt(graphPath.getEdgeList().size())));
        }
        if (graphPath.getWeight() <= ((int64) this.minPathWeight)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_lit(" Low Weighted Path: ")), JR_ofLong(graphPath.getWeight())));
        }
        if (graphPath.getWeight() >= ((int64) this.maxPathWeight)) {
            stringBuffer.append(JR_concat(JR_ofString(JR_lit(" To High Weighted Path: ")), JR_ofLong(graphPath.getWeight())));
        }
        return stringBuffer.toString();
   }
};


void BasePathFinderGraphVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


