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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCommandCanvas"
import "Paintable"
import "ColorFillBasePaintable"
import "ColorFillPaintableFactory"
import "CommandListener"
import "AllBinaryGameLayerManager"
import "Graphics"

public class BasicPaintablesCanvas : GameCommandCanvas
{
public:
   Paintable * paintableArray;
   ColorFillBasePaintable colorFillPaintable;
   BasicPaintablesCanvas jinit_BasicPaintablesCanvas_4(JObject cmdListener, JString name, AllBinaryGameLayerManager allBinaryGameLayerManager, Paintable * paintableArray)
   {
      ColorFillPaintableFactory jtemp1;
      {
        jinit_GameCommandCanvas_4(cmdListener, name, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        this.paintableArray = paintableArray;
        jtemp1 = ColorFillPaintableFactory_getInstance();
        this.colorFillPaintable = jtemp1.getInstance2(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
      }
      return this;
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
      Paintable jtemp2;
        this.colorFillPaintable.paint(graphics);
        graphics.setColor_1_int(this.foregroundColor);
        { int index; for (index = JR_len(this.paintableArray) - 1; index >= 0; index--) {
            jtemp2 = this.paintableArray[JR_index((void *)(this.paintableArray), index)];
            jtemp2.paint(graphics);
        } }
        GameCommandCanvas::paint_1_Graphics(graphics);
   }
};


void BasicPaintablesCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


