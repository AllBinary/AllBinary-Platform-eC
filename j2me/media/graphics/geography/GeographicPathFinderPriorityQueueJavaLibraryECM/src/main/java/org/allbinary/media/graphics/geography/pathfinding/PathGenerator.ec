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
import "PathGeneratorInterface"
import "BasicArrayList"
import "BasicGeographicMap"
import "PathFindingInfo"
import "GeographicMapCellHistory"
import "GeographicPathFinderBase"
import "MultipassState"

public class PathGenerator : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PathGeneratorInterface") || JObject::jimplements(jname);
   }
   PathGenerator jinit_PathGenerator_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void init(JObject geographicMapInterface, int totalPaths)
   {
   }
   virtual BasicArrayList getInstanceNoCache(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths)
   {
        BasicArrayList geographicMapCellPositionBasicArrayList;
        geographicMapCellPositionBasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths);
        return geographicMapCellPositionBasicArrayList;
   }
   virtual BasicArrayList createList(BasicGeographicMap geographicMapInterface, GeographicMapCellHistory geographicMapCellHistory, PathFindingInfo pathFindingInfo, int totalPaths)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   BasicArrayList create(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths)
   {
        BasicArrayList startPathFindingNodeList;
        BasicArrayList endPathFindingNodeList;
        GeographicPathFinderBase geographicPathFinderInterface;
        BasicArrayList geographicMapCellPositionBasicArrayList;
        startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths);
        return geographicMapCellPositionBasicArrayList;
   }
   virtual BasicArrayList createN(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths, MultipassState multipassState)
   {
        BasicArrayList startPathFindingNodeList;
        BasicArrayList endPathFindingNodeList;
        GeographicPathFinderBase geographicPathFinderInterface;
        BasicArrayList geographicMapCellPositionBasicArrayList;
        startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState);
        return geographicMapCellPositionBasicArrayList;
   }
   bool isValid(BasicArrayList pathList, GeographicMapCellHistory geographicMapCellHistory)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

PathGenerator PathGenerator_SINGLETON;

void PathGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathGenerator_SINGLETON = (PathGenerator { }).jinit_PathGenerator_0();
}

PathGenerator PathGenerator_getInstance()
{
        return (PathGenerator_jclinit(), PathGenerator_SINGLETON);
}


