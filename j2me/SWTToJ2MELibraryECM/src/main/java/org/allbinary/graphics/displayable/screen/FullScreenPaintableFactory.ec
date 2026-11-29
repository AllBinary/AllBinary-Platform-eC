/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.graphics.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FullScreenPaintable"
import "Paintable"

public class FullScreenPaintableFactory : JObject
{
public:
   Paintable paintable;

   void jfields_FullScreenPaintableFactory()
   {
    this.paintable = FullScreenPaintable_getInstance();
   }

   FullScreenPaintableFactory jinit_FullScreenPaintableFactory_0()
   {
      jinit_JObject_0();
      jfields_FullScreenPaintableFactory();
      return this;
   }
};

FullScreenPaintableFactory FullScreenPaintableFactory_instance;

void FullScreenPaintableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FullScreenPaintableFactory_instance = (FullScreenPaintableFactory { }).jinit_FullScreenPaintableFactory_0();
}

FullScreenPaintableFactory FullScreenPaintableFactory_getInstance()
{
        return (FullScreenPaintableFactory_jclinit(), FullScreenPaintableFactory_instance);
}


