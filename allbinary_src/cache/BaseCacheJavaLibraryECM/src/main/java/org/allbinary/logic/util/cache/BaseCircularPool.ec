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
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CircularIndexUtil"
import "NullUtil"
import "AllBinaryObjectFactoryInterface"

public class BaseCircularPool : JObject
{
public:
   CircularIndexUtil circularIndexUtil;
   JObject * OBJECT_ARRAY;

   void jfields_BaseCircularPool()
   {
      NullUtil jtemp1;
    this.circularIndexUtil = (CircularIndexUtil_jclinit(), CircularIndexUtil_NULL_CIRCULAR_INDEX_UTIL);
    jtemp1 = NullUtil_getInstance();
    this.OBJECT_ARRAY = (void *)(jtemp1.NULL_OBJECT_ARRAY);
   }

   BaseCircularPool jinit_BaseCircularPool_0()
   {
      jinit_JObject_0();
      jfields_BaseCircularPool();
      return this;
   }
   virtual JObject getNextInstance()
   {
        JObject anyType;
        anyType = this.OBJECT_ARRAY[JR_index((void *)(this.OBJECT_ARRAY), this.circularIndexUtil.getIndex())];
        this.circularIndexUtil.next();
        return anyType;
   }
   virtual void init(JObject allBinaryObjectFactoryInterface)
   {
        int size;
        this.circularIndexUtil.setIndex(0);
        size = this.circularIndexUtil.getSize();
        { int index; for (index = 0; index < size; index++) {
            this.OBJECT_ARRAY[JR_index((void *)(this.OBJECT_ARRAY), index)] = ((JObject)((void * (*)(void *))JR_method(allBinaryObjectFactoryInterface, "getInstance"))(allBinaryObjectFactoryInterface));
        } }
   }
   virtual JObject getInstance1(int index)
   {
        return this.OBJECT_ARRAY[JR_index((void *)(this.OBJECT_ARRAY), index)];
   }
};


void BaseCircularPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


