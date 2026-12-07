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
// package org.allbinary.android.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Init"
import "ResourceUtil"
import "AndroidResources"
import "TouchButtonBlankResource"
import "TouchButtonGenericActionResource"
import "TouchButtonStartResource"
import "TouchButtonUpResource"
import "TouchButtonDownResource"
import "TouchButtonTurnLeftResource"
import "TouchButtonTurnRightResource"
import "TouchButtonStrafeLeftResource"
import "TouchButtonStrafeRightResource"
import "TouchButtonResource"
import "RESOURCE_STRING_ARRAY"
import "CommonButtons"
import "OperatingSystemFactory"
import "RESOURCE_ARRAY"

public class TouchButtonAndroidResources : Init
{
public:

   TouchButtonAndroidResources jinit_TouchButtonAndroidResources_0()
   {
      jinit_Init_0();
      return this;
   }
   virtual void init()
   {
      CommonButtons jtemp1;
      GenericOperatingSystem jtemp2;
      OperatingSystemFactory jtemp3;
        ResourceUtil resourceUtil;
        AndroidResources androidResources;
        TouchButtonResource * RESOURCE_STRING_ARRAY;
        int * RESOURCE_ARRAY;
        resourceUtil = ResourceUtil_getInstance();
        androidResources = AndroidResources_getInstance();
        RESOURCE_STRING_ARRAY = ((TouchButtonResource *) JR_arrayOfRef(9, TouchButtonBlankResource_getInstance(), TouchButtonGenericActionResource_getInstance(), TouchButtonStartResource_getInstance(), TouchButtonUpResource_getInstance(), TouchButtonDownResource_getInstance(), TouchButtonTurnLeftResource_getInstance(), TouchButtonTurnRightResource_getInstance(), TouchButtonStrafeLeftResource_getInstance(), TouchButtonStrafeRightResource_getInstance()));
        RESOURCE_ARRAY = ((int *) JR_newArray(sizeof(int), JR_len(RESOURCE_STRING_ARRAY)));
        jtemp1 = CommonButtons_getInstance();
        if (jtemp1.STANDARD_BUTTON_SIZE == 128) {
            RESOURCE_ARRAY[0] = androidResources.raw.touch_button_128_by_128;
            RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_128_by_128;
            RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_128_by_128;
            RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_128_by_128;
            RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_128_by_128;
            RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_128_by_128;
            RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_128_by_128;
            RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_128_by_128;
            RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_128_by_128;
            jtemp3 = OperatingSystemFactory_getInstance();
            jtemp2 = jtemp3.getOperatingSystemInstance();
            if (jtemp2.isOverScan()) {
                resourceUtil.addResource(RESOURCE_STRING_ARRAY[2].HINT, Integer_valueOf(androidResources.raw.ouya_o));
            }
        } else {
            RESOURCE_ARRAY[0] = androidResources.raw.touch_button_64_by_64;
            RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_64_by_64;
            RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_64_by_64;
            RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_64_by_64;
            RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_64_by_64;
            RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_64_by_64;
            RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_64_by_64;
            RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_64_by_64;
            RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_64_by_64;
        }
        { int index; for (index = 0; index < JR_len(RESOURCE_ARRAY); index++) {
            resourceUtil.addResource(RESOURCE_STRING_ARRAY[index].RESOURCE, Integer_valueOf(RESOURCE_ARRAY[index]));
        } }
   }
};


void TouchButtonAndroidResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


