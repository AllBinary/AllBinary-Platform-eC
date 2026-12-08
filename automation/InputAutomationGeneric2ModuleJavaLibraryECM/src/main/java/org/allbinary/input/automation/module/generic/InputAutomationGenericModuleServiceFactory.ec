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
// package org.allbinary.input.automation.module.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationModuleServiceFactory"
import "LogUtil"
import "InputAutomationModuleFactoryInterface"
import "GenericModuleFactory"

public class InputAutomationGenericModuleServiceFactory : InputAutomationModuleServiceFactory
{
public:
   LogUtil logUtil;

   void jfields_InputAutomationGenericModuleServiceFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InputAutomationGenericModuleServiceFactory jinit_InputAutomationGenericModuleServiceFactory_0()
   {
      jinit_InputAutomationModuleServiceFactory_0();
      jfields_InputAutomationGenericModuleServiceFactory();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InputAutomationModuleFactoryInterface * inputAutomationModuleInterfaceArray;
            inputAutomationModuleInterfaceArray = ((InputAutomationModuleFactoryInterface *) JR_newArray(sizeof(InputAutomationModuleFactoryInterface), 1));
            inputAutomationModuleInterfaceArray[0] = (GenericModuleFactory { }).jinit_GenericModuleFactory_0();
            this.setInputAutomationModuleInterfaceArray((void *)(inputAutomationModuleInterfaceArray));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
};

InputAutomationGenericModuleServiceFactory InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactory;

void InputAutomationGenericModuleServiceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactory = (InputAutomationGenericModuleServiceFactory { }).jinit_InputAutomationGenericModuleServiceFactory_0();
}

InputAutomationGenericModuleServiceFactory InputAutomationGenericModuleServiceFactory_getInstance()
{
        return (InputAutomationGenericModuleServiceFactory_jclinit(), InputAutomationGenericModuleServiceFactory_inputAutomationGenericModuleServiceFactory);
}


