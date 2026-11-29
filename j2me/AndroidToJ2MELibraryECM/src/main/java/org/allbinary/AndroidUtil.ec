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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Activity"
import "Build"

public class AndroidUtil : JObject
{
public:

   AndroidUtil jinit_AndroidUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};

Activity AndroidUtil_NULL_ACTIVITY;
int AndroidUtil_version;

void AndroidUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidUtil_NULL_ACTIVITY = (Activity { }).jinit_Activity_0();
   
   AndroidUtil_version = Integer_parseInt_1(Build_VERSION.SDK);
}

bool AndroidUtil_isMemoryRestrictive()
{
        if ((AndroidUtil_jclinit(), AndroidUtil_version) < 30) {
            return true;
        }
        return false;
}

bool AndroidUtil_isAndroid()
{
        return true;
}


