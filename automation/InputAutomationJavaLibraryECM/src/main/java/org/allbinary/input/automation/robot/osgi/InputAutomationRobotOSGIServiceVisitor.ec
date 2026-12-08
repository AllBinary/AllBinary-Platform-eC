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
import "OSGIServiceVisitorInterface"
import "LogUtil"
import "CommonStrings"
import "OSGIServiceInterface"
import "InputAutomationRobotServiceInterface"
import "InputRobotInterface"
import "InputRobotFactory"

public class InputAutomationRobotOSGIServiceVisitor : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OSGIServiceVisitorInterface") || !strcmp(jname, "VisitorInterface") || JObject::jimplements(jname);
   }

   void jfields_InputAutomationRobotOSGIServiceVisitor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   InputAutomationRobotOSGIServiceVisitor jinit_InputAutomationRobotOSGIServiceVisitor_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationRobotOSGIServiceVisitor();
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
      JObject jtemp1;
      InputRobotFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject inputAutomationRobotServiceInterface;
            JObject * inputRobotInterfaceArray;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("visit"));
            inputAutomationRobotServiceInterface = ((JObject)(osgiServiceInterface));
            inputRobotInterfaceArray = ((JObject *)((void * (*)(void *))JR_method(inputAutomationRobotServiceInterface, "getInputRobotInterfaceArray"))(inputAutomationRobotServiceInterface));
            { int index; for (index = 0; index < JR_len(inputRobotInterfaceArray); index++) {
                jtemp1 = inputRobotInterfaceArray[index];
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Adding: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(jtemp1, "getName"))(jtemp1)))), this, JR_lit("visit"));
                jtemp2 = InputRobotFactory_getInstance();
                jtemp2.add(inputRobotInterfaceArray[index]);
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


void InputAutomationRobotOSGIServiceVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


