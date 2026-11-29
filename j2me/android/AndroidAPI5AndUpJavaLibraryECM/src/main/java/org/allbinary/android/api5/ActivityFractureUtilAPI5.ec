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
// package org.allbinary.android.api5
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ActivityFractureUtilAPI1"
import "TouchScreenFactory"
import "TouchScreenTypeFactory"
import "CommonStrings"
import "PreLogUtil"
import "Activity"

public class ActivityFractureUtilAPI5 : ActivityFractureUtilAPI1
{
public:
   JString FEATURE_TOUCHSCREEN_MULTITOUCH;
   JString FEATURE_TOUCHSCREEN;
   JString FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT;

   void jfields_ActivityFractureUtilAPI5()
   {
    this.FEATURE_TOUCHSCREEN_MULTITOUCH = JR_lit("android.hardware.touchscreen.multitouch");
    this.FEATURE_TOUCHSCREEN = JR_lit("android.hardware.touchscreen");
    this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = JR_lit("android.hardware.touchscreen.multitouch.distinct");
   }

   ActivityFractureUtilAPI5 jinit_ActivityFractureUtilAPI5_0()
   {
      jinit_ActivityFractureUtilAPI1_0();
      jfields_ActivityFractureUtilAPI5();
      return this;
   }
   virtual void process(Activity activity)
   {
        TouchScreenFactory touchScreenFactory;
        TouchScreenTypeFactory touchScreenTypeFactory;
        CommonStrings commonStrings;
        touchScreenFactory = TouchScreenFactory_getInstance();
        touchScreenTypeFactory = TouchScreenTypeFactory_getInstance();
        touchScreenFactory.setTouch(this.isTouch(activity));
        touchScreenFactory.setMultiTouch(this.isMultiTouch(activity));
        touchScreenFactory.setMultiTouchDistinct(this.isMultiTouchDistinct(activity));
        touchScreenTypeFactory.update(activity);
        commonStrings = CommonStrings_getInstance();
        PreLogUtil_put(touchScreenFactory.toString(), this, commonStrings.PROCESS);
   }
   bool isTouch(Activity activity)
   {
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN);
   }
   bool isMultiTouch(Activity activity)
   {
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH);
   }
   bool isMultiTouchDistinct(Activity activity)
   {
        return this.isFeature(activity, this.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT);
   }
   bool isFeature(Activity activity, JString property_)
   {
        
        return activity.getPackageManager().hasSystemFeature(property_);
   }
};

ActivityFractureUtilAPI5 ActivityFractureUtilAPI5_instance5;

void ActivityFractureUtilAPI5_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ActivityFractureUtilAPI5_instance5 = (ActivityFractureUtilAPI5 { }).jinit_ActivityFractureUtilAPI5_0();
}

ActivityFractureUtilAPI5 ActivityFractureUtilAPI5_getInstance()
{
        return (ActivityFractureUtilAPI5_jclinit(), ActivityFractureUtilAPI5_instance5);
}


