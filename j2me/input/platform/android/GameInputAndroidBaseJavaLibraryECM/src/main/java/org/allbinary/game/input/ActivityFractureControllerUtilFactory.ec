// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AndroidInfoFactory"
import "AndroidAPI12KeyFactory"
import "AndroidAPI9KeyFactory"
import "AndroidAPI1KeyFactory"
import "AndroidKeyFactory"

public class ActivityFractureControllerUtilFactory : JObject
{
public:

   ActivityFractureControllerUtilFactory jinit_ActivityFractureControllerUtilFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void ActivityFractureControllerUtilFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AndroidKeyFactory ActivityFractureControllerUtilFactory_getInstance()
{
      AndroidInfoFactory jtemp1;
        int SDK_VERSION;
        jtemp1 = AndroidInfoFactory_getInstance();
        SDK_VERSION = jtemp1.getVersion();
        if (SDK_VERSION <= 8) {
            return AndroidAPI1KeyFactory_getInstance();
        } else if (SDK_VERSION <= 11) {
            return AndroidAPI9KeyFactory_getInstance();
        } else {
            return AndroidAPI12KeyFactory_getAPI12Instance();
        }
}


