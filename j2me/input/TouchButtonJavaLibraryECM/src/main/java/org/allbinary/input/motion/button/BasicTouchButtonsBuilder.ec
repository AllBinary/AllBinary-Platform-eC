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
import "CommonButtons"
import "TouchButtonLocationHelper"
import "BasicTouchButtonCellPositionFactory"
import "TouchButton"
import "BasicTouchInputFactory"
import "TouchButtonUpResource"
import "TouchButtonDownResource"
import "TouchButtonTurnLeftResource"
import "TouchButtonTurnRightResource"
import "BasicArrayListUtil"

public class BasicTouchButtonsBuilder : BaseTouchInput
{
public:
   LogUtil logUtil;

   void jfields_BasicTouchButtonsBuilder()
   {
    this.logUtil = LogUtil_getInstance();
   }

   BasicTouchButtonsBuilder jinit_BasicTouchButtonsBuilder_0()
   {
      jinit_BaseTouchInput_0();
      jfields_BasicTouchButtonsBuilder();
      return this;
   }
   virtual BasicArrayList getList()
   {
      BasicTouchInputFactory jtemp1;
      BasicTouchInputFactory jtemp2;
      BasicTouchInputFactory jtemp3;
      BasicTouchInputFactory jtemp4;
      BasicArrayListUtil jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            CommonButtons commonButtons;
            TouchButtonLocationHelper touchButtonLocationHelper;
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory;
            TouchButton UP;
            TouchButton DOWN;
            TouchButton LEFT;
            TouchButton RIGHT;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            commonButtons = CommonButtons_getInstance();
            touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
            basicTouchButtonCellPositionFactory = (BasicTouchButtonCellPositionFactory { }).jinit_BasicTouchButtonCellPositionFactory_0();
            jtemp1 = BasicTouchInputFactory_getInstance();
            UP = TouchButton_createButton(jtemp1.UP, TouchButtonUpResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            jtemp2 = BasicTouchInputFactory_getInstance();
            DOWN = TouchButton_createButton(jtemp2.DOWN, TouchButtonDownResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            jtemp3 = BasicTouchInputFactory_getInstance();
            LEFT = TouchButton_createButton(jtemp3.SPECIAL_BUTTON_FOUR, TouchButtonTurnLeftResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            jtemp4 = BasicTouchInputFactory_getInstance();
            RIGHT = TouchButton_createButton(jtemp4.SPECIAL_BUTTON_THREE, TouchButtonTurnRightResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(UP);
            list.add(LEFT);
            list.add(RIGHT);
            list.add(DOWN);
            { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            jtemp5 = BasicArrayListUtil_getInstance();
            return jtemp5.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void BasicTouchButtonsBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


