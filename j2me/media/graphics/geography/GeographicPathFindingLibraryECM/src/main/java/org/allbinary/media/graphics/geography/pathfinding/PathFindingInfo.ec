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
import "PathFindingInfoInterface"
import "PathFindingNodeCostInfoFactoryBase"
import "BasicArrayListUtil"
import "GeographicPathFinderBase"
import "BasicArrayList"
import "PathFindingNode"

public class PathFindingInfo : JObject
{
public:
   GeographicPathFinderBase pathFinder;
   BasicArrayList startPathFindingNodeList;
   BasicArrayList endPathFindingNodeList;
   PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PathFindingInfoInterface") || JObject::jimplements(jname);
   }

   void jfields_PathFindingInfo()
   {
    this.pathFinder = (GeographicPathFinderBase_jclinit(), GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASE);
   }
   PathFindingInfo jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
   {
      jinit_JObject_0();
      jfields_PathFindingInfo();
      {
        this.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface;
        this.startPathFindingNodeList = startPathFindingNodeList;
        this.endPathFindingNodeList = endPathFindingNodeList;
      }
      return this;
   }
   virtual BasicArrayList getStartPathFindingNodeList()
   {
        return this.startPathFindingNodeList;
   }
   virtual BasicArrayList getEndPathFindingNodeList()
   {
        return this.endPathFindingNodeList;
   }
   virtual GeographicPathFinderBase getPathFinder()
   {
        return this.pathFinder;
   }
   virtual void addStartPathFindingNode(PathFindingNode startPathFindingNode)
   {
        this.startPathFindingNodeList.add(startPathFindingNode);
   }
   virtual void addEndPathFindingNode(PathFindingNode endPathFindingNode)
   {
        this.endPathFindingNodeList.add(endPathFindingNode);
   }
   virtual void setPathFinder(GeographicPathFinderBase pathFinder)
   {
        this.pathFinder = pathFinder;
   }
   virtual PathFindingNodeCostInfoFactoryBase getPathFindingNodeCostInfoFactoryInterface()
   {
        return this.pathFindingNodeCostInfoFactoryInterface;
   }
};

PathFindingInfo PathFindingInfo_NULL_PATH_FINDING_INFO;

void PathFindingInfo_jclinit()
{
   static bool jdone = false;
      BasicArrayListUtil jtemp1;
      BasicArrayListUtil jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = BasicArrayListUtil_getInstance();
    jtemp2 = BasicArrayListUtil_getInstance();
    
   PathFindingInfo_NULL_PATH_FINDING_INFO = (PathFindingInfo { }).jinit_PathFindingInfo_3((PathFindingNodeCostInfoFactoryBase_jclinit(), PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE), jtemp1.getImmutableInstance(), jtemp2.getImmutableInstance());
}


