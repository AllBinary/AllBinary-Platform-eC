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
import "InputAutomationRobotInterfaceWrapper"
import "InputAutomationRobotChangeEvent"
import "InputRobotInterface"

public class InputAutomationRobotUtil : JObject
{
public:
   InputAutomationRobotUtil jinit_InputAutomationRobotUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void InputAutomationRobotUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

InputAutomationRobotChangeEvent InputAutomationRobotUtil_getChangeEvent(JObject inputRobotInterface)
{
        InputAutomationRobotInterfaceWrapper inputAutomationRobotInterfaceWrapper;
        InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent;
        inputAutomationRobotInterfaceWrapper = (InputAutomationRobotInterfaceWrapper { }).jinit_InputAutomationRobotInterfaceWrapper_1(inputRobotInterface);
        inputAutomationRobotChangeEvent = (InputAutomationRobotChangeEvent { }).jinit_InputAutomationRobotChangeEvent_1(inputAutomationRobotInterfaceWrapper);
        return inputAutomationRobotChangeEvent;
}


