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
import "BasicColorSetUtil"
import "BasicColorFactory"
import "BasicColor"
import "Graphics"

public class SWTBlackPaintable : Paintable
{
public:
   BasicColorSetUtil basicSetColorUtil;
   BasicColor BLACK;

   void jfields_SWTBlackPaintable()
   {
      BasicColorFactory jtemp1;
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.BLACK = jtemp1.BLACK;
   }

   SWTBlackPaintable jinit_SWTBlackPaintable_0()
   {
      jinit_Paintable_0();
      jfields_SWTBlackPaintable();
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        this.basicSetColorUtil.setBasicColorP(graphics, this.BLACK);
   }
};


void SWTBlackPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


