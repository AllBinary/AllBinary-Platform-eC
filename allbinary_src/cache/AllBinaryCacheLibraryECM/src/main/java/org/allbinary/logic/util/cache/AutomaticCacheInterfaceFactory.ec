/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
import "AutomaticCacheInterface"
import "CacheableInterfaceFactoryInterface"
import "CacheType"
import "CachePolicy"

public class AutomaticCacheInterfaceFactory : JObject
{
public:
   AutomaticCacheInterfaceFactory jinit_AutomaticCacheInterfaceFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void AutomaticCacheInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject AutomaticCacheInterfaceFactory_getInstance3(JObject cacheableInterfaceFactoryInterface, CacheType cacheType, CachePolicy cachePolicy)
{
        JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No such ")), JR_ofString(cacheType.toString()))));
}


