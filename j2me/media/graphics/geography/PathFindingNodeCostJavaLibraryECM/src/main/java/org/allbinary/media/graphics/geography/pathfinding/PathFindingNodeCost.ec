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
import "PathFindingNode"
import "CommonSeps"
import "PathFindingNodeCostInfo"
import "GeographicMapCellPosition"
import "StringMaker"
import "CommonLabels"

public class PathFindingNodeCost : PathFindingNode
{
public:
   CommonSeps commonSeps;
   PathFindingNodeCostInfo pathFindingNodeCostInfoP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Comparable") || PathFindingNode::jimplements(jname);
   }

   void jfields_PathFindingNodeCost()
   {
    this.commonSeps = CommonSeps_getInstance();
   }
   PathFindingNodeCost jinit_PathFindingNodeCost_3(JObject parent, GeographicMapCellPosition geographicMapCellPosition, PathFindingNodeCostInfo pathFindingNodeCostInfo)
   {
      {
        jinit_PathFindingNode_2(parent, geographicMapCellPosition);
        jfields_PathFindingNodeCost();
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
        if (this.geographicMapCellPosition == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No GeographicMapCellPosition")));
        }
        if (this.getPathFindingNodeCostInfo() == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No PathFindingNodeCostInfo")));
        }
      }
      return this;
   }
   virtual PathFindingNodeCostInfo getPathFindingNodeCostInfo()
   {
        return this.pathFindingNodeCostInfoP;
   }
   virtual void setPathFindingNodeCostInfo(PathFindingNodeCostInfo pathFindingNodeCostInfo)
   {
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
   }
   virtual int compareTo(PathFindingNodeCost pathFindingNodeCost)
   {
        return this.pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP);
   }
   virtual JString toString()
   {
      CommonLabels jtemp2;
      PathFindingNodeCostInfo jtemp3;
        StringMaker stringBuffer;
        PathFindingNode pathFindingNode;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        stringBuffer.append(JR_getClass(this).getName());
        jtemp2 = CommonLabels_getInstance();
        stringBuffer.append(jtemp2.COLON_SEP);
        jtemp3 = this.getPathFindingNodeCostInfo();
        stringBuffer.append(jtemp3.toString());
        stringBuffer.append(JR_lit(" Path: "));
        stringBuffer.append(this.geographicMapCellPosition.toString());
        pathFindingNode = ((PathFindingNode)(this.parent));
        while (pathFindingNode != null) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString());
            stringBuffer.append(this.commonSeps.SPACE);
            pathFindingNode = ((PathFindingNode)(pathFindingNode.parent));
        }
        return stringBuffer.toString();
   }
};

PathFindingNodeCost * * PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;

void PathFindingNodeCost_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = ((PathFindingNodeCost * *) JR_newArray2(sizeof(PathFindingNodeCost), 2, 0, 0));
}


