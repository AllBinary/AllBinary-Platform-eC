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
// package org.allbinary.media.image.comparison.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionRectanglesResultsListener"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "BasicArrayListD"
import "MotionRectanglesResultsEvent"
import "AllBinaryEventObject"
import "TimeDelayHelper"
import "MotionRectangles"
import "Rectangle"
import "InputRobotFactory"
import "ABHashtable"
import "InputRobotInterface"
import "TempInputRobotNames"
import "InputEvent"
import "KeyEvent"
import "CommonLabels"

public class TestInputForMotionRectanglesResultsWorker : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   int64 index;
   bool running;
   BasicArrayList motionRectanglesVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MotionRectanglesResultsListener") || !strcmp(jname, "BasicEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_TestInputForMotionRectanglesResultsWorker()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TestInputForMotionRectanglesResultsWorker jinit_TestInputForMotionRectanglesResultsWorker_0()
   {
      jinit_JObject_0();
      jfields_TestInputForMotionRectanglesResultsWorker();
      {
        this.motionRectanglesVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual BasicArrayList getMotionRectanglesVector()
   {
        return this.motionRectanglesVector;
   }
   virtual void onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent motionRectanglesImageComparisonResultsEvent)
   {
      BasicArrayList jtemp1;
        jtemp1 = this.getMotionRectanglesVector();
        jtemp1.add(motionRectanglesImageComparisonResultsEvent.getMotionRectangles());
        this.run();
   }
   virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
   {
        this.onMotionRectanglesImageComparisonResultsEvent(((MotionRectanglesResultsEvent)(allBinaryEventObject)));
   }
   virtual bool isRunning()
   {
        return this.running;
   }
   virtual void setRunning(bool running)
   {
        this.running = running;
   }
   virtual void run()
   {
      BasicArrayList jtemp2;
      InputRobotFactory jtemp3;
      JString jtemp5;
      BasicArrayList jtemp6;
      CommonLabels jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TimeDelayHelper timeHelper;
            MotionRectangles motionRectangles;
            BasicArrayList motionRectangleVector;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT();
            jtemp2 = this.getMotionRectanglesVector();
            motionRectangles = ((MotionRectangles)(jtemp2.get_(0)));
            motionRectangleVector = motionRectangles.getVector();
            if (motionRectangleVector.size() > 0) {
                Rectangle rectangle;
                ABHashtable robotHashtable;
                JObject * inputTypeNameArray;
                int size;
                rectangle = ((Rectangle)(motionRectangleVector.get_(0)));
                jtemp3 = InputRobotFactory_getInstance();
                robotHashtable = jtemp3.get__0();
                
                inputTypeNameArray = ((JObject *)((void * (*)(void *))JR_method(robotHashtable.keySet(), "toArray"))(robotHashtable.keySet()));
                size = JR_len(inputTypeNameArray);
                { int index; for (index = 0; index < size; index++) {
                    JString inputTypeNameString;
                    JObject inputRobotInterface;
                    inputTypeNameString = ((JString)(inputTypeNameArray[index]));
                    inputRobotInterface = ((JObject)(robotHashtable.get_(inputTypeNameString)));
                    ((void (*)(void *, void *))JR_method(inputRobotInterface, "mouseMoveToTarget_1"))(inputRobotInterface, rectangle);
                    jtemp5 = ((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface));
                    if (jtemp5.compareTo((TempInputRobotNames_jclinit(), TempInputRobotNames_DX_NAME)) == 0) {
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "mousePress"))(inputRobotInterface, InputEvent_BUTTON1_MASK);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "mouseRelease"))(inputRobotInterface, InputEvent_BUTTON1_MASK);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "mousePress"))(inputRobotInterface, InputEvent_BUTTON2_MASK);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "mouseRelease"))(inputRobotInterface, InputEvent_BUTTON2_MASK);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "mousePress"))(inputRobotInterface, InputEvent_BUTTON3_MASK);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "mouseRelease"))(inputRobotInterface, InputEvent_BUTTON3_MASK);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyPress"))(inputRobotInterface, KeyEvent_VK_1);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyRelease"))(inputRobotInterface, KeyEvent_VK_1);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyPress"))(inputRobotInterface, KeyEvent_VK_2);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyRelease"))(inputRobotInterface, KeyEvent_VK_2);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyPress"))(inputRobotInterface, KeyEvent_VK_3);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyRelease"))(inputRobotInterface, KeyEvent_VK_3);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyPress"))(inputRobotInterface, KeyEvent_VK_4);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyRelease"))(inputRobotInterface, KeyEvent_VK_4);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyPress"))(inputRobotInterface, KeyEvent_VK_F1);
                        Thread_sleep(300);
                        ((void (*)(void *, void *))JR_method(inputRobotInterface, "keyRelease"))(inputRobotInterface, KeyEvent_VK_F1);
                    }
                } }
            }
            this.index++;
            jtemp6 = this.getMotionRectanglesVector();
            jtemp6.remove(motionRectangles);
            jtemp7 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp7.ELAPSED), JR_ofLong(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void TestInputForMotionRectanglesResultsWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


