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
// package org.allbinary.graphics.paint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "PaintableInterface"
import "Graphics"

public class PaintableComposite : Paintable
{
public:
   JObject * paintableArray;
   PaintableComposite jinit_PaintableComposite_1(JObject * paintableArray)
   {
      jinit_Paintable_0();
      {
        this.paintableArray = paintableArray;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        { int index; for (index = JR_len(this.paintableArray) - 1; index >= 0; index--) {
            ((void (*)(void *, void *))JR_method(this.paintableArray[index], "paint"))(this.paintableArray[index], graphics);
        } }
   }
   virtual void paintThreed(Graphics graphics)
   {
        { int index; for (index = JR_len(this.paintableArray) - 1; index >= 0; index--) {
            ((void (*)(void *, void *))JR_method(this.paintableArray[index], "paintThreed"))(this.paintableArray[index], graphics);
        } }
   }
};


void PaintableComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


