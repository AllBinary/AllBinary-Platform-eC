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
// package org.allbinary.logic.util.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseCircularPool"
import "CircularIndexUtil"
import "AllBinaryEventObjectFactoryInterface"

public class AllBinaryEventCircularPool : BaseCircularPool
{
public:
   AllBinaryEventCircularPool jinit_AllBinaryEventCircularPool_1(int max)
   {
      jinit_BaseCircularPool_0();
      {
        this.OBJECT_ARRAY = ((JObject *) JR_newArray(sizeof(JObject), max));
        this.circularIndexUtil = CircularIndexUtil_createInstance(max);
      }
      return this;
   }
   virtual void initAllBinaryEventCircularPool(JObject allBinaryEventObjectFactoryInterface)
   {
        int size;
        this.circularIndexUtil.setIndex(0);
        size = this.circularIndexUtil.getSize();
        { int index; for (index = 0; index < size; index++) {
            this.OBJECT_ARRAY[JR_index((void *)(this.OBJECT_ARRAY), index)] = ((AllBinaryEventObject)((void * (*)(void *))JR_method(allBinaryEventObjectFactoryInterface, "getInstance"))(allBinaryEventObjectFactoryInterface));
        } }
   }
};


void AllBinaryEventCircularPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


