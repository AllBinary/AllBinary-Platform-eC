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
// package org.allbinary.graphics.j2me.workarea.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GPoint"

public class Grid : JObject
{
public:
   GPoint grid;
   bool isGridOn;
   bool isGridPossible;
   int zoom;
   bool isChanged;

   void jfields_Grid()
   {
    this.isGridOn = true;
    this.isGridPossible = false;
    this.zoom = 3;
    this.isChanged = true;
   }
   Grid jinit_Grid_0()
   {
      jinit_JObject_0();
      jfields_Grid();
      {
      }
      return this;
   }
   Grid jinit_Grid_1(Grid grid)
   {
      jinit_JObject_0();
      jfields_Grid();
      {
        this.grid = grid.grid;
        this.showGrid(grid.isGridOn);
        this.isGridPossible = grid.isGridPossible;
        this.setZoom(grid.getZoom());
      }
      return this;
   }
   virtual bool isGridOn()
   {
        return this.isGridOn;
   }
   virtual bool isGridPossible()
   {
        return this.isGridPossible;
   }
   virtual GPoint getGrid()
   {
        return this.grid;
   }
   virtual int getZoom()
   {
        return this.zoom;
   }
   virtual void showGrid(bool value)
   {
        this.isGridOn = value;
   }
   virtual void setZoom(int zoom)
   {
        this.zoom = zoom;
        if (this.zoom < 1) {
            zoom = 1;
        }
        this.isChanged = true;
   }
};


void Grid_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


