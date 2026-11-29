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
import "CommonLabels"
import "InputRobotInterface"
import "TimeDelayHelper"
import "KeyboardActionScriptInputInterface"

public class KeyboardInputAutomationProcessor : JObject
{
public:
   KeyboardInputAutomationProcessor jinit_KeyboardInputAutomationProcessor_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void KeyboardInputAutomationProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void KeyboardInputAutomationProcessor_process(JObject keyActionScriptInputInterface)
{
      CommonLabels jtemp1;
        LogUtil logUtil;
        CommonStrings commonStrings;
        JObject inputRobotInterface;
        Integer * integer;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        jtemp1 = CommonLabels_getInstance();
        logUtil.putF(JR_concat(JR_ofString(jtemp1.START), JR_ofString(((JString)((void * (*)(void *))JR_method(keyActionScriptInputInterface, "toString"))(keyActionScriptInputInterface)))), JR_lit("KeyInputAutomationProcessor"), commonStrings.PROCESS);
        inputRobotInterface = ((JObject)((void * (*)(void *))JR_method(keyActionScriptInputInterface, "getInputRobotInterface"))(keyActionScriptInputInterface));
        integer = ((Integer *)((void * (*)(void *))JR_method(keyActionScriptInputInterface, "getKeyArray"))(keyActionScriptInputInterface));
        if (((int (*)(void *))JR_method(keyActionScriptInputInterface, "getDelayBetweenKeys"))(keyActionScriptInputInterface) == 0) {
            
            { int index; for (index = 0; index < JR_len(((Integer *)((void * (*)(void *))JR_method(keyActionScriptInputInterface, "getKeyArray"))(keyActionScriptInputInterface))); index++) {
                if (((bool (*)(void *))JR_method(keyActionScriptInputInterface, "isPress"))(keyActionScriptInputInterface)) {
                    ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyPress"))(inputRobotInterface, integer[index]);
                }
            } }
            Thread_sleep_1(((int (*)(void *))JR_method(keyActionScriptInputInterface, "getTime"))(keyActionScriptInputInterface));
            
            { int index; for (index = JR_len(((Integer *)((void * (*)(void *))JR_method(keyActionScriptInputInterface, "getKeyArray"))(keyActionScriptInputInterface))) - 1; index >= 0; index--) {
                if (((bool (*)(void *))JR_method(keyActionScriptInputInterface, "isRelease"))(keyActionScriptInputInterface)) {
                    ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyRelease"))(inputRobotInterface, integer[index]);
                }
            } }
        } else {
            
            { int index; for (index = 0; index < JR_len(((Integer *)((void * (*)(void *))JR_method(keyActionScriptInputInterface, "getKeyArray"))(keyActionScriptInputInterface))); index++) {
                TimeDelayHelper timeHelper;
                int toLong;
                if (((bool (*)(void *))JR_method(keyActionScriptInputInterface, "isPress"))(keyActionScriptInputInterface)) {
                    ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyPress"))(inputRobotInterface, integer[index]);
                }
                Thread_sleep_1(((int (*)(void *))JR_method(keyActionScriptInputInterface, "getTime"))(keyActionScriptInputInterface));
                if (((bool (*)(void *))JR_method(keyActionScriptInputInterface, "isRelease"))(keyActionScriptInputInterface)) {
                    ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyRelease"))(inputRobotInterface, integer[index]);
                }
                timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(((int (*)(void *))JR_method(keyActionScriptInputInterface, "getDelayBetweenKeys"))(keyActionScriptInputInterface));
                toLong = 0;
                while (!timeHelper.isTimeTNT() || toLong > 6000) {
                    toLong++;
                    Thread_sleep_1(50);
                }
            } }
        }
}


