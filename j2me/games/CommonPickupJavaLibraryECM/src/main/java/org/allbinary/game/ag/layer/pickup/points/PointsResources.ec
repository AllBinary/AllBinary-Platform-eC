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
// package org.allbinary.game.ag.layer.pickup.points
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class PointsResources : JObject
{
public:
   JString RESOURCE;
   JString RESOURCE_2;
   JString RESOURCE_3;
   JString RESOURCE_4;

   void jfields_PointsResources()
   {
    this.RESOURCE = JR_lit("points_drop_20_by_20.png");
    this.RESOURCE_2 = JR_lit("points_2_drop_20_by_20.png");
    this.RESOURCE_3 = JR_lit("points_3_drop_20_by_20.png");
    this.RESOURCE_4 = JR_lit("points_4_drop_20_by_20.png");
   }
   PointsResources jinit_PointsResources_0()
   {
      jinit_JObject_0();
      jfields_PointsResources();
      {
      }
      return this;
   }
};

PointsResources PointsResources_SINGLETON;

void PointsResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PointsResources_SINGLETON = (PointsResources { }).jinit_PointsResources_0();
}

PointsResources PointsResources_getInstance()
{
        return (PointsResources_jclinit(), PointsResources_SINGLETON);
}


