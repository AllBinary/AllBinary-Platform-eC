/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
import "CommonButtons"
import "BasicTouchButtonCellPositionFactory"
import "TouchButton"
import "BasicTouchInputFactory"
import "TouchButtonStrafeLeftResource"
import "TouchButtonStrafeRightResource"
import "BasicArrayListUtil"

public class BuildingScrollTouchButtonsBuilder : BaseTouchInput
{
public:
   LogUtil logUtil;

   void jfields_BuildingScrollTouchButtonsBuilder()
   {
    this.logUtil = LogUtil_getInstance();
   }

   BuildingScrollTouchButtonsBuilder jinit_BuildingScrollTouchButtonsBuilder_0()
   {
      jinit_BaseTouchInput_0();
      jfields_BuildingScrollTouchButtonsBuilder();
      return this;
   }
   virtual BasicArrayList getList()
   {
      BasicTouchInputFactory jtemp1;
      BasicTouchInputFactory jtemp2;
      BasicArrayListUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            TouchButtonLocationHelper touchButtonLocationHelper;
            CommonButtons commonButtons;
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory;
            TouchButton LEFT;
            TouchButton RIGHT;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
            commonButtons = CommonButtons_getInstance();
            basicTouchButtonCellPositionFactory = (BasicTouchButtonCellPositionFactory { }).jinit_BasicTouchButtonCellPositionFactory_0();
            jtemp1 = BasicTouchInputFactory_getInstance();
            LEFT = TouchButton_createButton(jtemp1.LEFT, TouchButtonStrafeLeftResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            jtemp2 = BasicTouchInputFactory_getInstance();
            RIGHT = TouchButton_createButton(jtemp2.RIGHT, TouchButtonStrafeRightResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(LEFT);
            list.add(RIGHT);
            { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            jtemp3 = BasicArrayListUtil_getInstance();
            return jtemp3.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void BuildingScrollTouchButtonsBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


