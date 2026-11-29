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
// package org.allbinary.android.api16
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

public class ActivityFractureUtilAPI16 : ActivityFractureUtilAPI5
{
public:

   ActivityFractureUtilAPI16 jinit_ActivityFractureUtilAPI16_0()
   {
      jinit_ActivityFractureUtilAPI5_0();
      return this;
   }
   virtual void setFullScreen(Activity activity)
   {
        View decorView;
        int visibility;
        
        decorView = activity.getWindow().getDecorView();
        visibility = View_SYSTEM_UI_FLAG_HIDE_NAVIGATION | View_SYSTEM_UI_FLAG_FULLSCREEN;
        decorView.setSystemUiVisibility(visibility);
   }
};

ActivityFractureUtilAPI16 ActivityFractureUtilAPI16_instance16;

void ActivityFractureUtilAPI16_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ActivityFractureUtilAPI16_instance16 = (ActivityFractureUtilAPI16 { }).jinit_ActivityFractureUtilAPI16_0();
}

ActivityFractureUtilAPI16 ActivityFractureUtilAPI16_getInstance()
{
        return (ActivityFractureUtilAPI16_jclinit(), ActivityFractureUtilAPI16_instance16);
}


