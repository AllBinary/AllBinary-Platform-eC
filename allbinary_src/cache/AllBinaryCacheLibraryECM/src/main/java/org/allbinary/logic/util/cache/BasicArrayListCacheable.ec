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
import "BasicArrayListD"
import "CacheableInterface"
import "StringUtil"

public class BasicArrayListCacheable : BasicArrayListD
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || BasicArrayListD::jimplements(jname);
   }

   BasicArrayListCacheable jinit_BasicArrayListCacheable_0()
   {
      jinit_BasicArrayListD_0();
      return this;
   }
   virtual JObject getKey()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
};


void BasicArrayListCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


