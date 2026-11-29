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
import "CacheableInterfaceFactoryInterface"
import "CacheableInterface"

public class NoCacheableFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   NoCacheableFactory jinit_NoCacheableFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance1(JObject key)
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("This Factory Does Not")));
   }
};


void NoCacheableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


