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
import "Paintable"
import "ColorCompositeInterface"
import "BasicColorFactory"
import "BasicColor"
import "Graphics"

public class ColorFillBasePaintable : Paintable
{
public:
   BasicColor basicColor;
   int colorP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorCompositeInterface") || !strcmp(jname, "BasicColorCompositeSetterInterface") || Paintable::jimplements(jname);
   }

   void jfields_ColorFillBasePaintable()
   {
      BasicColorFactory jtemp1;
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.WHITE;
   }
   ColorFillBasePaintable jinit_ColorFillBasePaintable_1(BasicColor basicColor)
   {
      jinit_Paintable_0();
      jfields_ColorFillBasePaintable();
      {
        this.setBasicColorP(basicColor);
      }
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
      BasicColor jtemp2;
        this.basicColor = basicColor;
        jtemp2 = this.getBasicColorP();
        this.setColor(jtemp2.intValue());
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual int getColor()
   {
        return this.colorP;
   }
   virtual void setColor(int color)
   {
        this.colorP = color;
   }
   virtual void paint(Graphics graphics)
   {
   }
};


void ColorFillBasePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


