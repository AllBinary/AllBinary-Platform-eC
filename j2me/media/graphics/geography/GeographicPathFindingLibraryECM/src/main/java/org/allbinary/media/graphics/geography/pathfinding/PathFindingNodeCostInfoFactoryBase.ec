/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "PathFindingNodeCostInfoFactoryBaseInterface"
import "BasicGeographicMap"
import "GeographicMapCellPosition"

public class PathFindingNodeCostInfoFactoryBase : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PathFindingNodeCostInfoFactoryBaseInterface") || JObject::jimplements(jname);
   }

   PathFindingNodeCostInfoFactoryBase jinit_PathFindingNodeCostInfoFactoryBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int64 getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

PathFindingNodeCostInfoFactoryBase PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE;

void PathFindingNodeCostInfoFactoryBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = (PathFindingNodeCostInfoFactoryBase { }).jinit_PathFindingNodeCostInfoFactoryBase_0();
}


