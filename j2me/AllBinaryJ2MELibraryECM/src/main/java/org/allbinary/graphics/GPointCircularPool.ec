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
import "BaseCircularPool"
import "CircularIndexUtil"
import "CustomGPoint"

public class GPointCircularPool : BaseCircularPool
{
public:
   GPointCircularPool jinit_GPointCircularPool_1(int size)
   {
      jinit_BaseCircularPool_0();
      {
        this.circularIndexUtil = CircularIndexUtil_createInstance(size);
        this.OBJECT_ARRAY = ((JObject *) JR_newArray(sizeof(JObject), size));
        { int index; for (index = size - 1; index >= 0; index--) {
            this.OBJECT_ARRAY[JR_index((void *)(this.OBJECT_ARRAY), index)] = CustomGPoint_getInstance3(0, 0);
        } }
      }
      return this;
   }
};


void GPointCircularPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


