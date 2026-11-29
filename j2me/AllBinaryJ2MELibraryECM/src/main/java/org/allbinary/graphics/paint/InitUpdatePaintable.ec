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
import "InitUpdatePaintableInterface"

public class InitUpdatePaintable : Paintable
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InitUpdatePaintableInterface") || !strcmp(jname, "InitInterface") || !strcmp(jname, "UpdateInterface") || !strcmp(jname, "PaintableInterface") || Paintable::jimplements(jname);
   }
   InitUpdatePaintable jinit_InitUpdatePaintable_0()
   {
      jinit_Paintable_0();
      {
      }
      return this;
   }
   virtual void init()
   {
   }
   virtual void update()
   {
   }
};


void InitUpdatePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


