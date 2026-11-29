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
import "OSGIServiceVisitorInterface"
import "LogUtil"
import "CommonStrings"
import "OSGIServiceInterface"
import "InputAutomationModuleService"
import "InputAutomationModuleFactoryInterface"
import "InputAutomationJFrame"
import "InputAutomationConfigurationUtil"

public class InputAutomationModuleOSGIServiceVisitor : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OSGIServiceVisitorInterface") || !strcmp(jname, "VisitorInterface") || JObject::jimplements(jname);
   }

   void jfields_InputAutomationModuleOSGIServiceVisitor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   InputAutomationModuleOSGIServiceVisitor jinit_InputAutomationModuleOSGIServiceVisitor_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleOSGIServiceVisitor();
      {
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
        return this.visit(((JObject)(anyType)));
   }
   virtual Boolean visit(JObject osgiServiceInterface)
   {
      InputAutomationJFrame jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InputAutomationModuleService inputAutomationModuleService;
            InputAutomationModuleFactoryInterface * inputAutomationModuleInterfaceArray;
            inputAutomationModuleService = ((InputAutomationModuleService)(osgiServiceInterface));
            inputAutomationModuleInterfaceArray = inputAutomationModuleService.getInputAutomationModuleInterfaceArray();
            { int index; for (index = 0; index < JR_len(inputAutomationModuleInterfaceArray); index++) {
                jtemp1 = InputAutomationJFrame_getInstance();
                jtemp1.onAdd(InputAutomationConfigurationUtil_getChangeEvent(inputAutomationModuleInterfaceArray[index]));
            } }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("visit"), e);
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void InputAutomationModuleOSGIServiceVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


