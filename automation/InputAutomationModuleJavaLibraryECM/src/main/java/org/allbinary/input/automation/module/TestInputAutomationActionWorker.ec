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
// package org.allbinary.input.automation.module
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbstractInputAutomationWorker"
import "LogUtil"
import "InputAutomationActionInterface"
import "ImageComparatorConstraintsInterface"
import "MotionRectangleConstraintsInterface"
import "InputRobotFactory"
import "ABHashtable"
import "Set"
import "InputRobotInterface"

public class TestInputAutomationActionWorker : AbstractInputAutomationWorker
{
public:
   LogUtil logUtil;
   int sleep;

   void jfields_TestInputAutomationActionWorker()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TestInputAutomationActionWorker jinit_TestInputAutomationActionWorker_4(int sleep, JObject inputAutomationActionInterface, JObject imageComparatorConstraintsInterface, JObject motionRectangleConstraintsInterface)
   {
      {
        jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface);
        jfields_TestInputAutomationActionWorker();
        this.logUtil.putF(JR_lit("BasicTestAttackWorder"), this, this.commonStrings.CONSTRUCTOR);
        this.sleep = sleep;
      }
      return this;
   }
   virtual void processBetweenWorkers()
   {
        Thread_sleep(2000);
   }
   virtual void process()
   {
      InputRobotFactory jtemp1;
        ABHashtable hashtable;
        JObject set_;
        JObject * inputTypeNameArray;
        int size;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        jtemp1 = InputRobotFactory_getInstance();
        hashtable = jtemp1.get__0();
        set_ = hashtable.keySet();
        inputTypeNameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(inputTypeNameArray);
        { int index; for (index = 0; index < size; index++) {
            JString inputTypeNameString;
            JObject robot;
            inputTypeNameString = ((JString)(inputTypeNameArray[index]));
            robot = ((JObject)(hashtable.get_(inputTypeNameString)));
            if (this.sleep > 0) {
                Thread_sleep(this.sleep);
            }
        } }
   }
};


void TestInputAutomationActionWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


