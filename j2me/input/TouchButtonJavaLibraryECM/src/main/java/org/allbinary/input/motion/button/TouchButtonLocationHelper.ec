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
import "CommonButtons"
import "DisplayInfoSingleton"
import "StringMaker"

public class TouchButtonLocationHelper : JObject
{
public:
   int totalColumns;
   int totalRows;
   int columnsRemainder;
   int rowsRemainder;
   int columnsRemainderHalf;
   int rowsRemainderHalf;
   TouchButtonLocationHelper jinit_TouchButtonLocationHelper_0()
   {
      CommonButtons jtemp1;
      jinit_JObject_0();
      {
        int buttonSize;
        DisplayInfoSingleton displayInfo;
        jtemp1 = CommonButtons_getInstance();
        buttonSize = jtemp1.STANDARD_BUTTON_SIZE;
        displayInfo = DisplayInfoSingleton_getInstance();
        this.totalColumns = ((int) floor((((float) displayInfo.getLastWidth()) / ((float) buttonSize)) + 0.5f));
        this.totalRows = ((int) floor((((float) displayInfo.getLastHeight()) / ((float) buttonSize)) + 0.5f));
        this.columnsRemainder = displayInfo.getLastWidth() % buttonSize;
        this.columnsRemainderHalf = (this.columnsRemainder >> 1);
        this.rowsRemainder = displayInfo.getLastHeight() % buttonSize;
        this.rowsRemainderHalf = (this.rowsRemainder >> 1);
      }
      return this;
   }
   virtual int getTotalColumns()
   {
        return this.totalColumns;
   }
   virtual int getTotalRows()
   {
        return this.totalRows;
   }
   virtual int getColumnsRemainder()
   {
        return this.columnsRemainder;
   }
   virtual int getRowsRemainder()
   {
        return this.rowsRemainder;
   }
   virtual int getColumnsRemainderHalf()
   {
        return this.columnsRemainderHalf;
   }
   virtual int getRowsRemainderHalf()
   {
        return this.rowsRemainderHalf;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("totalColumns: "));
        stringBuffer.appendint(this.totalColumns);
        stringBuffer.append(JR_lit(" totalRows: "));
        stringBuffer.appendint(this.totalRows);
        stringBuffer.append(JR_lit(" columnsRemainder: "));
        stringBuffer.appendint(this.columnsRemainder);
        stringBuffer.append(JR_lit(" rowsRemainder: "));
        stringBuffer.appendint(this.rowsRemainder);
        stringBuffer.append(JR_lit(" columnsRemainderHalf: "));
        stringBuffer.appendint(this.columnsRemainderHalf);
        stringBuffer.append(JR_lit(" rowsRemainderHalf: "));
        stringBuffer.appendint(this.rowsRemainderHalf);
        return stringBuffer.toString();
   }
};


void TouchButtonLocationHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


