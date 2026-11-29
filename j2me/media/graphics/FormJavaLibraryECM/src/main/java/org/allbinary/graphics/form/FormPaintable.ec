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
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "PaintableForm"
import "Graphics"

public class FormPaintable : Paintable
{
public:
   PaintableForm form;
   FormPaintable jinit_FormPaintable_1(PaintableForm form)
   {
      jinit_Paintable_0();
      {
        this.form = form;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        this.form.paint(graphics);
   }
   virtual PaintableForm getForm()
   {
        return this.form;
   }
};


void FormPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


