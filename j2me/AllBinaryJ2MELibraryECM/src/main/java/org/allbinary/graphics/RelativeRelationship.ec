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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PointFactory"
import "BasicArrayListUtil"
import "BasicArrayList"
import "GPoint"

public class RelativeRelationship : JObject
{
public:
   BasicArrayList typesAllowedList;
   int x;
   int y;
   int z;
   RelativeRelationship jinit_RelativeRelationship_2(GPoint point, BasicArrayList typesAllowedList)
   {
      jinit_JObject_0();
      {
        this.x = point.getX();
        this.y = point.getY();
        this.z = point.getZ();
        this.typesAllowedList = typesAllowedList;
      }
      return this;
   }
   virtual int getX()
   {
        return this.x;
   }
   virtual int getY()
   {
        return this.y;
   }
   virtual int getZ()
   {
        return this.z;
   }
   virtual BasicArrayList getTypesAllowedList()
   {
        return this.typesAllowedList;
   }
   virtual void setTypesAllowedList(BasicArrayList typesAllowedList)
   {
        this.typesAllowedList = typesAllowedList;
   }
};

RelativeRelationship RelativeRelationship_NULL_RELATIVE_RELATIONSHIP;

void RelativeRelationship_jclinit()
{
   static bool jdone = false;
      PointFactory jtemp1;
      BasicArrayListUtil jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = PointFactory_getInstance();
    jtemp2 = BasicArrayListUtil_getInstance();
    
   RelativeRelationship_NULL_RELATIVE_RELATIONSHIP = (RelativeRelationship { }).jinit_RelativeRelationship_2(jtemp1.ZERO_ZERO, jtemp2.getImmutableInstance());
}


