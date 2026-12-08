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
// package bundle.input.automation.module
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationModuleServiceInterface"
import "InputAutomationModuleFactoryInterface"

public class InputAutomationModuleService : JObject
{
public:
   InputAutomationModuleFactoryInterface * inputAutomationModuleInterfaceArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InputAutomationModuleServiceInterface") || !strcmp(jname, "OSGIServiceInterface") || JObject::jimplements(jname);
   }
   InputAutomationModuleService jinit_InputAutomationModuleService_1(InputAutomationModuleFactoryInterface * inputAutomationModuleInterfaceArray)
   {
      jinit_JObject_0();
      {
        this.setInputAutomationModuleInterfaceArray((void *)(inputAutomationModuleInterfaceArray));
      }
      return this;
   }
   virtual InputAutomationModuleFactoryInterface * getInputAutomationModuleInterfaceArray()
   {
        return this.inputAutomationModuleInterfaceArray;
   }
   virtual void setInputAutomationModuleInterfaceArray(InputAutomationModuleFactoryInterface * inputAutomationModuleInterfaceArray)
   {
        this.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray;
   }
};


void InputAutomationModuleService_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


