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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GeographicMapCellPosition"
import "BasicGeographicMap"
import "GeographicMapCellPositionFactoryInterface"
import "AllBinaryTiledLayer"
import "CommonSeps"
import "StringMaker"
import "GeographicMapCellPositionFactoryInitVisitorInterface"

public class BasicGeographicMapCellPositionFactory : JObject
{
public:
   LogUtil logUtil;
   GeographicMapCellPosition * * geographicMapCellPositionArray;
   BasicGeographicMap geographicMapInterface;
   JObject geographicMapCellPositionFactoryInterface;
   int columns;
   int rows;
   AllBinaryTiledLayer tiledLayer;

   void jfields_BasicGeographicMapCellPositionFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicGeographicMapCellPositionFactory jinit_BasicGeographicMapCellPositionFactory_1(BasicGeographicMap geographicMapInterface)
   {
      jinit_JObject_0();
      jfields_BasicGeographicMapCellPositionFactory();
      {
        this.geographicMapInterface = geographicMapInterface;
        this.geographicMapCellPositionFactoryInterface = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface();
        this.tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        this.columns = this.tiledLayer.getColumns();
        this.rows = this.tiledLayer.getRows();
        this.geographicMapCellPositionArray = ((GeographicMapCellPosition * *) JR_newArray2(sizeof(GeographicMapCellPosition), 2, this.rows, this.columns));
        this.init();
      }
      return this;
   }
   void init()
   {
        AllBinaryTiledLayer tiledLayer;
        int columns;
        int rows;
        int width;
        int height;
        tiledLayer = this.tiledLayer;
        columns = this.getColumns();
        rows = this.getRows();
        width = tiledLayer.getCellWidth();
        height = tiledLayer.getCellHeight();
        { int column; for (column = 0; column < columns; column++) {
            { int row; for (row = 0; row < rows; row++) {
                this.createInstance(column, row, width, height);
            } }
        } }
   }
   virtual void visit(JObject geographicMapCelPositionFactoryInitVisitorInterface)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        AllBinaryTiledLayer tiledLayer;
        int columns;
        int rows;
        tiledLayer = this.tiledLayer;
        columns = this.getColumns();
        rows = this.getRows();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GeographicMapCellPosition cellPosition;
            cellPosition = null;
            { int column; for (column = 0; column < columns; column++) {
                { int row; for (row = 0; row < rows; row++) {
                    cellPosition = this.getAt(column, row);
                    ((void (*)(void *, void *, void *))JR_method(geographicMapCelPositionFactoryInitVisitorInterface, "visit"))(geographicMapCelPositionFactoryInitVisitorInterface, tiledLayer, cellPosition);
                } }
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonSeps commonSeps;
            commonSeps = CommonSeps_getInstance();
            jtemp7 = (StringMaker { }).jinit_StringMaker_0();
            jtemp6 = jtemp7.append(commonSeps.BRACKET_OPEN);
            jtemp5 = jtemp6.appendint(rows);
            jtemp4 = jtemp5.append(commonSeps.BRACKET_CLOSE);
            jtemp3 = jtemp4.append(commonSeps.BRACKET_OPEN);
            jtemp2 = jtemp3.appendint(columns);
            jtemp1 = jtemp2.append(commonSeps.BRACKET_CLOSE);
            this.logUtil.put(jtemp1.toString(), this, JR_lit("visit"), e);
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual GeographicMapCellPosition getAt(int i_column, int i_row)
   {
        return this.geographicMapCellPositionArray[JR_index((void *)(this.geographicMapCellPositionArray), i_row)][i_column];
   }
   virtual GeographicMapCellPosition getInstance1(GeographicMapCellPosition anotherMapGeographicMapCellPosition)
   {
        return this.getAt(anotherMapGeographicMapCellPosition.getColumn(), anotherMapGeographicMapCellPosition.getRow());
   }
   virtual GeographicMapCellPosition createInstance(int i_column, int i_row, int width, int height)
   {
        JObject cellPositionCanBeNull;
        cellPositionCanBeNull = this.geographicMapCellPositionArray[JR_index((void *)(this.geographicMapCellPositionArray), i_row)][i_column];
        if (cellPositionCanBeNull == null) {
            cellPositionCanBeNull = ((GeographicMapCellPosition)((void * (*)(void *, void *, int, int, int, int, int, int))JR_method(this.geographicMapCellPositionFactoryInterface, "getInstance7"))(this.geographicMapCellPositionFactoryInterface, this.geographicMapInterface, i_column, i_row, this.columns, this.rows, width, height));
            this.geographicMapCellPositionArray[JR_index((void *)(this.geographicMapCellPositionArray), i_row)][i_column] = ((GeographicMapCellPosition)(cellPositionCanBeNull));
        }
        return ((GeographicMapCellPosition)(cellPositionCanBeNull));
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


void BasicGeographicMapCellPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


