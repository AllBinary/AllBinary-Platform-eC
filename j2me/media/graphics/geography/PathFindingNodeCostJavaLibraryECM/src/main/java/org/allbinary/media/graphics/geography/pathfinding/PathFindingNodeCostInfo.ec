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
import "PathFindingNodeCostInfoData"
import "StringMaker"
import "CommonLabels"

public class PathFindingNodeCostInfo : JObject
{
public:
   PathFindingNodeCostInfoData pathFindingNodeCostInfoData;
   int64 costFromStartP;
   int64 costToEndP;
   int64 totalCostP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Comparable") || JObject::jimplements(jname);
   }

   void jfields_PathFindingNodeCostInfo()
   {
    this.pathFindingNodeCostInfoData = PathFindingNodeCostInfoData_getInstance();
   }
   PathFindingNodeCostInfo jinit_PathFindingNodeCostInfo_2(int64 costFromStart, int64 costToGoal)
   {
      jinit_JObject_0();
      jfields_PathFindingNodeCostInfo();
      {
        this.costFromStartP = costFromStart;
        this.costToEndP = costToGoal;
        this.setCalculatedTotalCost();
      }
      return this;
   }
   virtual void setCostToEnd(int64 costToEnd)
   {
        this.costToEndP = costToEnd;
   }
   virtual void setTotalCost(int64 totalCost)
   {
        this.totalCostP = totalCost;
   }
   virtual void setCalculatedTotalCost()
   {
        this.totalCostP = this.costFromStartP + this.costToEndP;
        if (this.totalCostP > ((int64) this.pathFindingNodeCostInfoData.MAX_NODE_COST)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Max Cost Exceeded")));
        }
   }
   virtual void setCostFromStart(int64 cost)
   {
        this.costFromStartP = cost;
   }
   virtual void addCostFromStart(int64 cost)
   {
        this.costFromStartP += cost;
   }
   virtual int compareTo(PathFindingNodeCostInfo pathFindingNodeCostInfo)
   {
        if (this.totalCostP < pathFindingNodeCostInfo.totalCostP) {
            return -1;
        } else if (this.totalCostP > pathFindingNodeCostInfo.totalCostP) {
            return 1;
        }
        return 0;
   }
   virtual JString toString()
   {
      CommonLabels jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        stringBuffer.append(JR_getClass(this).getName());
        jtemp2 = CommonLabels_getInstance();
        stringBuffer.append(jtemp2.COLON_SEP);
        stringBuffer.append(JR_lit("CostFromStart: "));
        stringBuffer.appendlong(this.costFromStartP);
        stringBuffer.append(JR_lit(" CostToEnd: "));
        stringBuffer.appendlong(this.costToEndP);
        stringBuffer.append(JR_lit(" TotalCost: "));
        stringBuffer.appendlong(this.totalCostP);
        return stringBuffer.toString();
   }
};


void PathFindingNodeCostInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


