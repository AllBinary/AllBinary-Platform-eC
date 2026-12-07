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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseTouchInput"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "TouchButtonLocationHelper"
import "BasicTouchButtonCellPositionFactory"
import "CommonButtons"
import "NullAnimationFactory"
import "Animation"
import "TouchButton"
import "BasicTouchInputFactory"
import "BasicArrayListUtil"

public class BasicNeededTouchButtonsBuilder : BaseTouchInput
{
public:
   LogUtil logUtil;

   void jfields_BasicNeededTouchButtonsBuilder()
   {
    this.logUtil = LogUtil_getInstance();
   }

   BasicNeededTouchButtonsBuilder jinit_BasicNeededTouchButtonsBuilder_0()
   {
      jinit_BaseTouchInput_0();
      jfields_BasicNeededTouchButtonsBuilder();
      return this;
   }
   virtual BasicArrayList getList()
   {
      NullAnimationFactory jtemp1;
      BasicTouchInputFactory jtemp2;
      BasicTouchInputFactory jtemp3;
      BasicTouchInputFactory jtemp4;
      BasicTouchInputFactory jtemp5;
      BasicArrayListUtil jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            TouchButtonLocationHelper touchButtonLocationHelper;
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory;
            CommonButtons commonButtons;
            Animation animationInterface;
            TouchButton UP;
            TouchButton DOWN;
            TouchButton LEFT;
            TouchButton RIGHT;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
            basicTouchButtonCellPositionFactory = (BasicTouchButtonCellPositionFactory { }).jinit_BasicTouchButtonCellPositionFactory_0();
            commonButtons = CommonButtons_getInstance();
            jtemp1 = NullAnimationFactory_getFactoryInstance();
            animationInterface = jtemp1.getInstance1(0);
            jtemp2 = BasicTouchInputFactory_getInstance();
            UP = (TouchButton { }).jinit_TouchButton_7(jtemp2.UP, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            jtemp3 = BasicTouchInputFactory_getInstance();
            DOWN = (TouchButton { }).jinit_TouchButton_7(jtemp3.DOWN, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            jtemp4 = BasicTouchInputFactory_getInstance();
            LEFT = (TouchButton { }).jinit_TouchButton_7(jtemp4.LEFT, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            jtemp5 = BasicTouchInputFactory_getInstance();
            RIGHT = (TouchButton { }).jinit_TouchButton_7(jtemp5.RIGHT, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(UP);
            list.add(DOWN);
            list.add(LEFT);
            list.add(RIGHT);
            { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            jtemp6 = BasicArrayListUtil_getInstance();
            return jtemp6.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void BasicNeededTouchButtonsBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


