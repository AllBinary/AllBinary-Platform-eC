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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameFeatureImageCacheFactory"
import "Image"
import "Graphics"
import "PaintableInterface"

public class PaintableToImageUtil : JObject
{
public:

   PaintableToImageUtil jinit_PaintableToImageUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};

PaintableToImageUtil PaintableToImageUtil_instance;

void PaintableToImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaintableToImageUtil_instance = (PaintableToImageUtil { }).jinit_PaintableToImageUtil_0();
}

Image PaintableToImageUtil_getImage(JObject paintableInterface, int width, int height)
{
      ImageCache jtemp1;
        Image image;
        Graphics graphics;
        
        jtemp1 = GameFeatureImageCacheFactory_getInstance();
        image = jtemp1.get_(JR_getClass((PaintableToImageUtil_jclinit(), PaintableToImageUtil_instance)).getName(), width, height);
        graphics = image.getGraphics_0();
        ((void (*)(void *, void *))JR_method(paintableInterface, "paint"))(paintableInterface, graphics);
        return image;
}


