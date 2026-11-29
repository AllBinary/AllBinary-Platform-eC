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
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "StringMaker"
import "InputRobotInterface"
import "MouseActionScriptInputInterface"

public class MouseInputAutomationProcessor : JObject
{
public:
   MouseInputAutomationProcessor jinit_MouseInputAutomationProcessor_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void MouseInputAutomationProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void MouseInputAutomationProcessor_process(JObject mouseActionScriptInputInterface)
{
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        LogUtil logUtil;
        CommonStrings commonStrings;
        JObject inputRobotInterface;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(JR_lit("Start - Processing Mouse Input at: "));
        jtemp3 = jtemp4.append(((Point)((void * (*)(void *))JR_method(mouseActionScriptInputInterface, "getPoint"))(mouseActionScriptInputInterface)).toString());
        jtemp2 = jtemp3.append(JR_lit(" clicks: "));
        jtemp1 = jtemp2.appendint(((int (*)(void *))JR_method(mouseActionScriptInputInterface, "getButtonClicks"))(mouseActionScriptInputInterface));
        logUtil.putF(jtemp1.toString(), JR_lit("MouseInputAutomationProcessor"), commonStrings.PROCESS);
        inputRobotInterface = ((JObject)((void * (*)(void *))JR_method(mouseActionScriptInputInterface, "getInputRobotInterface"))(mouseActionScriptInputInterface));
        
        
        if (((Point)((void * (*)(void *))JR_method(mouseActionScriptInputInterface, "getPoint"))(mouseActionScriptInputInterface)).x != -1 && ((Point)((void * (*)(void *))JR_method(mouseActionScriptInputInterface, "getPoint"))(mouseActionScriptInputInterface)).y != -1) {
            ((void (*)(void *, void *))JR_method(inputRobotInterface, "mouseMove_1"))(inputRobotInterface, ((Point)((void * (*)(void *))JR_method(mouseActionScriptInputInterface, "getPoint"))(mouseActionScriptInputInterface)));
        }
        Thread_sleep_1(((int (*)(void *))JR_method(mouseActionScriptInputInterface, "getTime"))(mouseActionScriptInputInterface));
        if (((int (*)(void *))JR_method(mouseActionScriptInputInterface, "getButtonClicks"))(mouseActionScriptInputInterface) != 0) {
            ((void (*)(void *, void *))JR_method(inputRobotInterface, "mousePress"))(inputRobotInterface, ((int (*)(void *))JR_method(mouseActionScriptInputInterface, "getButtonClicks"))(mouseActionScriptInputInterface));
            Thread_sleep_1(((int (*)(void *))JR_method(mouseActionScriptInputInterface, "getTime"))(mouseActionScriptInputInterface));
            ((void (*)(void *, void *))JR_method(inputRobotInterface, "mouseRelease"))(inputRobotInterface, ((int (*)(void *))JR_method(mouseActionScriptInputInterface, "getButtonClicks"))(mouseActionScriptInputInterface));
        }
        Thread_sleep_1(((int (*)(void *))JR_method(mouseActionScriptInputInterface, "getTime"))(mouseActionScriptInputInterface));
}


