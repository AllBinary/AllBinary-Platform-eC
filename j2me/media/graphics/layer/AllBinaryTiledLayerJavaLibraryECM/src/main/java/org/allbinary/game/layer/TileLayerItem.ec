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
import "ABCustomItem"
import "ABCustomItemInterface"
import "AllBinaryTiledLayer"
import "BasicColor"
import "Screen"
import "Graphics"

public class TileLayerItem : ABCustomItem
{
public:
   AllBinaryTiledLayer tiledLayer;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ABCustomItemInterface") || !strcmp(jname, "CustomItemInterface") || ABCustomItem::jimplements(jname);
   }
   TileLayerItem jinit_TileLayerItem_6(JString label, AllBinaryTiledLayer tiledLayer, int layout, JString altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ABCustomItem_3(label, backgroundBasicColor, foregroundBasicColor);
        this.tiledLayer = tiledLayer;
      }
      return this;
   }
   virtual void setOwner_1_Screen(Screen owner)
   {
   }
   virtual int getMinimumWidth()
   {
        return this.tiledLayer.getWidth();
   }
   virtual int getMinimumHeight()
   {
        return this.tiledLayer.getHeight();
   }
   virtual int getMinContentHeight()
   {
        return this.tiledLayer.getHeight();
   }
   virtual int getMinContentWidth()
   {
        return this.tiledLayer.getWidth();
   }
   virtual int getPrefContentHeight(int width)
   {
        return this.tiledLayer.getHeight();
   }
   virtual int getPrefContentWidth(int height)
   {
        return this.tiledLayer.getWidth();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.tiledLayer.setPosition_3(x, y, this.tiledLayer.getZP());
        this.tiledLayer.paint(graphics);
   }
   virtual void paintUnselected(Graphics graphics, int x, int y)
   {
   }
   virtual JString getLabel()
   {
        return ABCustomItem::getLabel();
   }
};


void TileLayerItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


