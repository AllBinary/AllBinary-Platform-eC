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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLImageFactory"
import "OpenGLESGL10Image"
import "Image"
import "PlatformBitmapBaseFactory"
import "PlatformTextureBaseFactory"

public class OpenGLESGL11VBOImageFactory : OpenGLImageFactory
{
public:

   OpenGLESGL11VBOImageFactory jinit_OpenGLESGL11VBOImageFactory_0()
   {
      jinit_OpenGLImageFactory_0();
      return this;
   }
   virtual Image getInstance3(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
   {
        return (OpenGLESGL10Image { }).jinit_OpenGLESGL10Image_3(image, bitmapFactory, textureFactory);
   }
};


void OpenGLESGL11VBOImageFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


