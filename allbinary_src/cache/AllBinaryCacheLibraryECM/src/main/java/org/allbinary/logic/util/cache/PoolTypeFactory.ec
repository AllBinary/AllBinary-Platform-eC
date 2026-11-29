// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PoolType"
import "CacheTypeFactory"

public class PoolTypeFactory : JObject
{
public:
   PoolType VECTOR_POOL;

   void jfields_PoolTypeFactory()
   {
      CacheTypeFactory jtemp1;
    jtemp1 = CacheTypeFactory_getInstance();
    this.VECTOR_POOL = (PoolType { }).jinit_PoolType_1(jtemp1.NO_CACHE);
   }

   PoolTypeFactory jinit_PoolTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_PoolTypeFactory();
      return this;
   }
};

PoolTypeFactory PoolTypeFactory_instance;

void PoolTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PoolTypeFactory_instance = (PoolTypeFactory { }).jinit_PoolTypeFactory_0();
}

PoolTypeFactory PoolTypeFactory_getInstance()
{
        return (PoolTypeFactory_jclinit(), PoolTypeFactory_instance);
}


