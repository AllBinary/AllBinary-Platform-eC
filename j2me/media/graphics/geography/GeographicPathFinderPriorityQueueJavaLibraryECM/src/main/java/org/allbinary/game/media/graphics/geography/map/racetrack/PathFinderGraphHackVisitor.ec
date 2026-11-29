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
import "BasicGeographicMap"
import "BasicArrayList"

//1.4.2
public class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor
{
public:
   PathFinderGraphHackVisitor jinit_PathFinderGraphHackVisitor_4(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
   {
      {
        jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight);
      }
      return this;
   }
   virtual void visit_3_ObjectBasicArrayListBasicArrayList(JObject graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
   {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
   }
   void fixStart(JObject graph, BasicArrayList startPathFindingNodeList)
   {
   }
   void fixEnd(JObject graph, BasicArrayList endPathFindingNodeList)
   {
   }
   void fixOverPassEdges(JObject graph)
   {
   }
   virtual void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
   {
   }
   void removeOverPassEdges(BasicArrayList pathList)
   {
   }
   virtual bool isValid_1_Object(JObject graphPath)
   {
        return false;
   }
};


void PathFinderGraphHackVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


