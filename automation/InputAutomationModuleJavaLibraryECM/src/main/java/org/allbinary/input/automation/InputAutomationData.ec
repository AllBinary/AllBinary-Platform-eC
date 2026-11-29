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
// package org.allbinary.input.automation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class InputAutomationData : JObject
{
public:
   InputAutomationData jinit_InputAutomationData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString InputAutomationData_NAME;
JString InputAutomationData_INSTALLATION;

void InputAutomationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputAutomationData_NAME = JR_lit("INPUT_AUTOMATION");
   
   InputAutomationData_INSTALLATION = JR_lit("INPUT_AUTOMATION_INSTALLATION");
}


