/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "Image"
import "InputStream"

//ImageCacheBaseAndroidJavaLibrary
public class ImageFactory : JObject
{
public:

   ImageFactory jinit_ImageFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Image createImageUrl(JString url)
   {
        return Image_createImage_1_String(url);
   }
   virtual Image createImage(JString caller, int width, int height)
   {
        return Image_createImageWH(width, height);
   }
   virtual Image createImageFromInputStream_2(JObject key, InputStream inputStream)
   {
        Image image;
        image = Image_createImageFromInputStream(inputStream);
        return image;
   }
   virtual Image createImageFromInputStream_1(InputStream inputStream)
   {
        return Image_createImageFromInputStream(inputStream);
   }
};

ImageFactory ImageFactory_instance;

void ImageFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageFactory_instance = (ImageFactory { }).jinit_ImageFactory_0();
}

ImageFactory ImageFactory_getInstance()
{
        return (ImageFactory_jclinit(), ImageFactory_instance);
}


