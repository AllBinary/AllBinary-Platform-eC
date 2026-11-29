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
import "BasicArrayList"

//1.4.2
public class PathFinderGraphVisitorBase : JObject
{
public:

   PathFinderGraphVisitorBase jinit_PathFinderGraphVisitorBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void visit(JObject graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isValid(JObject graphPath)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getInvalidReason(JObject graphPath)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void PathFinderGraphVisitorBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


