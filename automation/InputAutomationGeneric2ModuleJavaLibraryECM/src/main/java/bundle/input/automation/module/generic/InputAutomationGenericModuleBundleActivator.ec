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
// package bundle.input.automation.module.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationModuleBundleActivator"
import "InputAutomationGenericModuleServiceFactory"

public class InputAutomationGenericModuleBundleActivator : InputAutomationModuleBundleActivator
{
public:
   InputAutomationGenericModuleBundleActivator jinit_InputAutomationGenericModuleBundleActivator_0()
   {
      jinit_InputAutomationModuleBundleActivator_0();
      {
      }
      return this;
   }
   virtual void init()
   {
        InputAutomationGenericModuleServiceFactory inputAutomationGenericModuleServiceFactory;
        inputAutomationGenericModuleServiceFactory = InputAutomationGenericModuleServiceFactory_getInstance();
        this.setInputAutomationModuleInterface((void *)(inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray()));
        this.setServiceFactory(inputAutomationGenericModuleServiceFactory);
   }
};


void InputAutomationGenericModuleBundleActivator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


