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
// package org.allbinary.game.paint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ColorFillBasePaintable"
import "DisplayInfoSingleton"
import "BasicColor"
import "Graphics"

public class ColorFillPaintable : ColorFillBasePaintable
{
public:
   DisplayInfoSingleton displayInfoSingleton;

   void jfields_ColorFillPaintable()
   {
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
   }
   ColorFillPaintable jinit_ColorFillPaintable_1(BasicColor basicColor)
   {
      {
        jinit_ColorFillBasePaintable_1(basicColor);
        jfields_ColorFillPaintable();
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        graphics.setColor_1_int(this.colorP);
        graphics.fillRect_4_intintintint(0, 0, this.displayInfoSingleton.getLastWidth(), this.displayInfoSingleton.getLastHeight());
   }
};


void ColorFillPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


