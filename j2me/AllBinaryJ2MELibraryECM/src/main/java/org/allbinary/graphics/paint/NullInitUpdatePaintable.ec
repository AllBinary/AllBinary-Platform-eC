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
import "InitUpdatePaintable"

public class NullInitUpdatePaintable : InitUpdatePaintable
{
public:
   NullInitUpdatePaintable jinit_NullInitUpdatePaintable_0()
   {
      jinit_InitUpdatePaintable_0();
      {
      }
      return this;
   }
};

NullInitUpdatePaintable NullInitUpdatePaintable_SINGLETON;

void NullInitUpdatePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullInitUpdatePaintable_SINGLETON = (NullInitUpdatePaintable { }).jinit_NullInitUpdatePaintable_0();
}

InitUpdatePaintable NullInitUpdatePaintable_getInstance()
{
        return (NullInitUpdatePaintable_jclinit(), NullInitUpdatePaintable_SINGLETON);
}


