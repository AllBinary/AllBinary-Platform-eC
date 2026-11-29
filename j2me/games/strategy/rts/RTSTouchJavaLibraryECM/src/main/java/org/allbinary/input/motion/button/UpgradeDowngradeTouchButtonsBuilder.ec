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
import "CellPositionFactory"
import "BasicTouchButtonCellPositionFactory"
import "CommonButtons"
import "TouchButton"
import "BasicTouchInputFactory"
import "TouchButtonUpgradeResource"
import "TouchButtonDowngradeResource"
import "BasicArrayListUtil"

public class UpgradeDowngradeTouchButtonsBuilder : BaseTouchInput
{
public:
   LogUtil logUtil;

   void jfields_UpgradeDowngradeTouchButtonsBuilder()
   {
    this.logUtil = LogUtil_getInstance();
   }

   UpgradeDowngradeTouchButtonsBuilder jinit_UpgradeDowngradeTouchButtonsBuilder_0()
   {
      jinit_BaseTouchInput_0();
      jfields_UpgradeDowngradeTouchButtonsBuilder();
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
            CellPositionFactory cellPositionFactory;
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
            cellPositionFactory = CellPositionFactory_getInstance();
            basicTouchButtonCellPositionFactory = (BasicTouchButtonCellPositionFactory { }).jinit_BasicTouchButtonCellPositionFactory_0();
            if (basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT != cellPositionFactory.NONE && basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT != cellPositionFactory.NONE) {
                CommonButtons commonButtons;
                TouchButton UP;
                TouchButton DOWN;
                commonButtons = CommonButtons_getInstance();
                jtemp1 = BasicTouchInputFactory_getInstance();
                UP = TouchButton_createButton(jtemp1.SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                jtemp2 = BasicTouchInputFactory_getInstance();
                DOWN = TouchButton_createButton(jtemp2.SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource_getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                list.add(UP);
                list.add(DOWN);
            }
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


void UpgradeDowngradeTouchButtonsBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


