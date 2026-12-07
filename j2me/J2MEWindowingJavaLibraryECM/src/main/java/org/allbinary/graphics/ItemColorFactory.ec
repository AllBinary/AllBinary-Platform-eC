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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ItemColorFactory : JObject
{
public:
   int INVERT_PAINT;
   int PAINT;
   int TEXT_FIELD_NO_FOCUS;

   void jfields_ItemColorFactory()
   {
    this.INVERT_PAINT = ((int32_t) 0xFF000000u);
    this.PAINT = ((int32_t) 0xFFe07718u);
    this.TEXT_FIELD_NO_FOCUS = 0x7F7F7F;
   }

   ItemColorFactory jinit_ItemColorFactory_0()
   {
      jinit_JObject_0();
      jfields_ItemColorFactory();
      return this;
   }
};

ItemColorFactory ItemColorFactory_instance;

void ItemColorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ItemColorFactory_instance = (ItemColorFactory { }).jinit_ItemColorFactory_0();
}

ItemColorFactory ItemColorFactory_getInstance()
{
        return (ItemColorFactory_jclinit(), ItemColorFactory_instance);
}


