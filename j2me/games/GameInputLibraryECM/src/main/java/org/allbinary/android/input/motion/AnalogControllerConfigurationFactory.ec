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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScaleFactorFactory"
import "AnalogControllerConfigurationEvent"
import "AnalogControllerConfigurationEventHandler"

public class AnalogControllerConfigurationFactory : JObject
{
public:
   int SCALE_FACTOR;
   int SCALE_VALUE;
   bool available;
   AnalogControllerConfigurationEvent analogControllerConfigurationEvent;

   void jfields_AnalogControllerConfigurationFactory()
   {
      ScaleFactorFactory jtemp1;
      ScaleFactorFactory jtemp2;
    jtemp1 = ScaleFactorFactory_getInstance();
    this.SCALE_FACTOR = jtemp1.DEFAULT_SCALE_FACTOR;
    jtemp2 = ScaleFactorFactory_getInstance();
    this.SCALE_VALUE = jtemp2.DEFAULT_SCALE_VALUE;
    this.analogControllerConfigurationEvent = (AnalogControllerConfigurationEvent { }).jinit_AnalogControllerConfigurationEvent_1(this);
   }
   AnalogControllerConfigurationFactory jinit_AnalogControllerConfigurationFactory_0()
   {
      jinit_JObject_0();
      jfields_AnalogControllerConfigurationFactory();
      {
      }
      return this;
   }
   virtual bool isAvailable()
   {
        return this.available;
   }
   virtual void setAvailable(bool available)
   {
      AnalogControllerConfigurationEventHandler jtemp3;
        this.available = available;
        jtemp3 = AnalogControllerConfigurationEventHandler_getInstance();
        jtemp3.fireEvent(this.analogControllerConfigurationEvent);
   }
};

AnalogControllerConfigurationFactory AnalogControllerConfigurationFactory_instance;

void AnalogControllerConfigurationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnalogControllerConfigurationFactory_instance = (AnalogControllerConfigurationFactory { }).jinit_AnalogControllerConfigurationFactory_0();
}

AnalogControllerConfigurationFactory AnalogControllerConfigurationFactory_getInstance()
{
        return (AnalogControllerConfigurationFactory_jclinit(), AnalogControllerConfigurationFactory_instance);
}


