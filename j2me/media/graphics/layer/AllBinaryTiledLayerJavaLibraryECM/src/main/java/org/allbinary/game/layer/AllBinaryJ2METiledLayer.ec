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
import "AllBinaryTiledLayer"
import "TiledLayer"
import "Graphics"
import "Font"
import "CommonSeps"
import "StringMaker"

public class AllBinaryJ2METiledLayer : AllBinaryTiledLayer
{
public:
   TiledLayer tiledLayerP;
   int debugColor;
   Font font2;

   void jfields_AllBinaryJ2METiledLayer()
   {
    this.font2 = Font_getFont_3((Font_jclinit(), Font_FACE_SYSTEM), (Font_jclinit(), Font_STYLE_PLAIN), 4);
   }
   AllBinaryJ2METiledLayer jinit_AllBinaryJ2METiledLayer_4(Integer dataId, TiledLayer tiledLayer, int * * mapTwoDArray, int debugColor)
   {
      {
        jinit_AllBinaryTiledLayer_5(dataId, tiledLayer.getWidth(), tiledLayer.getHeight(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight());
        jfields_AllBinaryJ2METiledLayer();
        this.tiledLayerP = tiledLayer;
        this.debugColor = debugColor;
        this.setCells(mapTwoDArray);
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        this.tiledLayerP.paint(graphics);
   }
   virtual void paintDebug(Graphics graphics)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        Font font;
        int x;
        int y;
        int firstColumn;
        int firstRow;
        int totalColumns;
        int totalRows;
        int x0;
        int tile;
        int tileHeight;
        int tileWidth;
        CommonSeps commonSeps;
        StringMaker stringMaker;
        font = graphics.getFont();
        graphics.setFont(this.font2);
        graphics.setColor_1(this.debugColor);
        x = this.tiledLayerP.getX();
        y = this.tiledLayerP.getY();
        firstColumn = 0;
        firstRow = 0;
        totalColumns = this.tiledLayerP.getColumns();
        totalRows = this.tiledLayerP.getRows();
        x0 = x;
        tile = 0;
        tileHeight = this.tiledLayerP.getCellHeight();
        tileWidth = this.tiledLayerP.getCellWidth();
        commonSeps = CommonSeps_getInstance();
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        { int rowIndex; for (rowIndex = firstRow; rowIndex < totalRows; rowIndex++, y += tileHeight) {
            x = x0;
            { int columnIndex; for (columnIndex = firstColumn; columnIndex < totalColumns; columnIndex++, x += tileWidth) {
                tile = this.tiledLayerP.getCell(columnIndex, rowIndex);
                if (tile < 0) {
                    tile = this.tiledLayerP.getAnimatedTile(tile);
                }
                if (tile == 0) {
                    continue;
                }
                tile--;
                stringMaker.delete_(0, stringMaker.length());
                jtemp5 = stringMaker.appendint(columnIndex);
                jtemp4 = jtemp5.append(commonSeps.COMMA);
                jtemp3 = jtemp4.appendint(rowIndex);
                jtemp2 = jtemp3.append(commonSeps.COLON);
                jtemp1 = jtemp2.appendint(tile);
                graphics.drawString(jtemp1.toString(), x + 5, y + 10, 0);
            } }
        } }
        graphics.setFont(font);
   }
   virtual void moveDXY(int dx, int dy)
   {
        this.tiledLayerP.move(dx, dy);
        AllBinaryTiledLayer::moveDXY(-dx, -dy);
   }
   virtual void setPosition_3(int x, int y, int z)
   {
        this.tiledLayerP.setPosition_2(x, y);
        AllBinaryTiledLayer::setPosition_3(-x, -y, z);
   }
   virtual TiledLayer getTiledLayer()
   {
        return this.tiledLayerP;
   }
   virtual int getCellWidth()
   {
        return this.tiledLayerP.getCellWidth();
   }
   virtual int getCellHeight()
   {
        return this.tiledLayerP.getCellHeight();
   }
   virtual int getCell(int col, int row)
   {
        return this.tiledLayerP.getCell(col, row);
   }
   virtual int getColumns()
   {
        return this.tiledLayerP.getColumns();
   }
   virtual int getRows()
   {
        return this.tiledLayerP.getRows();
   }
   virtual void setCell(int col, int row, int index)
   {
        this.tiledLayerP.setCell(col, row, index);
   }
   virtual int getAnimatedTile(int animationTileIndex)
   {
        return this.tiledLayerP.getAnimatedTile(animationTileIndex);
   }
};


void AllBinaryJ2METiledLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


