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
// package org.allbinary.logic.system.loader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"

public class WebappClassLoaderInfo : JObject
{
public:
   WebappClassLoaderInfo jinit_WebappClassLoaderInfo_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JObject WebappClassLoaderInfo_classLoader;

void WebappClassLoaderInfo_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   WebappClassLoaderInfo_classLoader = jtemp1.NULL_OBJECT;
}

// synchronized
void WebappClassLoaderInfo_setLoader(ClassLoader classLoader)
{
        WebappClassLoaderInfo_classLoader = classLoader;
}

// synchronized
ClassLoader WebappClassLoaderInfo_getLoader()
{
        return ((ClassLoader)((WebappClassLoaderInfo_jclinit(), WebappClassLoaderInfo_classLoader)));
}


