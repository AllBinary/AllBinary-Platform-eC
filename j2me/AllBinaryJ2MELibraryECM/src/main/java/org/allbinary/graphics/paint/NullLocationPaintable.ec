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
import "LocationPaintable"

public class NullLocationPaintable : LocationPaintable
{
public:

   NullLocationPaintable jinit_NullLocationPaintable_0()
   {
      jinit_LocationPaintable_0();
      return this;
   }
};

NullLocationPaintable NullLocationPaintable_instanceC;

void NullLocationPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullLocationPaintable_instanceC = (NullLocationPaintable { }).jinit_NullLocationPaintable_0();
}

NullLocationPaintable NullLocationPaintable_getInstance()
{
        return (NullLocationPaintable_jclinit(), NullLocationPaintable_instanceC);
}


