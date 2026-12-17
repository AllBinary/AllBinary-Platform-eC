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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseCircularPool"
import "CircularIndexUtil"
import "AllBinaryLayerFactoryInterface"

public class AllBinaryLayerCircularPool : BaseCircularPool
{
public:
   AllBinaryLayerCircularPool jinit_AllBinaryLayerCircularPool_0()
   {
      jinit_BaseCircularPool_0();
      {
      }
      return this;
   }
   virtual void initAllBinaryLayerCircularPool(JObject allbinaryLayerFactoryInterface, int total)
   {
        this.circularIndexUtil = CircularIndexUtil_createInstance(total);
        this.OBJECT_ARRAY = ((JObject *) JR_newArray(sizeof(JObject), total));
        { int localIndex; for (localIndex = 0; localIndex < total; localIndex++) {
            this.OBJECT_ARRAY[JR_index((void *)(this.OBJECT_ARRAY), localIndex)] = ((AllBinaryLayer)((void * (*)(void *))JR_method(allbinaryLayerFactoryInterface, "getInstance"))(allbinaryLayerFactoryInterface));
        } }
   }
};


void AllBinaryLayerCircularPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


