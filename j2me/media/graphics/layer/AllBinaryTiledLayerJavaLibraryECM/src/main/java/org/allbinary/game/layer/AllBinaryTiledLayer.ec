/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Layer"
import "NamedInterface"
import "PaintableInterface"
import "StringMaker"
import "Graphics"

public class AllBinaryTiledLayer : Layer
{
public:
   int cellWidth;
   int cellHeight;
   int halfWidth;
   int halfHeight;
   int halfCellWidth;
   int halfCellHeight;
   Integer dataId;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "NamedInterface") || !strcmp(jname, "PaintableInterface") || Layer::jimplements(jname);
   }
   AllBinaryTiledLayer jinit_AllBinaryTiledLayer_5(Integer dataId, int width, int height, int cellWidth, int cellHeight)
   {
      {
        jinit_Layer_2(0, 0);
        this.dataId = dataId;
        this.setLayerWidth(width);
        this.setLayerHeight(height);
        Layer::setPosition(0, 0, 0);
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.halfWidth = (this.getWidth() >> 1);
        this.halfHeight = (this.getHeight() >> 1);
        this.halfCellWidth = (cellWidth >> 1);
        this.halfCellHeight = (cellHeight >> 1);
      }
      return this;
   }
   virtual void setCells(int * * mapTwoDArray)
   {
        StringMaker stringBuffer;
        int rows;
        int columns;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Start: r: "));
        stringBuffer.appendint(JR_len(mapTwoDArray));
        stringBuffer.append(JR_lit(" c: "));
        stringBuffer.appendint(JR_len(mapTwoDArray[JR_index((void *)(mapTwoDArray), 0)]));
        stringBuffer.append(JR_lit(" rows: "));
        stringBuffer.appendint(this.getRows());
        stringBuffer.append(JR_lit(" columns: "));
        stringBuffer.appendint(this.getColumns());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("setCells"));
        rows = this.getRows();
        columns = this.getColumns();
        { int col; for (col = 0; col < columns; col++) {
            { int row; for (row = 0; row < rows; row++) {
                this.setCell(col, row, mapTwoDArray[JR_index((void *)(mapTwoDArray), row)][col]);
            } }
        } }
   }
   virtual void updateCells(int * * mapTwoDArray, int fromTileId, int toTileId)
   {
        int rows;
        int columns;
        rows = this.getRows();
        columns = this.getColumns();
        { int col; for (col = 0; col < columns; col++) {
            { int row; for (row = 0; row < rows; row++) {
                if (fromTileId == mapTwoDArray[JR_index((void *)(mapTwoDArray), row)][col]) {
                    mapTwoDArray[JR_index((void *)(mapTwoDArray), row)][col] = toTileId;
                    this.setCell(col, row, mapTwoDArray[JR_index((void *)(mapTwoDArray), row)][col]);
                }
            } }
        } }
   }
   virtual JString getName()
   {
        
        return JR_getClass(this).getName();
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual int getX2()
   {
        return this.x + this.getWidth();
   }
   virtual int getY2()
   {
        return this.y + this.getHeight();
   }
   virtual int getZ2()
   {
        return ((int) (this.z + this.getDepth()));
   }
   virtual int getCellWidth()
   {
        return this.cellWidth;
   }
   virtual int getCellHeight()
   {
        return this.cellHeight;
   }
   virtual int getCell(int col, int row)
   {
        return -1;
   }
   virtual int getColumns()
   {
        return -1;
   }
   virtual int getRows()
   {
        return -1;
   }
   virtual void setCell(int col, int row, int tileIndex)
   {
   }
   virtual int getHalfWidth()
   {
        return this.halfWidth;
   }
   virtual int getHalfHeight()
   {
        return this.halfHeight;
   }
   virtual Integer getDataId()
   {
        return this.dataId;
   }
   virtual int getHalfCellWidth()
   {
        return this.halfCellWidth;
   }
   virtual int getHalfCellHeight()
   {
        return this.halfCellHeight;
   }
   virtual bool isOnTileLayer(int column, int row)
   {
        if (this.getColumns() > column && this.getRows() > row && row >= 0 && column >= 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual int getAnimatedTile(int animationTileIndex)
   {
        return animationTileIndex;
   }
};


void AllBinaryTiledLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


