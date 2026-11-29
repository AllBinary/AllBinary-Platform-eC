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
// package org.allbinary.input.automation.module.osgi
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationServiceConsumer"
import "InputAutomationModuleServiceInterface"
import "InputAutomationModuleOSGIServiceVisitor"
import "BundleContext"

public class InputAutomationModuleServiceConsumer : InputAutomationServiceConsumer
{
public:
   InputAutomationModuleServiceConsumer jinit_InputAutomationModuleServiceConsumer_1(JObject bundleContext)
   {
      {
        jinit_InputAutomationServiceConsumer_3(JR_classOf(class(JObject)).getName(), bundleContext, (InputAutomationModuleOSGIServiceVisitor { }).jinit_InputAutomationModuleOSGIServiceVisitor_0());
      }
      return this;
   }
};


void InputAutomationModuleServiceConsumer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


