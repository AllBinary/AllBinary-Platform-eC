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
import "InputRobotInterface"

public class InputAutomationRobotInterfaceWrapper : JObject
{
public:
   JObject inputRobotInterface;
   InputAutomationRobotInterfaceWrapper jinit_InputAutomationRobotInterfaceWrapper_1(JObject inputRobotInterface)
   {
      jinit_JObject_0();
      {
        this.setInputRobotInterface(inputRobotInterface);
      }
      return this;
   }
   virtual JObject getInputRobotInterface()
   {
        return this.inputRobotInterface;
   }
   virtual void setInputRobotInterface(JObject inputRobotInterface)
   {
        this.inputRobotInterface = inputRobotInterface;
   }
};


void InputAutomationRobotInterfaceWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


