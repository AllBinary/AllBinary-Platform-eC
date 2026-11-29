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
import "AbstractArrayListPool"
import "CacheableInterfaceFactoryInterface"
import "CacheableInterface"
import "BasicArrayList"
import "BasicArrayListCacheable"

public class BasicArrayListPool : AbstractArrayListPool
{
public:
   BasicArrayListPool jinit_BasicArrayListPool_1(JObject cacheableInterfaceFactoryInterface)
   {
      {
        jinit_AbstractArrayListPool_1(cacheableInterfaceFactoryInterface);
      }
      return this;
   }
   virtual void clear()
   {
        this.buffers.clear();
   }
   virtual JObject remove(JObject key)
   {
        int size;
        size = this.buffers.size();
        if (size > 0) {
            return ((JObject)(this.buffers.removeAt(size - 1)));
        } else {
            return ((JObject)((void * (*)(void *, void *))JR_method(this.cacheableInterfaceFactoryInterface, "getInstance1"))(this.cacheableInterfaceFactoryInterface, key));
        }
   }
   virtual void addAll(BasicArrayList usedList)
   {
      int jtemp1;
        index--; jtemp1 = index;
        { int index; for (index = usedList.size(); jtemp1 >= 0; ) {
            JObject anyType;
            anyType = ((JObject)(usedList.objectArray[index]));
            this.add(anyType);
        } }
        usedList.clear();
   }
   virtual void releaseUsedBackToPool(BasicArrayList usedList)
   {
      int jtemp2;
        index--; jtemp2 = index;
        { int index; for (index = usedList.size(); jtemp2 >= 0; ) {
            BasicArrayListCacheable list;
            list = ((BasicArrayListCacheable)(usedList.objectArray[index]));
            if (list.size() == 0) {
                usedList.removeAt(index);
                this.add(list);
            }
        } }
   }
};


void BasicArrayListPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


