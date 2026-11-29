/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AndroidInfoFactory"
import "ActivityFractureUtilAPI19"
import "ActivityFractureUtilAPI16"
import "ActivityFractureUtilAPI5"
import "ActivityFractureUtilAPI1"
import "ActivityFractureUtil"

public class ActivityFractureInputUtilFactory : JObject
{
public:

   ActivityFractureInputUtilFactory jinit_ActivityFractureInputUtilFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void ActivityFractureInputUtilFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ActivityFractureUtil ActivityFractureInputUtilFactory_getInstance()
{
      AndroidInfoFactory jtemp1;
        int SDK_VERSION;
        jtemp1 = AndroidInfoFactory_getInstance();
        SDK_VERSION = jtemp1.getVersion();
        if (SDK_VERSION <= 4) {
            return ActivityFractureUtilAPI1_getInstance();
        } else if (SDK_VERSION <= 15) {
            return ActivityFractureUtilAPI5_getInstance();
        } else if (SDK_VERSION <= 16) {
            return ActivityFractureUtilAPI16_getInstance();
        } else {
            return ActivityFractureUtilAPI19_getInstance();
        }
}


