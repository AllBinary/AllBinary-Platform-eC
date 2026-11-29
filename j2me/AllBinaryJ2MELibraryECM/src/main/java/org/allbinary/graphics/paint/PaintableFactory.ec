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
import "NullPaintable"
import "Paintable"

public class PaintableFactory : JObject
{
public:

   PaintableFactory jinit_PaintableFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Paintable getInstance()
   {
        return NullPaintable_getInstance();
   }
};


void PaintableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


