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
import "RelativeRelationship"
import "AllBinaryLayer"
import "GPoint"
import "BasicArrayList"

public class RelativeLayerRelationship : RelativeRelationship
{
public:
   AllBinaryLayer layer;

   void jfields_RelativeLayerRelationship()
   {
    this.layer = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
   }
   RelativeLayerRelationship jinit_RelativeLayerRelationship_3(AllBinaryLayer layer, GPoint point, BasicArrayList typesAllowedList)
   {
      {
        jinit_RelativeRelationship_2(point, typesAllowedList);
        jfields_RelativeLayerRelationship();
        this.layer = layer;
      }
      return this;
   }
   virtual int getX()
   {
        return this.layer.getXP() + RelativeRelationship::getX();
   }
   virtual int getY()
   {
        return this.layer.getYP() + RelativeRelationship::getY();
   }
   virtual int getZ()
   {
        return this.layer.getZP() + RelativeRelationship::getZ();
   }
};


void RelativeLayerRelationship_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


