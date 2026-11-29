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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IconLayer"
import "Animation"

public class IconLayerFactory : JObject
{
public:

   IconLayerFactory jinit_IconLayerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void IconLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

IconLayer IconLayerFactory_getInstance3(Animation animationInterface, int width, int height)
{
        return (IconLayer { }).jinit_IconLayer_3(animationInterface, width, height);
}


