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
import "CommonStrings"
import "BasicArrayList"
import "MultipassState"

public class GeographicPathFinderBase : JObject
{
public:
   CommonStrings commonStrings;

   void jfields_GeographicPathFinderBase()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   GeographicPathFinderBase jinit_GeographicPathFinderBase_0()
   {
      jinit_JObject_0();
      jfields_GeographicPathFinderBase();
      return this;
   }
   virtual BasicArrayList searchTotalPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList searchTotalPathN(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths, MultipassState multipassState)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

GeographicPathFinderBase GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASE;

void GeographicPathFinderBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASE = (GeographicPathFinderBase { }).jinit_GeographicPathFinderBase_0();
}


