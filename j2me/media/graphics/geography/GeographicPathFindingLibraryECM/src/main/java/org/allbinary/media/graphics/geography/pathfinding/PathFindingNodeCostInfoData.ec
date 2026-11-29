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

public class PathFindingNodeCostInfoData : JObject
{
public:
   int MAX_TOTAL_COST;
   int MAX_NODE_COST;

   void jfields_PathFindingNodeCostInfoData()
   {
    this.MAX_TOTAL_COST = (Integer_jclinit(), Integer_MAX_VALUE);
    this.MAX_NODE_COST = (Integer_jclinit(), Integer_MAX_VALUE) / 10000;
   }
   PathFindingNodeCostInfoData jinit_PathFindingNodeCostInfoData_0()
   {
      jinit_JObject_0();
      jfields_PathFindingNodeCostInfoData();
      {
      }
      return this;
   }
};

PathFindingNodeCostInfoData PathFindingNodeCostInfoData_instance;

void PathFindingNodeCostInfoData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathFindingNodeCostInfoData_instance = (PathFindingNodeCostInfoData { }).jinit_PathFindingNodeCostInfoData_0();
}

PathFindingNodeCostInfoData PathFindingNodeCostInfoData_getInstance()
{
        return (PathFindingNodeCostInfoData_jclinit(), PathFindingNodeCostInfoData_instance);
}


