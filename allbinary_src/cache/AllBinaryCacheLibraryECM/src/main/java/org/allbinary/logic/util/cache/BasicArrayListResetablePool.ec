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

public class BasicArrayListResetablePool : AbstractArrayListPool
{
public:
   BasicArrayListResetablePool jinit_BasicArrayListResetablePool_1(JObject cacheableInterfaceFactoryInterface)
   {
      {
        jinit_AbstractArrayListPool_1(cacheableInterfaceFactoryInterface);
      }
      return this;
   }
   virtual void clear()
   {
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
};


void BasicArrayListResetablePool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


