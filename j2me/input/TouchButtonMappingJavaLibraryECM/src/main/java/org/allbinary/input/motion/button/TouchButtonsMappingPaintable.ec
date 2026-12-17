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
import "Paintable"
import "LogUtil"
import "TouchButtonLocationHelper"
import "BasicColor"
import "CommonStrings"
import "CellPositionFactory"
import "CommonButtons"
import "TouchButton"
import "BasicTouchInputFactory"
import "TouchButtonBlankResource"
import "Graphics"

public class TouchButtonsMappingPaintable : Paintable
{
public:
   LogUtil logUtil;
   int foregroundColor;
   Paintable * * paintableTable;
   TouchButtonLocationHelper touchButtonLocationHelper;

   void jfields_TouchButtonsMappingPaintable()
   {
    this.logUtil = LogUtil_getInstance();
    this.paintableTable = ((Paintable * *) JR_newArray2(sizeof(Paintable), 2, 0, 0));
    this.touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
   }
   TouchButtonsMappingPaintable jinit_TouchButtonsMappingPaintable_1(BasicColor basicColor)
   {
      jinit_Paintable_0();
      jfields_TouchButtonsMappingPaintable();
      {
        this.foregroundColor = basicColor.intValue();
        this.init();
      }
      return this;
   }
   void init()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.paintableTable = (void *)(this.createPaintableTable());
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("updateRectangle"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   Paintable * * createPaintableTable()
   {
      BasicTouchInputFactory jtemp1;
        int totalColumns;
        int totalRows;
        Paintable * * paintableTable;
        CellPositionFactory cellPositionFactory;
        CommonButtons commonButtons;
        totalColumns = this.touchButtonLocationHelper.getTotalColumns();
        totalRows = this.touchButtonLocationHelper.getTotalRows();
        paintableTable = ((Paintable * *) JR_newArray2(sizeof(Paintable), 2, totalColumns, totalRows));
        cellPositionFactory = CellPositionFactory_getInstance();
        commonButtons = CommonButtons_getInstance();
        { int index; for (index = totalColumns - 1; index >= 0; index--) {
            { int rowIndex; for (rowIndex = totalRows - 1; rowIndex >= 0; rowIndex--) {
                jtemp1 = BasicTouchInputFactory_getInstance();
                this.paintableTable[JR_index((void *)(this.paintableTable), index)][rowIndex] = TouchButton_createButton(jtemp1.NONE, TouchButtonBlankResource_getInstance(), commonButtons.NORMAL_BUTTON, cellPositionFactory.getInstanceColRow(index, rowIndex), this.touchButtonLocationHelper.getColumnsRemainderHalf(), this.touchButtonLocationHelper.getRowsRemainderHalf());
            } }
        } }
        return paintableTable;
   }
   virtual void paint(Graphics graphics)
   {
      Paintable jtemp2;
        int totalColumns;
        int totalRows;
        totalColumns = this.touchButtonLocationHelper.getTotalColumns();
        totalRows = this.touchButtonLocationHelper.getTotalRows();
        { int index; for (index = totalColumns - 1; index >= 0; index--) {
            { int rowIndex; for (rowIndex = totalRows - 1; rowIndex >= 0; rowIndex--) {
                jtemp2 = this.paintableTable[JR_index((void *)(this.paintableTable), index)][rowIndex];
                jtemp2.paint(graphics);
            } }
        } }
   }
};


void TouchButtonsMappingPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


