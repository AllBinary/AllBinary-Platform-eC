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
import "PoolInterface"
import "CommonStrings"
import "BasicArrayListD"
import "BasicArrayList"
import "CacheableInterfaceFactoryInterface"
import "CacheableInterface"

public class AbstractArrayListPool : JObject
{
public:
   CommonStrings commonStrings;
   BasicArrayList buffers;
   JObject cacheableInterfaceFactoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PoolInterface") || !strcmp(jname, "CacheInterface") || JObject::jimplements(jname);
   }

   void jfields_AbstractArrayListPool()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.buffers = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   AbstractArrayListPool jinit_AbstractArrayListPool_1(JObject cacheableInterfaceFactoryInterface)
   {
      jinit_JObject_0();
      jfields_AbstractArrayListPool();
      {
        this.cacheableInterfaceFactoryInterface = cacheableInterfaceFactoryInterface;
      }
      return this;
   }
   virtual void clear()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual JObject remove(JObject key)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void add(JObject cacheableInterface)
   {
        this.buffers.add(cacheableInterface);
   }
   virtual void addArray(JObject * cacheableInterfaces)
   {
        { int index; for (index = 0; index < JR_len(cacheableInterfaces); index++) {
            this.buffers.add(cacheableInterfaces[JR_index((void *)(cacheableInterfaces), index)]);
        } }
   }
};


void AbstractArrayListPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


