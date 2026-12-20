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
// package org.allbinary.graphics.font
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Font"
import "Graphics"

public class FontDebugFactory : JObject
{
public:

   FontDebugFactory jinit_FontDebugFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setFont(Font font, Graphics graphics)
   {
        graphics.setFont_1_Font(font);
   }
};

FontDebugFactory FontDebugFactory_instance;

void FontDebugFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FontDebugFactory_instance = (FontDebugFactory { }).jinit_FontDebugFactory_0();
}

FontDebugFactory FontDebugFactory_getInstance()
{
        return (FontDebugFactory_jclinit(), FontDebugFactory_instance);
}


