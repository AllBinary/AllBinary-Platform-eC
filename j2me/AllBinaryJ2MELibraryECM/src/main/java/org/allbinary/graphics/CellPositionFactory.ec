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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CellPosition"
import "CommonStrings"
import "StringMaker"

public class CellPositionFactory : JObject
{
public:
   LogUtil logUtil;
   CellPosition NONE;
   CellPosition * * cellPositionArray;
   int columns;
   int rows;

   void jfields_CellPositionFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.NONE = (CellPosition { }).jinit_CellPosition_4(-1, -1, -1, -1);
    this.cellPositionArray = ((CellPosition * *) JR_newArray2(sizeof(CellPosition), 2, 0, 0));
   }
   CellPositionFactory jinit_CellPositionFactory_0()
   {
      jinit_JObject_0();
      jfields_CellPositionFactory();
      {
      }
      return this;
   }
   virtual void init(int columns, int rows)
   {
        CommonStrings commonStrings;
        StringMaker stringBuffer;
        commonStrings = CommonStrings_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Init: columns: "));
        stringBuffer.appendint(columns);
        stringBuffer.append(JR_lit(" rows: "));
        stringBuffer.appendint(rows);
        this.logUtil.putF(stringBuffer.toString(), this, commonStrings.INIT);
        this.cellPositionArray = ((CellPosition * *) JR_newArray2(sizeof(CellPosition), 2, columns, rows));
        this.columns = columns;
        this.rows = rows;
        { int column; for (column = 0; column < columns; column++) {
            { int row; for (row = 0; row < rows; row++) {
                this.createInstance(column, row);
            } }
        } }
   }
   virtual CellPosition getInstanceColRow(int i_column, int i_row)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { CellPosition jreturnValue = this.cellPositionArray[JR_index((void *)(this.cellPositionArray), i_column)][i_row]; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(JR_lit("columns: "));
            jtemp7 = jtemp8.appendint(this.getColumns());
            jtemp6 = jtemp7.append(JR_lit(" rows: "));
            jtemp5 = jtemp6.appendint(this.getRows());
            jtemp4 = jtemp5.append(JR_lit(" col: "));
            jtemp3 = jtemp4.appendint(i_column);
            jtemp2 = jtemp3.append(JR_lit(" row: "));
            jtemp1 = jtemp2.appendint(i_row);
            this.logUtil.put(jtemp1.toString(), this, commonStrings.GET_INSTANCE, e);
            return this.NONE;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual CellPosition createInstance(int i_column, int i_row)
   {
        CellPosition cellPositionCanBeNull;
        cellPositionCanBeNull = this.cellPositionArray[JR_index((void *)(this.cellPositionArray), i_column)][i_row];
        if (cellPositionCanBeNull == null) {
            cellPositionCanBeNull = (CellPosition { }).jinit_CellPosition_4(i_column, i_row, this.columns, this.rows);
            this.cellPositionArray[JR_index((void *)(this.cellPositionArray), i_column)][i_row] = cellPositionCanBeNull;
        }
        return cellPositionCanBeNull;
   }
   virtual int getColumns()
   {
        return this.columns;
   }
   virtual int getRows()
   {
        return this.rows;
   }
};

CellPositionFactory CellPositionFactory_SINGLETON;

void CellPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CellPositionFactory_SINGLETON = (CellPositionFactory { }).jinit_CellPositionFactory_0();
}

CellPositionFactory CellPositionFactory_getInstance()
{
        return (CellPositionFactory_jclinit(), CellPositionFactory_SINGLETON);
}


