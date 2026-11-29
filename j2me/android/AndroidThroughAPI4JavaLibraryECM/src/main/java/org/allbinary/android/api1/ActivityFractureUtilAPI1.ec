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
// package org.allbinary.android.api1
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ActivityFractureUtil"
import "Activity"
import "WindowManager"

public class ActivityFractureUtilAPI1 : ActivityFractureUtil
{
public:

   ActivityFractureUtilAPI1 jinit_ActivityFractureUtilAPI1_0()
   {
      jinit_ActivityFractureUtil_0();
      return this;
   }
   virtual void process(Activity activity)
   {
   }
   virtual void setFullScreen(Activity activity)
   {
        
        activity.getWindow().setFlags(WindowManager_LayoutParams.FLAG_FULLSCREEN, WindowManager_LayoutParams.FLAG_FULLSCREEN);
   }
};

ActivityFractureUtilAPI1 ActivityFractureUtilAPI1_instance;

void ActivityFractureUtilAPI1_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ActivityFractureUtilAPI1_instance = (ActivityFractureUtilAPI1 { }).jinit_ActivityFractureUtilAPI1_0();
}

ActivityFractureUtilAPI1 ActivityFractureUtilAPI1_getInstance()
{
        return (ActivityFractureUtilAPI1_jclinit(), ActivityFractureUtilAPI1_instance);
}


