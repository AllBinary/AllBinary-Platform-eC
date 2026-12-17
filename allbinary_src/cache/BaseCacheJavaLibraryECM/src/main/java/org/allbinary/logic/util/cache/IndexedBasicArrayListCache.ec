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
import "BaseBasicArrayListCache"
import "CacheInterface"
import "CommonStrings"
import "CacheableInterface"

public class IndexedBasicArrayListCache : BaseBasicArrayListCache
{
public:
   CommonStrings commonStrings;
   int size;
   int index;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheInterface") || BaseBasicArrayListCache::jimplements(jname);
   }

   void jfields_IndexedBasicArrayListCache()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.size = 0;
    this.index = 0;
   }
   IndexedBasicArrayListCache jinit_IndexedBasicArrayListCache_0()
   {
      jinit_BaseBasicArrayListCache_0();
      jfields_IndexedBasicArrayListCache();
      {
      }
      return this;
   }
   virtual void init(int size)
   {
        if (this.size < size) {
            this.list.ensureCapacity(size);
            { int index; for (index = size - 1; index >= this.size; index--) {
                this.addDefault();
            } }
            this.size = size;
        }
   }
   virtual JObject getAt(int index)
   {
        return this.list.objectArray[JR_index((void *)(this.list.objectArray), index)];
   }
   virtual void addDefault()
   {
   }
   virtual void addObject(JObject anyType)
   {
        this.list.add(anyType);
   }
   virtual void add(JObject cacheableInterface)
   {
        this.list.add(cacheableInterface);
   }
   virtual void addArray(JObject * cacheableInterfaces)
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Imple")));
   }
   virtual void clear()
   {
        this.index = 0;
   }
};


void IndexedBasicArrayListCache_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

IndexedBasicArrayListCache IndexedBasicArrayListCache_createCache(int size)
{
        IndexedBasicArrayListCache indexedBasicArrayListCache;
        indexedBasicArrayListCache = (IndexedBasicArrayListCache { }).jinit_IndexedBasicArrayListCache_0();
        indexedBasicArrayListCache.init(size);
        return indexedBasicArrayListCache;
}


