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
// package org.allbinary.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "PreLogUtil"
import "MotionGestureConfigurationFactory"
import "MotionGestureConfiguration"
import "TouchMotionGestureFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "DiagonalDownLeftTouchInputToGameKeyEventAction"
import "DiagonalDownRightTouchInputToGameKeyEventAction"
import "DiagonalUpLeftTouchInputToGameKeyEventAction"
import "DiagonalUpRightTouchInputToGameKeyEventAction"
import "LeftTouchInputToGameKeyEventAction"
import "RightTouchInputToGameKeyEventAction"
import "DownTouchInputToGameKeyEventAction"
import "UpTouchInputToGameKeyEventAction"
import "ReleaseTouchInputToGameKeyEventAction"

public class CompleteMotionGestureInputToGameMotionGestureInput : JObject
{
public:
   LogUtil logUtil;

   void jfields_CompleteMotionGestureInputToGameMotionGestureInput()
   {
    this.logUtil = LogUtil_getInstance();
   }

   CompleteMotionGestureInputToGameMotionGestureInput jinit_CompleteMotionGestureInputToGameMotionGestureInput_0()
   {
      jinit_JObject_0();
      jfields_CompleteMotionGestureInputToGameMotionGestureInput();
      return this;
   }
   virtual void init()
   {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            MotionGestureConfiguration motionGestureConfiguration;
            TouchMotionGestureFactory touchMotionGestureFactory;
            BasicArrayList list;
            PreLogUtil_put(JR_lit("Compound Motion Gestures"), this, commonStrings.INIT);
            motionGestureConfiguration = MotionGestureConfigurationFactory_getInstance();
            touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.DIAGONAL_DOWN_LEFT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalDownLeftTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalDownRightTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.DIAGONAL_UP_LEFT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalUpLeftTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.DIAGONAL_UP_RIGHT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalUpRightTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.LEFT);
            motionGestureConfiguration.addMotionGestureAction(list, LeftTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.RIGHT);
            motionGestureConfiguration.addMotionGestureAction(list, RightTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.DOWN);
            motionGestureConfiguration.addMotionGestureAction(list, DownTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.UP);
            motionGestureConfiguration.addMotionGestureAction(list, UpTouchInputToGameKeyEventAction_getInstance());
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            list.add(touchMotionGestureFactory.RELEASED);
            motionGestureConfiguration.addMotionGestureAction(list, ReleaseTouchInputToGameKeyEventAction_getInstance());
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

CompleteMotionGestureInputToGameMotionGestureInput CompleteMotionGestureInputToGameMotionGestureInput_instance;

void CompleteMotionGestureInputToGameMotionGestureInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CompleteMotionGestureInputToGameMotionGestureInput_instance = (CompleteMotionGestureInputToGameMotionGestureInput { }).jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
}

CompleteMotionGestureInputToGameMotionGestureInput CompleteMotionGestureInputToGameMotionGestureInput_getInstance()
{
        return (CompleteMotionGestureInputToGameMotionGestureInput_jclinit(), CompleteMotionGestureInputToGameMotionGestureInput_instance);
}


