/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationClientInformation"

public class InputAutomationClientInformationFactory : JObject
{
public:

   InputAutomationClientInformationFactory jinit_InputAutomationClientInformationFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

InputAutomationClientInformation InputAutomationClientInformationFactory_instance;

void InputAutomationClientInformationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputAutomationClientInformationFactory_instance = (InputAutomationClientInformation { }).jinit_InputAutomationClientInformation_0();
}

InputAutomationClientInformation InputAutomationClientInformationFactory_getInstance()
{
        return (InputAutomationClientInformationFactory_jclinit(), InputAutomationClientInformationFactory_instance);
}


