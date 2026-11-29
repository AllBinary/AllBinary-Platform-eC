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
// package org.allbinary.android.api30
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ActivityFractureUtilAPI5"
import "Window"
import "WindowCompat"
import "WindowInsetsControllerCompat"
import "WindowInsetsCompat"
import "Activity"

public class ActivityFractureUtilAPI30 : ActivityFractureUtilAPI5
{
public:

   ActivityFractureUtilAPI30 jinit_ActivityFractureUtilAPI30_0()
   {
      jinit_ActivityFractureUtilAPI5_0();
      return this;
   }
   virtual void setFullScreen(Activity activity)
   {
        Window window;
        WindowInsetsControllerCompat windowInsetsController;
        window = activity.getWindow();
        windowInsetsController = WindowCompat_getInsetsController(window, window.getDecorView());
        windowInsetsController.hide(WindowInsetsCompat_Type.systemBars());
        windowInsetsController.setSystemBarsBehavior(WindowInsetsControllerCompat_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
   }
};

ActivityFractureUtilAPI30 ActivityFractureUtilAPI30_instance30;

void ActivityFractureUtilAPI30_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ActivityFractureUtilAPI30_instance30 = (ActivityFractureUtilAPI30 { }).jinit_ActivityFractureUtilAPI30_0();
}

ActivityFractureUtilAPI30 ActivityFractureUtilAPI30_getInstance()
{
        return (ActivityFractureUtilAPI30_jclinit(), ActivityFractureUtilAPI30_instance30);
}


