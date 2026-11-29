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
// package org.allbinary.input.automation.robot.osgi
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationServiceConsumer"
import "InputAutomationRobotServiceInterface"
import "InputAutomationRobotOSGIServiceVisitor"
import "BundleContext"

public class InputAutomationRobotServiceConsumer : InputAutomationServiceConsumer
{
public:
   InputAutomationRobotServiceConsumer jinit_InputAutomationRobotServiceConsumer_1(JObject bundleContext)
   {
      {
        jinit_InputAutomationServiceConsumer_3(JR_classOf(class(JObject)).getName(), bundleContext, (InputAutomationRobotOSGIServiceVisitor { }).jinit_InputAutomationRobotOSGIServiceVisitor_0());
      }
      return this;
   }
};


void InputAutomationRobotServiceConsumer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


