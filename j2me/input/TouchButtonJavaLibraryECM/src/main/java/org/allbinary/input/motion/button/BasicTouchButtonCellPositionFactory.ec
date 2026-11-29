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
import "LogUtil"
import "CommonStrings"
import "CellPosition"
import "TouchButtonLocationHelper"
import "CellPositionFactory"

public class BasicTouchButtonCellPositionFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CellPosition TOP_RIGHT;
   CellPosition TOP_LEFT;
   CellPosition SECOND_FROM_TOP_LEFT;
   CellPosition SECOND_FROM_TOP_RIGHT;
   CellPosition TOP_SECOND_FROM_LEFT;
   CellPosition TOP_SECOND_FROM_RIGHT;
   CellPosition BOTTOM_RIGHT;
   CellPosition BOTTOM_SECOND_FROM_RIGHT;
   CellPosition SECOND_FROM_BOTTOM_RIGHT;
   CellPosition THIRD_FROM_BOTTOM_RIGHT;
   CellPosition FOURTH_FROM_BOTTOM_RIGHT;
   CellPosition SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT;
   CellPosition SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT;
   CellPosition SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT;
   CellPosition BOTTOM_THIRD_FROM_RIGHT;
   CellPosition BOTTOM_FOURTH_FROM_RIGHT;
   CellPosition BOTTOM_SECOND_FROM_LEFT;
   CellPosition SECOND_FROM_BOTTOM_LEFT;
   CellPosition THIRD_FROM_BOTTOM_LEFT;
   CellPosition BOTTOM_LEFT;
   CellPosition SECOND_FROM_BOTTOM_SECOND_FROM_LEFT;

   void jfields_BasicTouchButtonCellPositionFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   BasicTouchButtonCellPositionFactory jinit_BasicTouchButtonCellPositionFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicTouchButtonCellPositionFactory();
      {
        TouchButtonLocationHelper touchButtonLocationHelper;
        CellPositionFactory cellPositionFactory;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
        cellPositionFactory = CellPositionFactory_getInstance();
        cellPositionFactory.init(touchButtonLocationHelper.getTotalColumns(), touchButtonLocationHelper.getTotalRows());
        this.TOP_LEFT = cellPositionFactory.getInstanceColRow(0, 0);
        this.TOP_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 1, 0);
        this.BOTTOM_LEFT = cellPositionFactory.getInstanceColRow(0, touchButtonLocationHelper.getTotalRows() - 1);
        this.BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 1, touchButtonLocationHelper.getTotalRows() - 1);
        this.BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 2, touchButtonLocationHelper.getTotalRows() - 1);
        this.SECOND_FROM_BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 1, touchButtonLocationHelper.getTotalRows() - 2);
        this.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 2, touchButtonLocationHelper.getTotalRows() - 2);
        this.BOTTOM_SECOND_FROM_LEFT = cellPositionFactory.getInstanceColRow(1, touchButtonLocationHelper.getTotalRows() - 1);
        this.SECOND_FROM_BOTTOM_LEFT = cellPositionFactory.getInstanceColRow(0, touchButtonLocationHelper.getTotalRows() - 2);
        this.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = cellPositionFactory.getInstanceColRow(1, touchButtonLocationHelper.getTotalRows() - 2);
        if (touchButtonLocationHelper.getTotalRows() > 2) {
            this.SECOND_FROM_TOP_LEFT = cellPositionFactory.getInstanceColRow(0, 1);
            this.SECOND_FROM_TOP_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 1, 1);
        } else {
            this.SECOND_FROM_TOP_LEFT = cellPositionFactory.NONE;
            this.SECOND_FROM_TOP_RIGHT = cellPositionFactory.NONE;
        }
        if (touchButtonLocationHelper.getTotalRows() >= 4) {
            this.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 1, touchButtonLocationHelper.getTotalRows() - 3);
            this.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 1, touchButtonLocationHelper.getTotalRows() - 4);
            this.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory.getInstanceColRow(0, touchButtonLocationHelper.getTotalRows() - 3);
        } else {
            this.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE;
            this.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE;
            this.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory.NONE;
        }
        if (touchButtonLocationHelper.getTotalColumns() >= 4) {
            this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 3, touchButtonLocationHelper.getTotalRows() - 2);
            this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 4, touchButtonLocationHelper.getTotalRows() - 2);
            this.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 3, touchButtonLocationHelper.getTotalRows() - 1);
            this.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 4, touchButtonLocationHelper.getTotalRows() - 1);
            this.TOP_SECOND_FROM_LEFT = cellPositionFactory.getInstanceColRow(1, 0);
            this.TOP_SECOND_FROM_RIGHT = cellPositionFactory.getInstanceColRow(touchButtonLocationHelper.getTotalColumns() - 2, 0);
        } else {
            this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE;
            this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE;
            this.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE;
            this.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE;
            this.TOP_SECOND_FROM_LEFT = cellPositionFactory.NONE;
            this.TOP_SECOND_FROM_RIGHT = cellPositionFactory.NONE;
        }
      }
      return this;
   }
};


void BasicTouchButtonCellPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


