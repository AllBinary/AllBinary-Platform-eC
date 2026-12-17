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
import "V"
import "StringMaker"
import "CommonSeps"

public class CellPosition : JObject
{
public:
   int id;
   int column;
   int row;
   CellPosition jinit_CellPosition_4(int column, int row, int columns, int rows)
   {
      jinit_JObject_0();
      {
        this.column = column;
        this.row = row;
        this.id = (row * columns) + column;
      }
      return this;
   }
   virtual int getColumn()
   {
        return this.column;
   }
   virtual int getRow()
   {
        return this.row;
   }
   virtual JString toString()
   {
        return CellPosition_toStringColRow(this.getColumn(), this.getRow());
   }
   virtual int getId()
   {
        return this.id;
   }
};


void CellPosition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString CellPosition_toStringCellPosition(CellPosition basicGeographicMapCellPosition)
{
        return CellPosition_toStringColRow(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
}

JString CellPosition_toStringColRow(int i_column, int i_row)
{
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        stringBuffer.append(commonSeps.PARENTHESIS_OPEN);
        stringBuffer.appendint(i_column);
        stringBuffer.append(commonSeps.COMMA);
        stringBuffer.appendint(i_row);
        stringBuffer.append(commonSeps.PARENTHESIS_CLOSE);
        return stringBuffer.toString();
}


