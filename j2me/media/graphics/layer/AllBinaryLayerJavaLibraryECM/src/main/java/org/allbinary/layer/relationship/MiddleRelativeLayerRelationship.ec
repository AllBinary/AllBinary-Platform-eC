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
// package org.allbinary.layer.relationship
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RelativeLayerRelationship"
import "PointFactory"
import "BasicArrayListUtil"
import "AllBinaryLayer"

public class MiddleRelativeLayerRelationship : RelativeLayerRelationship
{
public:
   MiddleRelativeLayerRelationship jinit_MiddleRelativeLayerRelationship_1(AllBinaryLayer layer)
   {
      PointFactory jtemp1;
      BasicArrayListUtil jtemp2;
      {
        jtemp1 = PointFactory_getInstance();
        jtemp2 = BasicArrayListUtil_getInstance();
        jinit_RelativeLayerRelationship_3(layer, jtemp1.createXY(layer.getHalfWidth(), layer.getHalfHeight()), jtemp2.getImmutableInstance());
      }
      return this;
   }
};


void MiddleRelativeLayerRelationship_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


