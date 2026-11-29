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
// package org.allbinary.android.api19
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ActivityFractureUtilAPI5"
import "View"
import "Activity"

public class ActivityFractureUtilAPI19 : ActivityFractureUtilAPI5
{
public:

   ActivityFractureUtilAPI19 jinit_ActivityFractureUtilAPI19_0()
   {
      jinit_ActivityFractureUtilAPI5_0();
      return this;
   }
   virtual void setFullScreen(Activity activity)
   {
        View decorView;
        int visibility;
        
        decorView = activity.getWindow().getDecorView();
        visibility = View_SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View_SYSTEM_UI_FLAG_HIDE_NAVIGATION | View_SYSTEM_UI_FLAG_FULLSCREEN;
        decorView.setSystemUiVisibility(visibility);
   }
};

ActivityFractureUtilAPI19 ActivityFractureUtilAPI19_instance19;

void ActivityFractureUtilAPI19_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ActivityFractureUtilAPI19_instance19 = (ActivityFractureUtilAPI19 { }).jinit_ActivityFractureUtilAPI19_0();
}

ActivityFractureUtilAPI19 ActivityFractureUtilAPI19_getInstance()
{
        return (ActivityFractureUtilAPI19_jclinit(), ActivityFractureUtilAPI19_instance19);
}


