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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "Layer"
import "Graphics"
import "PaintableInterface"

public class PaintableLayerComposite : Paintable
{
public:
   Layer * paintableArray;
   PaintableLayerComposite jinit_PaintableLayerComposite_1(Layer * paintableArray)
   {
      jinit_Paintable_0();
      {
        this.paintableArray = paintableArray;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
      Layer jtemp1;
        
        { int index; for (index = JR_len(this.paintableArray); --index >= 0; ) {
            jtemp1 = this.paintableArray[JR_index((void *)(this.paintableArray), index)];
            jtemp1.paint(graphics);
        } }
   }
   virtual void paintThreed(Graphics graphics)
   {
        JObject paintableInterface;
        paintableInterface = null;
        
        { int index; for (index = JR_len(this.paintableArray); --index >= 0; ) {
            paintableInterface = ((JObject)(this.paintableArray[JR_index((void *)(this.paintableArray), index)]));
            ((void (*)(void *, void *))JR_method(paintableInterface, "paintThreed"))(paintableInterface, graphics);
        } }
   }
};


void PaintableLayerComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


