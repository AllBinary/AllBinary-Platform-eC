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
// package org.allbinary.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryVibrationME"
import "AllBinaryNoVibration"
import "ResourceUtil"
import "Context"
import "Vibrator"
import "GameConfigurationCentral"

public class AllBinaryVibration : AllBinaryVibrationME
{
public:
   Vibrator vibrator;

   void jfields_AllBinaryVibration()
   {
      ResourceUtil jtemp2;
    jtemp2 = ResourceUtil_getInstance();
    
    this.vibrator = ((Vibrator)(jtemp2.getContext().getSystemService(Context_VIBRATOR_SERVICE)));
   }
   AllBinaryVibration jinit_AllBinaryVibration_0()
   {
      jinit_AllBinaryVibrationME_0();
      jfields_AllBinaryVibration();
      {
      }
      return this;
   }
   virtual void vibrate(int duration, int type, int volume)
   {
        this.vibrator.vibrate(((int64) duration));
   }
};

AllBinaryVibrationME AllBinaryVibration_VIBRATION;

void AllBinaryVibration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryVibration_VIBRATION = (AllBinaryNoVibration_jclinit(), AllBinaryNoVibration_NO_VIBRATION);
}

AllBinaryVibrationME AllBinaryVibration_getInstance()
{
        return (AllBinaryVibration_jclinit(), AllBinaryVibration_VIBRATION);
}

void AllBinaryVibration_init()
{
      Integer jtemp3;
      GameConfigurationCentral jtemp4;
        jtemp4 = GameConfigurationCentral_getInstance();
        jtemp3 = jtemp4.VIBRATION.getValue();
        if (jtemp3.intValue() == 0) {
            AllBinaryVibration_VIBRATION = (AllBinaryNoVibration_jclinit(), AllBinaryNoVibration_NO_VIBRATION);
        } else {
            AllBinaryVibration_VIBRATION = (AllBinaryVibration { }).jinit_AllBinaryVibration_0();
        }
}


