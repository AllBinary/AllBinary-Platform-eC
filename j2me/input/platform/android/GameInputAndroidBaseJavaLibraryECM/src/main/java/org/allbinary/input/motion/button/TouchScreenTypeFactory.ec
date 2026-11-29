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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "TouchScreenFactory"
import "TouchScreenTypesFactory"
import "Configuration"
import "PreLogUtil"
import "Activity"

public class TouchScreenTypeFactory : JObject
{
public:

   TouchScreenTypeFactory jinit_TouchScreenTypeFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void update(Activity activity)
   {
        CommonStrings commonStrings;
        TouchScreenFactory touchScreenFactory;
        TouchScreenTypesFactory touchScreenTypesFactory;
        Configuration configuration;
        int touchScreen;
        commonStrings = CommonStrings_getInstance();
        touchScreenFactory = TouchScreenFactory_getInstance();
        touchScreenTypesFactory = TouchScreenTypesFactory_getInstance();
        
        configuration = activity.getResources().getConfiguration();
        touchScreen = configuration.touchscreen;
        if (touchScreen == Configuration_TOUCHSCREEN_FINGER) {
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.FINGER);
            if (!touchScreenFactory.isTouch()) {
                PreLogUtil_put(JR_lit("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it"), this, commonStrings.PROCESS);
                touchScreenFactory.setTouch(true);
            }
        } else if (touchScreen == Configuration_TOUCHSCREEN_STYLUS) {
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.STYLUS);
            if (!touchScreenFactory.isTouch()) {
                PreLogUtil_put(JR_lit("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it"), this, commonStrings.PROCESS);
                touchScreenFactory.setTouch(true);
            }
        } else if (touchScreen == Configuration_TOUCHSCREEN_NOTOUCH) {
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.NOTOUCH);
        } else if (touchScreen == Configuration_TOUCHSCREEN_UNDEFINED) {
            touchScreenFactory.setTouchScreenType(touchScreenTypesFactory.UNDEFINED);
        }
   }
};

TouchScreenTypeFactory TouchScreenTypeFactory_instance;

void TouchScreenTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchScreenTypeFactory_instance = (TouchScreenTypeFactory { }).jinit_TouchScreenTypeFactory_0();
}

TouchScreenTypeFactory TouchScreenTypeFactory_getInstance()
{
        return (TouchScreenTypeFactory_jclinit(), TouchScreenTypeFactory_instance);
}


