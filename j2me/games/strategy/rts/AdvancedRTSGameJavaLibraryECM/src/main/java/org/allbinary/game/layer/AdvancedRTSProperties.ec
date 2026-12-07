/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NoShakeAnimationListener"
import "AllBinaryNoVibration"
import "WaypointBehaviorBase"
import "ShakeAnimationListenerFactory"
import "AllBinaryVibration"
import "GameConfigurationCentral"
import "ShakeAnimationListener"
import "AllBinaryVibrationME"
import "TickableInterface"

public class AdvancedRTSProperties : JObject
{
public:
   ShakeAnimationListener shakeListener;
   AllBinaryVibrationME vibration;
   int duration;
   JObject waypointBehaviorBase;
   AdvancedRTSProperties jinit_AdvancedRTSProperties_4(ShakeAnimationListener shakeListener, AllBinaryVibrationME vibration, int duration, JObject waypointBehaviorBase)
   {
      jinit_JObject_0();
      {
        this.shakeListener = shakeListener;
        this.vibration = vibration;
        this.duration = duration;
        this.waypointBehaviorBase = waypointBehaviorBase;
      }
      return this;
   }
};


void AdvancedRTSProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AdvancedRTSProperties AdvancedRTSProperties_createPropertiesSimulated()
{
        return (AdvancedRTSProperties { }).jinit_AdvancedRTSProperties_4((NoShakeAnimationListener_jclinit(), NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENER), (AllBinaryNoVibration_jclinit(), AllBinaryNoVibration_NO_VIBRATION), 0, (WaypointBehaviorBase { }).jinit_WaypointBehaviorBase_0());
}

AdvancedRTSProperties AdvancedRTSProperties_createProperties()
{
      Integer jtemp1;
      GameConfigurationCentral jtemp2;
        jtemp2 = GameConfigurationCentral_getInstance();
        jtemp1 = jtemp2.VIBRATION.getValue();
        return (AdvancedRTSProperties { }).jinit_AdvancedRTSProperties_4(ShakeAnimationListenerFactory_getInstance(), AllBinaryVibration_getInstance(), jtemp1.intValue() * 100, (WaypointBehaviorBase { }).jinit_WaypointBehaviorBase_0());
}


