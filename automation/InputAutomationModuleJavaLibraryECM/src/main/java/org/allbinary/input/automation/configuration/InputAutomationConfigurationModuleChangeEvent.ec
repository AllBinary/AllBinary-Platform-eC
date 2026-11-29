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
// package org.allbinary.input.automation.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationModuleConfiguration"

public class InputAutomationConfigurationModuleChangeEvent : JObject
{
public:
   InputAutomationModuleConfiguration inputAutomationModuleConfiguration;
   InputAutomationConfigurationModuleChangeEvent jinit_InputAutomationConfigurationModuleChangeEvent_1(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
   {
      jinit_JObject_0();
      {
        this.setInputAutomationModuleConfiguration(inputAutomationModuleConfiguration);
      }
      return this;
   }
   virtual InputAutomationModuleConfiguration getInputAutomationModuleConfiguration()
   {
        return this.inputAutomationModuleConfiguration;
   }
   void setInputAutomationModuleConfiguration(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
   {
        this.inputAutomationModuleConfiguration = inputAutomationModuleConfiguration;
   }
};


void InputAutomationConfigurationModuleChangeEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


